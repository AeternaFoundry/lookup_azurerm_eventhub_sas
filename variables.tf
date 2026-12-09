variable "eventhub_sas_lookup" {
  description = <<EOT
Map of eventhub_sas_lookup, attributes below
Required:
    - connection_string
    - expiry
Optional:
    - timeouts (block):
        - read (optional)
EOT

  type = map(object({
    connection_string = string
    expiry            = string
    timeouts = optional(object({
      read = optional(string)
    }))
  }))
  # Note: 2 additional provider-side validators are enforced at apply time but not mirrored as validation{} blocks here (bespoke or non-mechanically-translatable).
}

