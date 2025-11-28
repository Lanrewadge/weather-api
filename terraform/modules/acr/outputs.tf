output "login_server" {
  description = "Login server URL"
  value       = azurerm_container_registry.acr.login_server
}

output "name" {
  description = "Name of the ACR"
  value       = azurerm_container_registry.acr.name
}

output "id" {
  description = "Resource ID of the ACR"
  value       = azurerm_container_registry.acr.id
}

output "admin_username" {
  description = "Admin username"
  value       = azurerm_container_registry.acr.admin_username
  sensitive   = true
}

output "admin_password" {
  description = "Admin password"
  value       = azurerm_container_registry.acr.admin_password
  sensitive   = true
}
