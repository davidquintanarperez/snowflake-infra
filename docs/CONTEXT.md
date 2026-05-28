# Contexto del Proyecto - Snowflake Infrastructure

## Visión General

Este proyecto gestiona toda la infraestructura de Snowflake como código (IaC) usando Terraform. La configuración se alimenta desde un Excel en Google Drive, se transforma en archivos Terraform mediante un script Python, y se despliega automáticamente via GitHub Actions.

## Decisiones de Diseño

### 1. Separación por Proyectos

Cada carpeta en `projects/` es un **root module** independiente de Terraform con su propio state. Esto permite:
- Despliegues independientes (un proyecto no bloquea a otro)
- States pequeños y manejables
- Permisos granulares (cada proyecto puede usar un rol diferente)
- Paralelización en CI/CD

**Proyectos actuales:**
- `general`: Recursos compartidos (usuarios, roles, warehouses, network policies)
- `analytics`: Infraestructura de analytics (databases, schemas, tables, views, stages, streams, tasks)
- `data_engineering`: Infraestructura de ingeniería de datos (pipes, procedures, functions, governance, monitoring)

### 2. Ambientes (dev/prod)

La separación es **conceptual** dentro del mismo Snowflake:
- Se usa un sufijo `_DEV` o `_PROD` en todos los nombres de recursos
- Variable `environment` controla qué sufijo se aplica
- Permite tener ambos ambientes en la misma cuenta sin conflictos
- Ejemplo: `ANALYTICS_DEV`, `ANALYTICS_PROD`, `ANALYST_DEV`, `ANALYST_PROD`

### 3. Autenticación con Key Pair

Se eligió **RSA Key Pair** sobre usuario/contraseña porque:
- No hay contraseñas en tránsito
- La clave privada nunca sale del entorno seguro (GitHub Secrets o local)
- Es el método recomendado por Snowflake para automatización
- Soporta rotación de claves sin downtime

### 4. Estrategia de Contraseñas Iniciales

**Problema**: Los usuarios necesitan una contraseña inicial, pero no queremos:
- Almacenarla en texto plano en el repositorio
- Que sea visible en logs de CI/CD
- Que sea la misma para todos

**Solución**: Generación determinística con salt + email:
```
password = SHA256(PASSWORD_SALT + email)[0:12] + "A1!"
```

**Propiedades:**
- **Determinística**: Mismos inputs → mismo output (reproducible en local y CI/CD)
- **Única por usuario**: El email diferencia cada contraseña
- **Cumple complejidad**: Tiene letras (hex), número (1), mayúscula (A), especial (!)
- **No almacenada completa**: Solo el salt está en GitHub Secrets
- **Cambio obligatorio**: `must_change_password = true` en Terraform
- **Reproducible localmente**: Con la variable de entorno `PASSWORD_SALT`

**Flujo:**
1. GitHub Secrets almacena `PASSWORD_SALT` (ej: un string aleatorio de 16+ chars)
2. En CI/CD: `TF_VAR_password_salt` se pasa a Terraform
3. Terraform usa `sha256("${salt}${email}")` para generar la contraseña
4. En local: se lee de `.env` o variable de entorno `PASSWORD_SALT`
5. El usuario recibe su contraseña inicial (comunicada por canal seguro) y la cambia en primer login

### 5. Backend en GCS

El state de Terraform se almacena en Google Cloud Storage:
- Bucket: `empresa-terraform`
- Prefijo por proyecto: `snowflake-infra/<project_name>`
- Encriptación at-rest por defecto en GCS
- Locking nativo para evitar conflictos concurrentes

### 6. Módulos Terraform

Se crearon **22 módulos** que cubren todos los recursos principales de Snowflake:

| Categoría | Módulos |
|-----------|---------|
| Datos | database, schema, table, view |
| Acceso | role, user, grant_privileges, network_policy |
| Compute | warehouse |
| Ingesta | stage, pipe, file_format, storage_integration |
| Procesamiento | task, stream, procedure, function, sequence |
| Gobernanza | tag, masking_policy, row_access_policy |
| Monitoreo | alert |

### 7. CI/CD con GitHub Actions

**Flujo:**
1. Push a branch → No se ejecuta nada automáticamente
2. PR a main → `terraform plan` por cada proyecto modificado, resultado como comentario en PR
3. Merge a main → `terraform apply` por cada proyecto, secuencialmente

**Detección de cambios:**
- Si cambian archivos en `projects/X/` → solo se planea/aplica X
- Si cambian archivos en `modules/` → se planean/aplican TODOS los proyectos

### 8. Script de Generación Python

El script `generate_terraform.py`:
- Lee un Google Sheets via API
- Cada hoja corresponde a un tipo de recurso
- Genera archivos `generated_*.tf` en la carpeta del proyecto
- Los archivos generados conviven con los manuales
- Se puede ejecutar múltiples veces (sobrescribe los generados)

## Estructura del Excel en Google Drive

### Hoja: users
| Columna | Descripción | Ejemplo |
|---------|-------------|---------|
| username | Nombre de usuario en Snowflake | JOHN_DOE |
| email | Correo electrónico | john@empresa.com |
| first_name | Nombre | John |
| last_name | Apellido | Doe |
| default_role | Rol por defecto | ANALYST |
| default_warehouse | Warehouse por defecto | ANALYTICS_WH |
| additional_roles | Roles adicionales (separados por coma) | READER,SCIENTIST |

### Hoja: roles
| Columna | Descripción | Ejemplo |
|---------|-------------|---------|
| role_name | Nombre del rol | ANALYST |
| comment | Descripción | Role for analysts |
| parent_roles | Roles padre (separados por coma) | SYSADMIN |

### Hoja: databases
| Columna | Descripción | Ejemplo |
|---------|-------------|---------|
| database_name | Nombre de la DB | ANALYTICS |
| comment | Descripción | Analytics database |
| data_retention_days | Días de retención | 7 |
| is_transient | Si es transient | false |

### Hoja: schemas
| Columna | Descripción | Ejemplo |
|---------|-------------|---------|
| database | Base de datos | ANALYTICS |
| schema_name | Nombre del schema | RAW |
| comment | Descripción | Raw data layer |
| is_managed | Si es managed access | true |
| data_retention_days | Días de retención | 7 |

### Hoja: warehouses
| Columna | Descripción | Ejemplo |
|---------|-------------|---------|
| warehouse_name | Nombre del warehouse | ANALYTICS_WH |
| comment | Descripción | For analytics |
| warehouse_size | Tamaño | SMALL |
| auto_suspend | Segundos para suspender | 300 |
| auto_resume | Auto-resume | true |

### Hoja: grants
| Columna | Descripción | Ejemplo |
|---------|-------------|---------|
| role_name | Rol que recibe el grant | ANALYST |
| privileges | Privilegios (separados por coma) | USAGE,SELECT |
| on_type | Tipo de objeto | DATABASE |
| object_name | Nombre del objeto | ANALYTICS |
| database | Base de datos (para schemas) | ANALYTICS |
| schema | Schema (para tables/views) | PRESENTATION |

### Hoja: tables
| Columna | Descripción | Ejemplo |
|---------|-------------|---------|
| database | Base de datos | ANALYTICS |
| schema | Schema | RAW |
| table_name | Nombre de la tabla | EVENTS |
| columns | JSON con definición de columnas | [{"name":"ID","type":"NUMBER"}] |
| comment | Descripción | Raw events |
| cluster_by | Columnas de clustering | EVENT_DATE |
| change_tracking | Habilitar CDC | true |

### Hojas adicionales
Las hojas `views`, `stages`, `pipes`, `tasks`, `streams`, `procedures`, `functions`, `file_formats`, `storage_integrations`, `network_policies`, `tags`, `masking_policies`, `sequences`, `alerts` siguen un patrón similar con las columnas que corresponden a las variables de cada módulo.

## Tecnologías

| Tecnología | Versión | Uso |
|------------|---------|-----|
| Terraform | >= 1.5.0 | IaC |
| Snowflake Provider | ~> 0.96 | Provider de Terraform |
| Python | 3.11 | Script de generación |
| GitHub Actions | v4 | CI/CD |
| Google Cloud Storage | - | Backend de state |
| Google Sheets API | v4 | Lectura de configuración |
| Docker | - | Entorno reproducible |

## Seguridad

### Secrets necesarios en GitHub
| Secret | Descripción |
|--------|-------------|
| SNOWFLAKE_ACCOUNT | Account identifier (org-account) |
| SNOWFLAKE_USER | Usuario de Terraform |
| SNOWFLAKE_PRIVATE_KEY | Contenido de la clave RSA privada |
| PASSWORD_SALT | Salt para generación de contraseñas |
| GCP_SA_KEY | JSON del Service Account de GCP |

### Principio de mínimo privilegio
- El usuario de Terraform usa `ACCOUNTADMIN` solo en `general` (para crear roles/usuarios)
- Los proyectos específicos usan `SYSADMIN` (para crear objetos de datos)
- Cada rol de usuario tiene solo los permisos necesarios
