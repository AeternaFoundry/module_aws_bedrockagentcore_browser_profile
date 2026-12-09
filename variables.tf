variable "bedrockagentcore_browser_profiles" {
  description = <<EOT
Map of bedrockagentcore_browser_profiles, attributes below
Required:
    - name
Optional:
    - description
    - region
    - tags
    - timeouts (block):
        - create (optional)
        - delete (optional)
EOT

  type = map(object({
    name        = string
    description = optional(string)
    region      = optional(string)
    tags        = optional(map(string))
    timeouts = optional(object({
      create = optional(string)
      delete = optional(string)
    }))
  }))
}

