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
        - authorizer_type (required)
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
        })))
      })))
      authorizer_type = string
    })))
    timeouts = optional(object({
      create = optional(string)
      delete = optional(string)
      update = optional(string)
    }))
  }))
}

