data "terraform_remote_state" "cluster" {
  backend = "local"

  config = {
    path = "${path.module}/../cluster/terraform.tfstate"
  }
}

module "bootstrap" {
  source = "../modules/cluster-bootstrap"

  kubeconfig_path        = var.kubeconfig_path
  egress_nodes           = data.terraform_remote_state.cluster.outputs.egress_nodes
  egress_nodes_dedicated = var.egress_workers_dedicated
  argocd_chart_version   = var.argocd_chart_version

  gitops_repos = {
    platform = var.platform_repo_url
    home     = var.home_repo_url
  }

  gitops_tokens = {
    platform = var.platform_token
    home     = var.home_token
  }

  platform_repo = "platform"
  platform_path = var.platform_path

  github_user = var.github_user

  sso_client_id        = var.sso_client_id
  sso_client_secret    = var.sso_client_secret
  cloudflare_api_token = var.cloudflare_api_token

  nas = {
    host         = var.nas_host
    dataset      = var.nas_dataset
    iscsi_portal = var.nas_iscsi_portal
  }

  truenas_api_key = var.truenas_api_key
  s3_access_key   = var.s3_access_key
  s3_secret_key   = var.s3_secret_key

  renovate_token        = var.renovate_token
  plex_claim_token      = var.plex_claim_token
  transmission_password = var.transmission_password
  immichframe_api_key   = var.immichframe_api_key

  paperless_r2_access_key_id     = var.paperless_r2_access_key_id
  paperless_r2_secret_access_key = var.paperless_r2_secret_access_key
  cloudflare_account_id          = var.cloudflare_account_id

  finance_assistant = {
    claude_code_oauth_token = var.finance_claude_code_oauth_token
    slack_bot_token         = var.finance_slack_bot_token
    slack_app_token         = var.finance_slack_app_token
    slack_owner_id          = var.finance_slack_owner_id
    slack_partner_id        = var.finance_slack_partner_id
    slack_channel_id        = var.finance_slack_channel_id
    redbark_api_key         = var.finance_redbark_api_key
    paperless_token         = var.finance_paperless_token
    mail_user               = var.finance_mail_user
    mail_password           = var.finance_mail_password
    ghcr_token              = var.finance_ghcr_token
  }

  stable_secrets = {
    grafana_admin_password   = var.grafana_admin_password
    pgadmin_admin_password   = var.pgadmin_admin_password
    immich_db_password       = var.immich_db_password
    paperless_db_password    = var.paperless_db_password
    meilisearch_master_key   = var.meilisearch_master_key
    karakeep_nextauth_secret = var.karakeep_nextauth_secret
    paperless_secret_key     = var.paperless_secret_key
    paperless_admin_password = var.paperless_admin_password
    couchdb_password         = var.couchdb_password
    couchdb_secret           = var.couchdb_secret
    couchdb_erlang_cookie    = var.couchdb_erlang_cookie
    volsync_restic_password  = var.volsync_restic_password
  }
}
