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
    hempire  = var.hempire_repo_url
    home     = var.home_repo_url
  }

  gitops_tokens = {
    platform = var.platform_token
    hempire  = var.hempire_token
    home     = var.home_token
  }

  platform_repo = "platform"
  platform_path = var.platform_path

  github_user = var.github_user

  registry_host                 = var.registry_host
  registry_ci_password_hash     = var.registry_ci_password_hash
  registry_puller_password_hash = var.registry_puller_password_hash
  registry_puller_password      = var.registry_puller_password

  sso_client_id                = var.sso_client_id
  sso_client_secret            = var.sso_client_secret
  cloudflare_api_token         = var.cloudflare_api_token
  cloudflare_hempire_api_token = var.cloudflare_hempire_api_token
  zitadel_masterkey            = var.zitadel_masterkey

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

  app_secrets = {
    CRM_ZITADEL_CLIENT_SECRET = var.crm_zitadel_client_secret
    BFF_SESSION_SECRET        = var.bff_session_secret
    ADMIN_SESSION_SECRET      = var.admin_session_secret
    BANK_BASIQ_API_KEY        = var.bank_basiq_api_key
    BANK_CLIENT_ID            = var.bank_client_id
    BANK_CLIENT_SECRET        = var.bank_client_secret
    BRIDGE_CLIENT_ID          = var.bridge_client_id
    BRIDGE_CLIENT_SECRET      = var.bridge_client_secret
    BUDGET_CLIENT_ID          = var.budget_client_id
    BUDGET_CLIENT_SECRET      = var.budget_client_secret
    ASSISTANT_CLIENT_ID       = var.assistant_client_id
    ASSISTANT_CLIENT_SECRET   = var.assistant_client_secret
    ASSISTANT_MODEL_API_KEY   = var.assistant_model_api_key
  }

  stable_secrets = {
    grafana_admin_password   = var.grafana_admin_password
    pgadmin_admin_password   = var.pgadmin_admin_password
    zitadel_admin_password   = var.zitadel_admin_password
    hempire_db_password      = var.hempire_db_password
    zitadel_db_password      = var.zitadel_db_password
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
