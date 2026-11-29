data "netlify_team" "this" {
  slug = var.team_slug
}

data "netlify_site" "this" {
  for_each = var.sites

  team_slug = var.team_slug
  name      = each.value.name
}
