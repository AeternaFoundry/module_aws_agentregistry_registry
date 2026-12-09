output "agentregistry_registries_approval_configuration" {
  description = "Map of approval_configuration values across all agentregistry_registries, keyed the same as var.agentregistry_registries except keys with no approval_configuration are omitted"
  value       = { for k, v in aws_agentregistry_registry.agentregistry_registries : k => v.approval_configuration if v.approval_configuration != null && length(v.approval_configuration) > 0 }
}
output "agentregistry_registries_description" {
  description = "Map of description values across all agentregistry_registries, keyed the same as var.agentregistry_registries except keys with no description are omitted"
  value       = { for k, v in aws_agentregistry_registry.agentregistry_registries : k => v.description if v.description != null && length(v.description) > 0 }
}
output "agentregistry_registries_discovery_configuration" {
  description = "Map of discovery_configuration values across all agentregistry_registries, keyed the same as var.agentregistry_registries except keys with no discovery_configuration are omitted"
  value       = { for k, v in aws_agentregistry_registry.agentregistry_registries : k => v.discovery_configuration if v.discovery_configuration != null && length(v.discovery_configuration) > 0 }
}
output "agentregistry_registries_name" {
  description = "Map of name values across all agentregistry_registries, keyed the same as var.agentregistry_registries except keys with no name are omitted"
  value       = { for k, v in aws_agentregistry_registry.agentregistry_registries : k => v.name if v.name != null && length(v.name) > 0 }
}
output "agentregistry_registries_region" {
  description = "Map of region values across all agentregistry_registries, keyed the same as var.agentregistry_registries except keys with no region are omitted"
  value       = { for k, v in aws_agentregistry_registry.agentregistry_registries : k => v.region if v.region != null && length(v.region) > 0 }
}
output "agentregistry_registries_registry_arn" {
  description = "Map of registry_arn values across all agentregistry_registries, keyed the same as var.agentregistry_registries except keys with no registry_arn are omitted"
  value       = { for k, v in aws_agentregistry_registry.agentregistry_registries : k => v.registry_arn if v.registry_arn != null && length(v.registry_arn) > 0 }
}
output "agentregistry_registries_registry_id" {
  description = "Map of registry_id values across all agentregistry_registries, keyed the same as var.agentregistry_registries except keys with no registry_id are omitted"
  value       = { for k, v in aws_agentregistry_registry.agentregistry_registries : k => v.registry_id if v.registry_id != null && length(v.registry_id) > 0 }
}
output "agentregistry_registries_tags" {
  description = "Map of tags values across all agentregistry_registries, keyed the same as var.agentregistry_registries except keys with no tags are omitted"
  value       = { for k, v in aws_agentregistry_registry.agentregistry_registries : k => v.tags if v.tags != null && length(v.tags) > 0 }
}
output "agentregistry_registries_tags_all" {
  description = "Map of tags_all values across all agentregistry_registries, keyed the same as var.agentregistry_registries except keys with no tags_all are omitted"
  value       = { for k, v in aws_agentregistry_registry.agentregistry_registries : k => v.tags_all if v.tags_all != null && length(v.tags_all) > 0 }
}

