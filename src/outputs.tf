output "team_id" {
  description = "Netlify team ID."
  value       = data.netlify_team.this.id
}

output "site_ids" {
  description = "Map of Netlify site IDs."

  value = {
    for key, site in data.netlify_site.this :
    key => site.id
  }
}

output "dns_zone_ids" {
  description = "Map of DNS zone IDs."

  value = {
    for key, zone in netlify_dns_zone.this :
    key => zone.id
  }
}

output "dns_nameservers" {
  description = "Nameservers assigned to each DNS zone."

  value = {
    for key, zone in netlify_dns_zone.this :
    key => zone.dns_servers
  }
}

output "dns_record_ids" {
  description = "Map of DNS record IDs."

  value = {
    for key, record in netlify_dns_record.this :
    key => record.id
  }
}
