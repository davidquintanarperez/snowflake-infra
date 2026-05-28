# Guía de Configuración

## Requisitos Previos

### 1. Cuenta de Snowflake
- Cuenta activa en Snowflake (GCP region)
- Usuario con rol ACCOUNTADMIN para configuración inicial
- Account identifier en formato: `ORG_NAME-ACCOUNT_NAME`

### 2. Google Cloud Platform
- Proyecto de GCP activo
- Service Account con permisos:
  - `roles/storage.admin` (para el bucket de state)
  - Google Sheets API habilitada
  - Google Drive API habilitada
- Bucket de GCS creado: `empresa-terraform`

### 3. Herramientas Locales
- Terraform >= 1.5.0
- Python >= 3.11
- gcloud CLI (autenticado)
- Git

---

## Paso 1: Crear Key Pair para Snowflake

```bash
# Generar clave privada RSA (sin passphrase para automatización)
openssl genrsa 2048 | openssl pkcs8 -topk8 -inform PEM -out snowflake_rsa_key.p8 -nocrypt

# Generar clave pública
openssl rsa -in snowflake_rsa_key.p8 -pubout -out snowflake_rsa_key.pub

# Mover a carpeta de credenciales
mkdir -p credentials
mv snowflake_rsa_key.p8 credentials/
mv snowflake_rsa_key.pub credentials/
```

### Asignar la clave pública al usuario en Snowflake

```sql
-- Ejecutar en Snowflake como ACCOUNTADMIN
CREATE USER IF NOT EXISTS TERRAFORM_ADMIN
  LOGIN_NAME = 'TERRAFORM_ADMIN'
  DISPLAY_NAME = 'Terraform Service Account'
  DEFAULT_ROLE = 'ACCOUNTADMIN'
  MUST_CHANGE_PASSWORD = FALSE;

-- Asignar la clave pública (sin BEGIN/END headers, sin saltos de línea)
ALTER USER TERRAFORM_ADMIN SET RSA_PUBLIC_KEY = '<contenido_de_snowflake_rsa_key.pub_sin_headers>';

-- Otorgar roles necesarios
GRANT ROLE ACCOUNTADMIN TO USER TERRAFORM_ADMIN;
GRANT ROLE SYSADMIN TO USER TERRAFORM_ADMIN;
```

---

## Paso 2: Configurar GCP

### Crear Service Account

```bash
# Crear SA
gcloud iam service-accounts create snowflake-terraform \
  --display-name="Snowflake Terraform SA"

# Otorgar permisos al bucket
gsutil iam ch serviceAccount:snowflake-terraform@PROJECT_ID.iam.gserviceaccount.com:roles/storage.admin \
  gs://empresa-terraform

# Generar key
gcloud iam service-accounts keys create credentials/service-account.json \
  --iam-account=snowflake-terraform@PROJECT_ID.iam.gserviceaccount.com
```

### Habilitar APIs

```bash
gcloud services enable sheets.googleapis.com
gcloud services enable drive.googleapis.com
gcloud services enable storage.googleapis.com
```

### Crear Bucket de State

```bash
gsutil mb -l us-central1 gs://empresa-terraform
gsutil versioning set on gs://empresa-terraform
```

### Compartir el Spreadsheet

Compartir el Excel de Google Drive con el email del Service Account:
`snowflake-terraform@PROJECT_ID.iam.gserviceaccount.com`

---

## Paso 3: Configurar Variables de Entorno Locales

```bash
cp .env.example .env
```

Editar `.env`:
```env
SNOWFLAKE_ACCOUNT=tu_org-tu_account
SNOWFLAKE_USER=TERRAFORM_ADMIN
SNOWFLAKE_PRIVATE_KEY_PATH=./credentials/snowflake_rsa_key.p8
SNOWFLAKE_REGION=us-central1.gcp
GOOGLE_APPLICATION_CREDENTIALS_PATH=./credentials
GOOGLE_DRIVE_SPREADSHEET_ID=1ABC...xyz
PASSWORD_SALT=tu_salt_secreto_de_16_chars_minimo
TF_VAR_environment=dev
```

---

## Paso 4: Configurar GitHub Secrets

En el repositorio de GitHub → Settings → Secrets and variables → Actions:

| Secret | Valor |
|--------|-------|
| `SNOWFLAKE_ACCOUNT` | `tu_org-tu_account` |
| `SNOWFLAKE_USER` | `TERRAFORM_ADMIN` |
| `SNOWFLAKE_PRIVATE_KEY` | Contenido completo de `snowflake_rsa_key.p8` |
| `PASSWORD_SALT` | Tu salt secreto (mínimo 16 caracteres aleatorios) |
| `GCP_SA_KEY` | Contenido completo de `service-account.json` |

### Generar un PASSWORD_SALT seguro

```bash
# Opción 1: openssl
openssl rand -hex 16

# Opción 2: python
python -c "import secrets; print(secrets.token_hex(16))"
```

---

## Paso 5: Configurar GitHub Environments (Opcional)

Para mayor control, crear environments en GitHub:
1. Settings → Environments → New environment
2. Crear `dev` y `prod`
3. En `prod`, agregar:
   - Required reviewers (aprobación manual antes de apply)
   - Deployment branches: solo `main`

---

## Paso 6: Primer Despliegue

### Local (dev)

```bash
# Instalar dependencias
pip install -r requirements.txt

# Generar Terraform desde Excel (opcional)
python scripts/generate_terraform.py \
  --spreadsheet-id "$GOOGLE_DRIVE_SPREADSHEET_ID" \
  --project general \
  --environment dev

# Desplegar
cd projects/general
terraform init
terraform plan -var-file=terraform.tfvars
terraform apply -var-file=terraform.tfvars
```

### Via CI/CD

```bash
git checkout -b feature/initial-setup
git add .
git commit -m "feat: initial Snowflake infrastructure"
git push origin feature/initial-setup
# Crear PR → revisar plan → merge → apply automático
```

---

## Paso 7: Usar Docker (Opcional)

```bash
# Construir imagen
docker-compose build

# Ejecutar shell interactivo
docker-compose run --rm snowflake-infra

# Dentro del container:
cd projects/general
terraform init
terraform plan
```

---

## Verificación

### Verificar conectividad a Snowflake

```bash
cd projects/general
terraform init
terraform plan -target=module.role_admin
```

Si el plan se ejecuta sin errores de autenticación, la configuración es correcta.

### Verificar acceso a Google Sheets

```bash
python -c "
from scripts.generate_terraform import get_drive_service
service = get_drive_service()
print('✓ Google Sheets API connected')
"
```

---

## Troubleshooting

| Error | Causa | Solución |
|-------|-------|----------|
| `Error acquiring state lock` | Otro proceso tiene el lock | Esperar o `terraform force-unlock <ID>` |
| `Invalid private key` | Formato incorrecto de la clave | Verificar que es PKCS8 sin passphrase |
| `Insufficient privileges` | Rol sin permisos | Verificar grants del usuario Terraform |
| `Backend initialization required` | Bucket no existe | Crear bucket con `gsutil mb` |
| `Spreadsheet not found` | SA sin acceso | Compartir el sheet con el SA |
