resource "netlify_environment_variable" "this" {
  for_each = var.environment_variables

  team_id = data.netlify_team.this.id

  site_id = each.value.site_key == null ? null : (
    data.netlify_site.this[each.value.site_key].id
  )

  key    = each.value.key
  scopes = each.value.scopes
  values = each.value.values
}

resource "netlify_environment_variable" "secret" {
  for_each = var.secret_environment_variables

  team_id = data.netlify_team.this.id

  site_id = each.value.site_key == null ? null : (
    data.netlify_site.this[each.value.site_key].id
  )

  key    = each.value.key
  scopes = each.value.scopes

  secret_values = var.secret_values[each.key]
}
