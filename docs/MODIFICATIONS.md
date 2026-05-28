# Qué Modificar

Guía de qué archivos y valores necesitas cambiar para personalizar este proyecto a tu organización.

---

## Cambios Obligatorios (antes del primer despliegue)

### 1. Credenciales y Cuenta

| Archivo | Qué cambiar | Ejemplo |
|---------|-------------|---------|
| `.env` | `SNOWFLAKE_ACCOUNT` | `mi_org-mi_cuenta` |
| `.env` | `SNOWFLAKE_USER` | `TERRAFORM_ADMIN` |
| `.env` | `GOOGLE_DRIVE_SPREADSHEET_ID` | `1ABC...xyz` |
| `.env` | `PASSWORD_SALT` | `a7f3b2c9e1d4...` |
| GitHub Secrets | Todos los secrets | Ver CONFIGURATION.md |

### 2. Backend de Terraform (GCS Bucket)

Cambiar el nombre del bucket en **cada proyecto**:

| Archivo | Línea a cambiar |
|---------|-----------------|
| `projects/general/main.tf` | `bucket = "empresa-terraform"` |
| `projects/analytics/main.tf` | `bucket = "empresa-terraform"` |
| `projects/data_engineering/main.tf` | `bucket = "empresa-terraform"` |

Reemplazar `empresa-terraform` con el nombre real de tu bucket.

### 3. Usuarios de Ejemplo

| Archivo | Qué cambiar |
|---------|-------------|
| `projects/general/users.tf` | Reemplazar usuarios de ejemplo con los reales |

Los usuarios `DAVID_GARCIA`, `ANA_MARTINEZ`, etc. son ejemplos. Reemplázalos con tus usuarios reales o usa el script de generación desde el Excel.

### 4. Network Policy

| Archivo | Qué cambiar |
|---------|-------------|
| `projects/general/network_policies.tf` | Reemplazar `0.0.0.0/0` con IPs reales de oficina |

---

## Cambios Opcionales (personalización)

### Agregar un Nuevo Proyecto

1. Crear carpeta: `projects/mi_proyecto/`
2. Copiar `main.tf` y `variables.tf` de otro proyecto
3. Cambiar el `prefix` del backend: `prefix = "snowflake-infra/mi_proyecto"`
4. Agregar archivos `.tf` con los recursos deseados
5. El CI/CD lo detectará automáticamente

### Agregar un Nuevo Módulo

1. Crear carpeta: `modules/mi_modulo/`
2. Crear `main.tf`, `variables.tf`, `outputs.tf`, `README.md`
3. Seguir el patrón de los módulos existentes
4. Usarlo desde cualquier proyecto con `source = "../../modules/mi_modulo"`

### Cambiar Tamaños de Warehouse

| Archivo | Variable |
|---------|----------|
| `projects/general/warehouses.tf` | `warehouse_size` en cada módulo |

Valores válidos: `XSMALL`, `SMALL`, `MEDIUM`, `LARGE`, `XLARGE`, `XXLARGE`

### Cambiar Retención de Datos

| Archivo | Variable |
|---------|----------|
| `projects/analytics/databases.tf` | `data_retention_time_in_days` |
| `projects/analytics/schemas.tf` | `data_retention_days` |

### Agregar Roles

Opción A: Agregar en `projects/general/roles.tf`
Opción B: Agregar en el Excel y regenerar con el script

### Cambiar URLs de GCS

| Archivo | Qué cambiar |
|---------|-------------|
| `projects/analytics/stages.tf` | `url = "gcs://empresa-data-lake/raw/"` |
| `projects/data_engineering/storage_integrations.tf` | `storage_allowed_locations` |

### Cambiar Schedule de Tasks

| Archivo | Variable |
|---------|----------|
| `projects/analytics/tasks.tf` | `schedule` (formato: `"5 MINUTE"` o `"USING CRON ..."`) |

### Modificar Masking Policies

| Archivo | Qué cambiar |
|---------|-------------|
| `projects/data_engineering/masking_policies.tf` | `masking_expression` - ajustar roles que ven datos sin máscara |

---

## Estructura del Excel para Generación Automática

Si usas el script `generate_terraform.py`, el Excel debe tener estas hojas con estas columnas:

### Hojas requeridas (mínimo)
- `users`: username, email, first_name, last_name, default_role, default_warehouse, additional_roles
- `roles`: role_name, comment, parent_roles

### Hojas opcionales
- `databases`: database_name, comment, data_retention_days, is_transient
- `schemas`: database, schema_name, comment, is_managed, data_retention_days
- `warehouses`: warehouse_name, comment, warehouse_size, auto_suspend, auto_resume
- `grants`: role_name, privileges, on_type, object_name, database, schema

---

## Archivos que NO debes modificar

| Archivo/Carpeta | Razón |
|-----------------|-------|
| `modules/*/main.tf` | Lógica del módulo - modificar solo si entiendes el impacto |
| `.github/workflows/terraform.yml` | CI/CD pipeline - modificar solo para cambiar el flujo |
| `scripts/generate_terraform.py` | Script de generación - modificar solo para agregar generadores |

---

## Orden de Despliegue Recomendado

1. **general** (primero siempre - crea roles y usuarios que otros proyectos referencian)
2. **data_engineering** (segundo - crea integraciones y governance)
3. **analytics** (tercero - usa integraciones creadas por data_engineering)

El CI/CD ejecuta secuencialmente (`max-parallel: 1`) para respetar dependencias.
