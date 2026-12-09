variable "rds_cluster_role_associations" {
  description = <<EOT
Map of rds_cluster_role_associations, attributes below
Required:
    - db_cluster_identifier
    - role_arn
Optional:
    - feature_name
    - region
    - timeouts (block):
        - create (optional)
        - delete (optional)
EOT

  type = map(object({
    db_cluster_identifier = string
    role_arn              = string
    feature_name          = optional(string)
    region                = optional(string)
    timeouts = optional(object({
      create = optional(string)
      delete = optional(string)
    }))
  }))
  # Note: 1 additional provider-side validator is enforced at apply time but not mirrored as validation{} blocks here (bespoke or non-mechanically-translatable).
}

