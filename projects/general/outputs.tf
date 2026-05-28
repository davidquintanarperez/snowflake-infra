output "roles" {
  description = "Created roles"
  value = {
    admin    = module.role_admin.name
    analyst  = module.role_analyst.name
    engineer = module.role_engineer.name
    scientist = module.role_scientist.name
    reader   = module.role_reader.name
    loader   = module.role_loader.name
  }
}

output "warehouses" {
  description = "Created warehouses"
  value = {
    admin     = module.warehouse_admin.name
    analytics = module.warehouse_analytics.name
    etl       = module.warehouse_etl.name
  }
}

output "users" {
  description = "Created users"
  value       = { for k, v in module.users : k => v.name }
}
