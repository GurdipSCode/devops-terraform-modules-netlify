variable "team_slug" {
  description = "Netlify team slug."
  type        = string
}

variable "sites" {
  description = "Netlify sites and their configuration."

  type = map(object({
    name              = string
    build_command     = string
    publish_directory = string

    production_branch   = optional(string, "main")
    base_directory      = optional(string)
    functions_directory = optional(string)
    functions_region    = optional(string)

    deploy_previews            = optional(bool, true)
    branch_deploy_branches     = optional(list(string), [])
    branch_deploy_all_branches = optional(bool, false)

    prevent_non_git_prod_deploys = optional(bool, true)

    pretty_urls = optional(bool, true)
    stop_builds = optional(bool, false)

    custom_domain                = optional(string)
    domain_aliases               = optional(list(string), [])
    branch_deploy_custom_domain  = optional(string)
    deploy_preview_custom_domain = optional(string)
  }))

  default = {}
}

variable "environment_variables" {
  description = "Non-secret Netlify environment variables."

  type = map(object({
    site_key = optional(string)
    key      = string
    scopes   = optional(set(string))

    values = set(object({
      value             = string
      context           = string
      context_parameter = optional(string)
    }))
  }))

  default = {}
}

variable "secret_environment_variables" {
  description = "Metadata for secret environment variables."

  type = map(object({
    site_key = optional(string)
    key      = string
    scopes   = optional(set(string))
  }))

  default = {}
}

variable "secret_values" {
  description = "Sensitive values for secret environment variables."
  sensitive   = true

  type = map(set(object({
    value             = string
    context           = string
    context_parameter = optional(string)
  })))

  default = {}
}

variable "dns_zones" {
  description = "Netlify DNS zones."

  type = map(object({
    name = string
  }))

  default = {}
}

variable "dns_records" {
  description = "DNS records managed within Netlify."

  type = map(object({
    zone_key = string
    hostname = string
    type     = string
    value    = string

    ttl      = optional(number, 3600)
    priority = optional(number)
    flag     = optional(number)
    tag      = optional(string)
  }))

  default = {}

  validation {
    condition = alltrue([
      for record in values(var.dns_records) :
      contains([
        "A", "AAAA", "ALIAS", "CAA", "CNAME",
        "MX", "NS", "SPF", "TXT"
      ], record.type)
    ])

    error_message = "An unsupported DNS record type was supplied."
  }
}
