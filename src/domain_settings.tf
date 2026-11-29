resource "netlify_site_domain_settings" "this" {
  for_each = {
    for key, site in var.sites :
    key => site if site.custom_domain != null
  }

  site_id = data.netlify_site.this[each.key].id

  custom_domain  = each.value.custom_domain
  domain_aliases = each.value.domain_aliases

  branch_deploy_custom_domain = each.value.branch_deploy_custom_domain

  deploy_preview_custom_domain = each.value.deploy_preview_custom_domain
}
