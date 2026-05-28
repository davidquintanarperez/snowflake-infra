# Snowflake Infrastructure as Code

Proyecto de infraestructura como código para gestionar recursos de Snowflake usando Terraform, con generación automática desde Google Drive y despliegue via GitHub Actions.

## Arquitectura

```
┌─────────────────┐     ┌──────────────────┐     ┌─────────────────┐
│  Google Drive   │────▶│  Python Script   │────▶│  Terraform .tf  │
│  (Excel/Sheets) │     │  (generate_tf)   │     │  (projects/)    │
└─────────────────┘     └──────────────────┘     └────────┬────────┘
                                                           │
                                                           ▼
┌─────────────────┐     ┌──────────────────┐     ┌─────────────────┐
│   Snowflake     │◀────│  GitHub Actions  │◀────│   Git Push/PR   │
│   (dev/prod)    │     │  (plan/apply)    │     │   (main branch) │
└─────────────────┘     └──────────────────┘     └─────────────────┘
                                │
                                ▼
                        ┌──────────────────┐
                        │   GCS Backend    │
                        │  (tfstate)       │
                        └──────────────────┘
```

## Estructura del Proyecto

```
snowflake-infra/
├── .github/workflows/      # CI/CD pipelines
│   └── terraform.yml       # Plan en PR, Apply en merge a main
├── modules/                # Módulos Terraform reutilizables
│   ├── database/           # Bases de datos
│   ├── schema/             # Schemas
│   ├── table/              # Tablas
│   ├── view/               # Vistas
│   ├── role/               # Roles
│   ├── user/               # Usuarios
│   ├── warehouse/          # Warehouses
│   ├── grant_privileges/   # Grants y permisos
│   ├── stage/              # Stages (internos/externos)
│   ├── pipe/               # Pipes (auto-ingest)
│   ├── task/               # Tasks (scheduling)
│   ├── stream/             # Streams (CDC)
│   ├── procedure/          # Stored Procedures
│   ├── function/           # UDFs
│   ├── file_format/        # File Formats
│   ├── storage_integration/# Storage Integrations (GCS)
│   ├── network_policy/     # Network Policies
│   ├── tag/                # Tags (governance)
│   ├── masking_policy/     # Masking Policies
│   ├── row_access_policy/  # Row Access Policies
│   ├── alert/              # Alerts (monitoring)
│   └── sequence/           # Sequences
├── projects/               # Despliegues por proyecto
│   ├── general/            # Usuarios, roles, warehouses, grants
│   ├── analytics/          # DBs, schemas, tables, views, stages
│   └── data_engineering/   # Pipes, procedures, governance, monitoring
├── scripts/                # Scripts de automatización
│   └── generate_terraform.py
├── docs/                   # Documentación completa
│   ├── CONTEXT.md          # Contexto y decisiones de diseño
│   ├── CONFIGURATION.md    # Guía de configuración
│   ├── MODIFICATIONS.md    # Qué modificar para personalizar
│   └── PROGRESS.md         # Tracker de progreso
├── credentials/            # (gitignored) Credenciales locales
├── Dockerfile              # Entorno containerizado
├── docker-compose.yml      # Orquestación local
├── requirements.txt        # Dependencias Python
├── .env.example            # Variables de entorno ejemplo
└── .gitignore
```

## Quick Start

### 1. Configuración Local

```bash
# Clonar el repositorio
git clone <repo-url>
cd snowflake-infra

# Copiar configuración
cp .env.example .env
# Editar .env con tus valores

# Instalar dependencias Python
pip install -r requirements.txt
```

### 2. Generar Terraform desde Excel

```bash
python scripts/generate_terraform.py \
  --spreadsheet-id "tu_spreadsheet_id" \
  --project general \
  --environment dev
```

### 3. Desplegar Localmente (dev)

```bash
cd projects/general
terraform init
terraform plan -var-file=terraform.tfvars
```

### 4. Desplegar via CI/CD (prod)

```bash
git checkout -b feature/add-users
# Hacer cambios...
git push origin feature/add-users
# Crear PR → se ejecuta plan automáticamente
# Merge a main → se ejecuta apply
```

## Ambientes

| Ambiente | Sufijo | Trigger |
|----------|--------|---------|
| dev | `_DEV` | `terraform plan` local o en PR |
| prod | `_PROD` | `terraform apply` en merge a main |

La separación es conceptual (mismo Snowflake), usando sufijos en nombres de recursos.

## Seguridad

- **Autenticación**: Key Pair (RSA) - sin contraseñas en tránsito
- **Contraseñas de usuarios**: Generadas con `SHA256(salt + email)[0:12] + "A1!"`
- **Estado**: Almacenado en GCS con encriptación
- **Secrets**: En GitHub Secrets, nunca en el repositorio

## Documentación

- [Contexto y Diseño](docs/CONTEXT.md)
- [Configuración](docs/CONFIGURATION.md)
- [Qué Modificar](docs/MODIFICATIONS.md)
- [Progreso](docs/PROGRESS.md)
