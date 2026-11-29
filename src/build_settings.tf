resource "netlify_site_build_settings" "this" {
  for_each = var.sites

  site_id = data.netlify_site.this[each.key].id

  build_command     = each.value.build_command
  publish_directory = each.value.publish_directory
  production_branch = each.value.production_branch

  base_directory      = each.value.base_directory
  functions_directory = each.value.functions_directory
  functions_region    = each.value.functions_region

  deploy_previews            = each.value.deploy_previews
  branch_deploy_branches     = each.value.branch_deploy_branches
  branch_deploy_all_branches = each.value.branch_deploy_all_branches

  prevent_non_git_prod_deploys = each.value.prevent_non_git_prod_deploys

  pretty_urls = each.value.pretty_urls
  stop_builds = each.value.stop_builds
}
