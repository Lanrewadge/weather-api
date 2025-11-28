output "acr_login_server" {
  description = "Login server for ACR"
  value       = module.acr.login_server
}

output "acr_name" {
  description = "Name of the ACR"
  value       = module.acr.name
}

output "acr_id" {
  description = "ID of the ACR"
  value       = module.acr.id
}
