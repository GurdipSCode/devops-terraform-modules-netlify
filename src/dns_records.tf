resource "netlify_dns_record" "this" {
  for_each = var.dns_records

  zone_id = netlify_dns_zone.this[each.value.zone_key].id

  hostname = each.value.hostname
  type     = each.value.type
  value    = each.value.value

  ttl      = each.value.ttl
  priority = each.value.priority
  flag     = each.value.flag
  tag      = each.value.tag
}
