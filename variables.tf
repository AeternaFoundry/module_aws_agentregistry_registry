variable "agentregistry_registries" {
  description = <<EOT
Map of agentregistry_registries, attributes below
Required:
    - name
Optional:
    - description
    - region
    - tags
    - approval_configuration (block):
        - auto_approval_rules (optional)
    - auto_detection_configuration (block):
        - enabled (required)
        - scope (required)
    - discovery_configuration (block):
        - authorizer_configuration (optional, block):
            - custom_jwt_authorizer (optional, block):
                - allowed_audience (optional)
                - allowed_clients (optional)
                - allowed_scopes (optional)
                - custom_claim (optional, block):
                    - authorizing_claim_match_value (optional, block):
                        - claim_match_operator (required)
                        - claim_match_value (optional, block):
                            - match_value_string (optional)
                            - match_value_string_list (optional)
                    - inbound_token_claim_name (required)
                    - inbound_token_claim_value_type (required)
                - discovery_url (required)
                - private_endpoint (optional, block):
                    - managed_vpc_resource (optional, block):
                        - endpoint_ip_address_type (required)
                        - routing_domain (optional)
                        - security_group_ids (optional)
                        - subnet_ids (required)
                        - tags (optional)
                        - vpc_identifier (required)
                    - self_managed_lattice_resource (optional, block):
                        - resource_configuration_identifier (optional)
                - private_endpoint_override (optional, block):
                    - domain (required)
                    - private_endpoint (optional, block):
                        - managed_vpc_resource (optional, block):
                            - endpoint_ip_address_type (required)
                            - routing_domain (optional)
                            - security_group_ids (optional)
                            - subnet_ids (required)
                            - tags (optional)
                            - vpc_identifier (required)
                        - self_managed_lattice_resource (optional, block):
                            - resource_configuration_identifier (optional)
        - authorizer_type (required)
    - encryption_configuration (block):
        - kms_key_arn (required)
    - timeouts (block):
        - create (optional)
        - delete (optional)
        - update (optional)
EOT

  type = map(object({
    name        = string
    description = optional(string)
    region      = optional(string)
    tags        = optional(map(string))
    approval_configuration = optional(list(object({
      auto_approval_rules = optional(set(string))
    })))
    auto_detection_configuration = optional(list(object({
      enabled = bool
      scope   = string
    })))
    discovery_configuration = optional(list(object({
      authorizer_configuration = optional(list(object({
        custom_jwt_authorizer = optional(list(object({
          allowed_audience = optional(list(string))
          allowed_clients  = optional(list(string))
          allowed_scopes   = optional(list(string))
          custom_claim = optional(list(object({
            authorizing_claim_match_value = optional(list(object({
              claim_match_operator = string
              claim_match_value = optional(list(object({
                match_value_string      = optional(string)
                match_value_string_list = optional(set(string))
              })))
            })))
            inbound_token_claim_name       = string
            inbound_token_claim_value_type = string
          })))
          discovery_url = string
          private_endpoint = optional(list(object({
            managed_vpc_resource = optional(list(object({
              endpoint_ip_address_type = string
              routing_domain           = optional(string)
              security_group_ids       = optional(set(string))
              subnet_ids               = set(string)
              tags                     = optional(map(string))
              vpc_identifier           = string
            })))
            self_managed_lattice_resource = optional(list(object({
              resource_configuration_identifier = optional(string)
            })))
          })))
          private_endpoint_override = optional(list(object({
            domain = string
            private_endpoint = optional(list(object({
              managed_vpc_resource = optional(list(object({
                endpoint_ip_address_type = string
                routing_domain           = optional(string)
                security_group_ids       = optional(set(string))
                subnet_ids               = set(string)
                tags                     = optional(map(string))
                vpc_identifier           = string
              })))
              self_managed_lattice_resource = optional(list(object({
                resource_configuration_identifier = optional(string)
              })))
            })))
          })))
        })))
      })))
      authorizer_type = string
    })))
    encryption_configuration = optional(list(object({
      kms_key_arn = string
    })))
    timeouts = optional(object({
      create = optional(string)
      delete = optional(string)
      update = optional(string)
    }))
  }))
}

