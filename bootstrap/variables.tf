variable "kubeconfig_path" {
  type        = string
  description = "Kubeconfig written by the cluster root module"
}

variable "egress_workers_dedicated" {
  type        = bool
  description = "Taint the egress workers so only workloads that need the tunnel run there. False when an egress worker is also the general worker"
  default     = true
}

variable "argocd_chart_version" {
  type        = string
  description = "argo-cd Helm chart version"
}

variable "platform_path" {
  type        = string
  description = "Local path to a checkout of the platform repo, relative to this directory. Its root kustomization is the one thing applied by hand"
}

variable "platform_repo_url" {
  type        = string
  description = "HTTPS URL of the platform repo: CRDs, storage, ingress, secrets, observability"
}

variable "platform_token" {
  type        = string
  description = "Fine-grained PAT with Contents: Read on the platform repo"
  sensitive   = true
}

variable "home_repo_url" {
  type        = string
  description = "HTTPS URL of the home app repo"
}

variable "home_token" {
  type        = string
  description = "Fine-grained PAT with Contents: Read on the home app repo"
  sensitive   = true
}

variable "github_user" {
  type        = string
  description = "GitHub account the repo tokens belong to"
}

variable "sso_client_id" {
  type        = string
  description = "Client ID of the GitHub OAuth app both Argo CD and Grafana authenticate against"
  sensitive   = true
}

variable "sso_client_secret" {
  type        = string
  description = "Client secret of that OAuth app"
  sensitive   = true
}

variable "cloudflare_api_token" {
  type        = string
  description = "Cloudflare API token with Zone:DNS:Edit on the parent domain"
  sensitive   = true
}

variable "nas_host" {
  type        = string
  description = "Address of the TrueNAS VM"
}

variable "nas_dataset" {
  type        = string
  description = "ZFS dataset democratic-csi provisions under, e.g. tank/k8s. A dataset path, not a mount point"
}

variable "nas_iscsi_portal" {
  type        = string
  description = "host:port of the TrueNAS iSCSI portal, e.g. 10.11.7.5:3260"
}

variable "truenas_api_key" {
  type        = string
  description = "TrueNAS API key democratic-csi provisions both StorageClasses with"
  sensitive   = true
}

variable "s3_access_key" {
  type        = string
  description = "MinIO access key for CNPG backups and the Loki and Tempo chunks"
  sensitive   = true
}

variable "s3_secret_key" {
  type        = string
  description = "MinIO secret key for that bucket"
  sensitive   = true
}

variable "plex_claim_token" {
  type        = string
  description = "Plex claim token from plex.tv/claim, valid for four minutes"
  sensitive   = true
  default     = ""
}

variable "transmission_password" {
  type        = string
  description = "Password for Transmission's web UI and RPC, user tx"
  sensitive   = true
}

variable "immichframe_api_key" {
  type        = string
  description = "Immich API key ImmichFrame reads the library with; generated inside Immich"
  sensitive   = true
  default     = ""
}

variable "paperless_r2_access_key_id" {
  type        = string
  description = "Access key ID of the R2 token the paperless r2-inbox sidecar pulls emailed documents with"
  sensitive   = true
  default     = ""
}

variable "paperless_r2_secret_access_key" {
  type        = string
  description = "Secret access key of the R2 token the paperless r2-inbox sidecar pulls emailed documents with"
  sensitive   = true
  default     = ""
}

variable "cloudflare_account_id" {
  type        = string
  description = "Cloudflare account ID, used to build the R2 endpoint"
  default     = ""
}

variable "renovate_token" {
  type        = string
  description = "GitHub PAT the in-cluster Renovate opens pull requests with, fine-grained with Contents and Pull requests write on the gitops repos"
  sensitive   = true
  default     = ""
}

variable "finance_claude_code_oauth_token" {
  type        = string
  description = "Subscription token the finance assistant runs Claude Code with, from claude setup-token"
  sensitive   = true
  default     = ""
}

variable "finance_slack_bot_token" {
  type        = string
  description = "Bot token (xoxb-) of the finance assistant's Slack app"
  sensitive   = true
  default     = ""
}

variable "finance_slack_app_token" {
  type        = string
  description = "App-level token (xapp-, connections:write) of the finance assistant's Slack app"
  sensitive   = true
  default     = ""
}

variable "finance_slack_owner_id" {
  type        = string
  description = "Slack member ID of the finance assistant's owner, who can instruct it on everything"
  default     = ""
}

variable "finance_slack_partner_id" {
  type        = string
  description = "Slack member ID of the owner's partner, who can instruct the finance assistant on her own workspace and Joint"
  default     = ""
}

variable "finance_slack_channel_id" {
  type        = string
  description = "Slack channel ID of the shared finance channel, where the assistant posts Joint updates. Invite the bot to it"
  default     = ""
}

variable "finance_redbark_api_key" {
  type        = string
  description = "Read-only Redbark API key the finance assistant reaches Redbark's MCP with"
  sensitive   = true
  default     = ""
}

variable "finance_paperless_token" {
  type        = string
  description = "API token of the Paperless user finance-bot, which may only view, add and change documents, view and add tags, and view tasks"
  sensitive   = true
  default     = ""
}

variable "finance_mail_user" {
  type        = string
  description = "IMAP username Proton Bridge gives the finance assistant's mailbox (info in its shell)"
  sensitive   = true
  default     = ""
}

variable "finance_mail_password" {
  type        = string
  description = "IMAP password Proton Bridge generates for the finance assistant's mailbox (info in its shell)"
  sensitive   = true
  default     = ""
}

variable "finance_ghcr_token" {
  type        = string
  description = "Classic GitHub token of github_user with only read:packages, to pull the finance assistant's private images"
  sensitive   = true
  default     = ""
}

variable "grafana_admin_password" {
  type        = string
  description = "Grafana break-glass local admin password"
  sensitive   = true
}

variable "pgadmin_admin_password" {
  type        = string
  description = "pgAdmin break-glass local admin password"
  sensitive   = true
}

variable "immich_db_password" {
  type        = string
  description = "Password of the immich Postgres role"
  sensitive   = true
}

variable "paperless_db_password" {
  type        = string
  description = "Password of the paperless Postgres role"
  sensitive   = true
}

variable "meilisearch_master_key" {
  type        = string
  description = "Meilisearch master key"
  sensitive   = true
}

variable "karakeep_nextauth_secret" {
  type        = string
  description = "Karakeep NextAuth session secret"
  sensitive   = true
}

variable "paperless_secret_key" {
  type        = string
  description = "Paperless Django secret key"
  sensitive   = true
}

variable "paperless_admin_password" {
  type        = string
  description = "Paperless admin password, stored in the database on first start"
  sensitive   = true
}

variable "couchdb_password" {
  type        = string
  description = "CouchDB admin password Obsidian LiveSync clients log in with"
  sensitive   = true
}

variable "couchdb_secret" {
  type        = string
  description = "CouchDB cookie-auth secret"
  sensitive   = true
}

variable "couchdb_erlang_cookie" {
  type        = string
  description = "CouchDB Erlang distribution cookie"
  sensitive   = true
}

variable "volsync_restic_password" {
  type        = string
  description = "Encryption password of every VolSync restic repository. Losing it makes the block-volume backups unreadable"
  sensitive   = true
}
