#!/usr/bin/env python3
"""
Snowflake Infrastructure Generator

Reads configuration from Google Drive Excel spreadsheet and generates
Terraform files for Snowflake infrastructure deployment.

Usage:
    python generate_terraform.py --spreadsheet-id <ID> --project <project_name>
    python generate_terraform.py --spreadsheet-id <ID> --project general --environment dev
"""

import hashlib
import os
import sys
from pathlib import Path

import click
import pandas as pd
from dotenv import load_dotenv
from google.oauth2 import service_account
from googleapiclient.discovery import build
from googleapiclient.http import MediaIoBaseDownload
from jinja2 import Environment, FileSystemLoader
from rich.console import Console
from rich.table import Table

load_dotenv()

console = Console()

# =============================================================================
# CONSTANTS
# =============================================================================

SCOPES = [
    "https://www.googleapis.com/auth/drive.readonly",
    "https://www.googleapis.com/auth/spreadsheets.readonly",
]

SHEET_NAMES = [
    "users",
    "roles",
    "databases",
    "schemas",
    "tables",
    "views",
    "warehouses",
    "grants",
    "stages",
    "pipes",
    "tasks",
    "streams",
    "procedures",
    "functions",
    "file_formats",
    "storage_integrations",
    "network_policies",
    "tags",
    "masking_policies",
    "sequences",
    "alerts",
]

PROJECTS_DIR = Path(__file__).parent.parent / "projects"
TEMPLATES_DIR = Path(__file__).parent / "templates"


# =============================================================================
# GOOGLE DRIVE CLIENT
# =============================================================================


def get_drive_service():
    """Initialize Google Drive API service."""
    creds_path = os.getenv(
        "GOOGLE_APPLICATION_CREDENTIALS",
        str(Path(__file__).parent.parent / "credentials" / "service-account.json"),
    )

    if not Path(creds_path).exists():
        console.print(
            f"[red]Error: Service account file not found at {creds_path}[/red]"
        )
        console.print(
            "[yellow]Set GOOGLE_APPLICATION_CREDENTIALS env var or place file in credentials/[/yellow]"
        )
        sys.exit(1)

    credentials = service_account.Credentials.from_service_account_file(
        creds_path, scopes=SCOPES
    )
    return build("sheets", "v4", credentials=credentials)


def read_spreadsheet(service, spreadsheet_id: str) -> dict[str, pd.DataFrame]:
    """Read all sheets from the spreadsheet."""
    sheets_data = {}

    for sheet_name in SHEET_NAMES:
        try:
            result = (
                service.spreadsheets()
                .values()
                .get(spreadsheetId=spreadsheet_id, range=f"{sheet_name}!A:Z")
                .execute()
            )
            values = result.get("values", [])

            if len(values) > 1:
                headers = [h.strip().lower().replace(" ", "_") for h in values[0]]
                rows = values[1:]
                # Pad rows to match header length
                padded_rows = [
                    row + [""] * (len(headers) - len(row)) for row in rows
                ]
                df = pd.DataFrame(padded_rows, columns=headers)
                # Remove empty rows
                df = df.dropna(how="all").replace("", pd.NA).dropna(how="all")
                if not df.empty:
                    sheets_data[sheet_name] = df.fillna("")
                    console.print(
                        f"  [green]✓[/green] {sheet_name}: {len(df)} rows"
                    )
                else:
                    console.print(f"  [dim]- {sheet_name}: empty[/dim]")
            else:
                console.print(f"  [dim]- {sheet_name}: no data[/dim]")

        except Exception as e:
            console.print(f"  [yellow]⚠ {sheet_name}: {str(e)}[/yellow]")

    return sheets_data


# =============================================================================
# PASSWORD GENERATION
# =============================================================================


def generate_password(salt: str, email: str) -> str:
    """
    Generate a deterministic initial password from salt + email.

    Formula: SHA256(salt + email)[0:12] + "A1!"
    - Deterministic: same inputs always produce same output
    - Unique per user: uses email as differentiator
    - Meets complexity: has uppercase (from hex), number, special char
    - Must change on first login (enforced by Terraform)
    """
    combined = f"{salt}{email}"
    hash_value = hashlib.sha256(combined.encode()).hexdigest()
    return f"{hash_value[:12]}A1!"


# =============================================================================
# TERRAFORM GENERATION
# =============================================================================


def generate_users_tf(
    df: pd.DataFrame, project_dir: Path, environment: str, salt: str
):
    """Generate users.tf from spreadsheet data."""
    env_suffix = f"_{environment.upper()}"

    lines = [
        "# =============================================================================",
        "# USERS - Auto-generated from Google Drive spreadsheet",
        "# =============================================================================",
        "",
        "locals {",
        "  managed_users = {",
    ]

    for _, row in df.iterrows():
        username = row.get("username", row.get("name", "")).strip().upper()
        email = row.get("email", "").strip()
        first_name = row.get("first_name", "").strip()
        last_name = row.get("last_name", "").strip()
        default_role = row.get("default_role", "PUBLIC").strip().upper()
        default_warehouse = row.get("default_warehouse", "").strip().upper()
        additional_roles = row.get("additional_roles", "").strip()

        if not username or not email:
            continue

        roles_list = (
            [r.strip().upper() for r in additional_roles.split(",") if r.strip()]
            if additional_roles
            else []
        )
        roles_tf = ", ".join([f'"{r}{env_suffix}"' for r in roles_list])

        lines.extend(
            [
                f'    "{username}" = {{',
                f'      email             = "{email}"',
                f'      first_name        = "{first_name}"',
                f'      last_name         = "{last_name}"',
                f'      default_role      = "{default_role}{env_suffix}"',
                f'      default_warehouse = "{default_warehouse}{env_suffix}"',
                f"      additional_roles  = [{roles_tf}]",
                "    }",
            ]
        )

    lines.extend(
        [
            "  }",
            "",
            "  managed_user_passwords = {",
            "    for username, user in local.managed_users :",
            '    username => "${substr(sha256("${var.password_salt}${user.email}"), 0, 12)}A1!"',
            "  }",
            "}",
            "",
            'module "managed_users" {',
            '  source   = "../../modules/user"',
            "  for_each = local.managed_users",
            "",
            "  name              = each.key",
            "  email             = each.value.email",
            "  first_name        = each.value.first_name",
            "  last_name         = each.value.last_name",
            "  initial_password  = local.managed_user_passwords[each.key]",
            "  default_role      = each.value.default_role",
            "  default_warehouse = each.value.default_warehouse",
            "  additional_roles  = each.value.additional_roles",
            "}",
        ]
    )

    output_file = project_dir / "generated_users.tf"
    output_file.write_text("\n".join(lines))
    console.print(f"  [green]✓[/green] Generated: {output_file.name}")


def generate_roles_tf(df: pd.DataFrame, project_dir: Path, environment: str):
    """Generate roles.tf from spreadsheet data."""
    env_suffix = f"_{environment.upper()}"

    lines = [
        "# =============================================================================",
        "# ROLES - Auto-generated from Google Drive spreadsheet",
        "# =============================================================================",
        "",
    ]

    for _, row in df.iterrows():
        role_name = row.get("role_name", row.get("name", "")).strip().upper()
        comment = row.get("comment", "").strip()
        parent_roles = row.get("parent_roles", "").strip()

        if not role_name:
            continue

        parents_list = (
            [r.strip().upper() for r in parent_roles.split(",") if r.strip()]
            if parent_roles
            else []
        )
        parents_tf = ", ".join([f'"{r}"' for r in parents_list])

        module_name = role_name.lower().replace(" ", "_")
        lines.extend(
            [
                f'module "role_{module_name}" {{',
                '  source = "../../modules/role"',
                "",
                f'  name               = "{role_name}"',
                f'  comment            = "{comment}"',
                f"  environment_suffix = local.env_suffix",
                f"  parent_roles       = [{parents_tf}]",
                "}",
                "",
            ]
        )

    output_file = project_dir / "generated_roles.tf"
    output_file.write_text("\n".join(lines))
    console.print(f"  [green]✓[/green] Generated: {output_file.name}")


def generate_databases_tf(df: pd.DataFrame, project_dir: Path, environment: str):
    """Generate databases.tf from spreadsheet data."""
    lines = [
        "# =============================================================================",
        "# DATABASES - Auto-generated from Google Drive spreadsheet",
        "# =============================================================================",
        "",
    ]

    for _, row in df.iterrows():
        db_name = row.get("database_name", row.get("name", "")).strip().upper()
        comment = row.get("comment", "").strip()
        retention = row.get("data_retention_days", "1").strip()
        is_transient = row.get("is_transient", "false").strip().lower()

        if not db_name:
            continue

        module_name = db_name.lower().replace(" ", "_")
        lines.extend(
            [
                f'module "database_{module_name}" {{',
                '  source = "../../modules/database"',
                "",
                f'  name                        = "{db_name}"',
                f'  comment                     = "{comment}"',
                f"  data_retention_time_in_days = {retention}",
                f"  is_transient                = {is_transient}",
                f"  environment_suffix          = local.env_suffix",
                "}",
                "",
            ]
        )

    output_file = project_dir / "generated_databases.tf"
    output_file.write_text("\n".join(lines))
    console.print(f"  [green]✓[/green] Generated: {output_file.name}")


def generate_warehouses_tf(df: pd.DataFrame, project_dir: Path, environment: str):
    """Generate warehouses.tf from spreadsheet data."""
    lines = [
        "# =============================================================================",
        "# WAREHOUSES - Auto-generated from Google Drive spreadsheet",
        "# =============================================================================",
        "",
    ]

    for _, row in df.iterrows():
        wh_name = row.get("warehouse_name", row.get("name", "")).strip().upper()
        comment = row.get("comment", "").strip()
        size = row.get("warehouse_size", row.get("size", "XSMALL")).strip().upper()
        auto_suspend = row.get("auto_suspend", "300").strip()
        auto_resume = row.get("auto_resume", "true").strip().lower()

        if not wh_name:
            continue

        module_name = wh_name.lower().replace(" ", "_")
        lines.extend(
            [
                f'module "warehouse_{module_name}" {{',
                '  source = "../../modules/warehouse"',
                "",
                f'  name                = "{wh_name}"',
                f'  comment             = "{comment}"',
                f'  warehouse_size      = "{size}"',
                f"  auto_suspend        = {auto_suspend}",
                f"  auto_resume         = {auto_resume}",
                "  initially_suspended = true",
                "  environment_suffix  = local.env_suffix",
                "}",
                "",
            ]
        )

    output_file = project_dir / "generated_warehouses.tf"
    output_file.write_text("\n".join(lines))
    console.print(f"  [green]✓[/green] Generated: {output_file.name}")


def generate_grants_tf(df: pd.DataFrame, project_dir: Path, environment: str):
    """Generate grants.tf from spreadsheet data."""
    env_suffix = f"_{environment.upper()}"

    lines = [
        "# =============================================================================",
        "# GRANTS - Auto-generated from Google Drive spreadsheet",
        "# =============================================================================",
        "",
    ]

    for idx, row in df.iterrows():
        role_name = row.get("role_name", row.get("role", "")).strip().upper()
        privileges = row.get("privileges", "").strip()
        on_type = row.get("on_type", "").strip().upper()
        object_name = row.get("object_name", "").strip().upper()
        database = row.get("database", "").strip().upper()
        schema = row.get("schema", "").strip().upper()

        if not role_name or not privileges or not on_type:
            continue

        privs_list = [p.strip().upper() for p in privileges.split(",")]
        privs_tf = ", ".join([f'"{p}"' for p in privs_list])

        module_name = f"grant_{role_name}_{on_type}_{idx}".lower()
        lines.extend(
            [
                f'module "{module_name}" {{',
                '  source = "../../modules/grant_privileges"',
                "",
                f'  role_name   = "{role_name}{env_suffix}"',
                f"  privileges  = [{privs_tf}]",
                f'  on_type     = "{on_type}"',
            ]
        )

        if object_name:
            obj_suffix = (
                env_suffix
                if on_type in ("DATABASE", "WAREHOUSE")
                else ""
            )
            lines.append(f'  object_name = "{object_name}{obj_suffix}"')
        if database:
            lines.append(f'  database    = "{database}{env_suffix}"')
        if schema:
            lines.append(f'  schema      = "{schema}"')

        lines.extend(["}", ""])

    output_file = project_dir / "generated_grants.tf"
    output_file.write_text("\n".join(lines))
    console.print(f"  [green]✓[/green] Generated: {output_file.name}")


def generate_schemas_tf(df: pd.DataFrame, project_dir: Path, environment: str):
    """Generate schemas.tf from spreadsheet data."""
    env_suffix = f"_{environment.upper()}"

    lines = [
        "# =============================================================================",
        "# SCHEMAS - Auto-generated from Google Drive spreadsheet",
        "# =============================================================================",
        "",
    ]

    for _, row in df.iterrows():
        database = row.get("database", "").strip().upper()
        schema_name = row.get("schema_name", row.get("name", "")).strip().upper()
        comment = row.get("comment", "").strip()
        is_managed = row.get("is_managed", "false").strip().lower()
        retention = row.get("data_retention_days", "1").strip()

        if not database or not schema_name:
            continue

        module_name = f"{database}_{schema_name}".lower()
        lines.extend(
            [
                f'module "schema_{module_name}" {{',
                '  source = "../../modules/schema"',
                "",
                f'  database            = "{database}{env_suffix}"',
                f'  name                = "{schema_name}"',
                f'  comment             = "{comment}"',
                f"  is_managed          = {is_managed}",
                f"  data_retention_days = {retention}",
                "}",
                "",
            ]
        )

    output_file = project_dir / "generated_schemas.tf"
    output_file.write_text("\n".join(lines))
    console.print(f"  [green]✓[/green] Generated: {output_file.name}")


# =============================================================================
# CLI
# =============================================================================


@click.command()
@click.option(
    "--spreadsheet-id",
    required=True,
    help="Google Drive Spreadsheet ID",
    envvar="GOOGLE_DRIVE_SPREADSHEET_ID",
)
@click.option(
    "--project",
    required=True,
    help="Project name (folder in projects/)",
)
@click.option(
    "--environment",
    default="dev",
    type=click.Choice(["dev", "prod"]),
    help="Target environment",
)
@click.option(
    "--salt",
    envvar="PASSWORD_SALT",
    help="Password salt (from env var PASSWORD_SALT)",
)
@click.option(
    "--dry-run",
    is_flag=True,
    help="Show what would be generated without writing files",
)
def main(spreadsheet_id: str, project: str, environment: str, salt: str, dry_run: bool):
    """Generate Terraform files from Google Drive spreadsheet."""
    console.print("\n[bold blue]🏔️  Snowflake Infrastructure Generator[/bold blue]\n")

    # Validate project directory
    project_dir = PROJECTS_DIR / project
    if not project_dir.exists():
        console.print(f"[yellow]Creating project directory: {project_dir}[/yellow]")
        project_dir.mkdir(parents=True, exist_ok=True)

    # Connect to Google Sheets
    console.print("[bold]📊 Reading spreadsheet...[/bold]")
    service = get_drive_service()
    sheets_data = read_spreadsheet(service, spreadsheet_id)

    if not sheets_data:
        console.print("[red]No data found in spreadsheet![/red]")
        sys.exit(1)

    # Generate Terraform files
    console.print(f"\n[bold]🔧 Generating Terraform for project: {project} ({environment})[/bold]")

    generators = {
        "users": lambda df: generate_users_tf(df, project_dir, environment, salt or ""),
        "roles": lambda df: generate_roles_tf(df, project_dir, environment),
        "databases": lambda df: generate_databases_tf(df, project_dir, environment),
        "schemas": lambda df: generate_schemas_tf(df, project_dir, environment),
        "warehouses": lambda df: generate_warehouses_tf(df, project_dir, environment),
        "grants": lambda df: generate_grants_tf(df, project_dir, environment),
    }

    for sheet_name, generator_fn in generators.items():
        if sheet_name in sheets_data:
            if dry_run:
                console.print(f"  [dim]Would generate: generated_{sheet_name}.tf[/dim]")
            else:
                generator_fn(sheets_data[sheet_name])

    console.print("\n[bold green]✅ Generation complete![/bold green]")
    console.print(f"[dim]Files written to: {project_dir}[/dim]")
    console.print("\n[bold]Next steps:[/bold]")
    console.print(f"  cd projects/{project}")
    console.print("  terraform init")
    console.print("  terraform plan")


if __name__ == "__main__":
    main()
