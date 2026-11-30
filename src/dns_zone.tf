resource "netlify_dns_zone" "this" {
  for_each = var.dns_zones

  team_slug = var.team_slug
  name      = each.value.name

  lifecycle {
    prevent_destroy = true
  }
}
