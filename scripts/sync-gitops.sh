#!/usr/bin/env bash
set -euo pipefail

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
ROOT="$(cd "$SCRIPT_DIR/.." && pwd)"

resolve() {
  local path="${1:?}"
  (cd "$ROOT/bootstrap" && cd "$path" && pwd)
}

PLATFORM_DIR=$(resolve "${TF_VAR_platform_path:-../platform-gitops}")
HOME_DIR=$(resolve "${TF_VAR_home_path:-../home-gitops}")

echo "Reading cluster outputs..."
cluster_out=$(tofu -chdir="$ROOT/cluster" output -json)

CLUSTER_OUT="$cluster_out" \
  GITHUB_ORG="${GITHUB_ORG:?GITHUB_ORG is not set}" \
  PLATFORM_REPO_URL="${TF_VAR_platform_repo_url:?}" \
  HOME_REPO_URL="${TF_VAR_home_repo_url:?}" \
  PARENT_DOMAIN="${TF_VAR_parent_domain:?}" \
NAS_MEDIA_PATH="${NAS_MEDIA_PATH:?}" \
NAS_PHOTOS_PATH="${NAS_PHOTOS_PATH:?}" \
NAS_KNOWLEDGE_PATH="${NAS_KNOWLEDGE_PATH:?}" \
NAS_EMBY_PATH="${NAS_EMBY_PATH:?}" \
S3_BACKUP_BUCKET="${S3_BACKUP_BUCKET:?}" \
HOME_TZ="${HOME_TZ:?}" \
LLM_ENDPOINT="${LLM_ENDPOINT:?}" \
EGRESS_GATEWAY="${TF_VAR_egress_gateway:?}" \
EGRESS_SUBNET="${EGRESS_SUBNET:?}" \
EGRESS_POD_RANGE="${EGRESS_POD_RANGE:?}" \
EGRESS_TRANSMISSION_ADDRESS="${EGRESS_TRANSMISSION_ADDRESS:?}" \
EGRESS_NATPMP_GATEWAY="${EGRESS_NATPMP_GATEWAY:?}" \
NAMESERVERS="${TF_VAR_nameservers:?}" \
  python3 - "$PLATFORM_DIR" "$HOME_DIR" <<'PYEOF'
import json, os, re, sys

platform_dir, home_dir = sys.argv[1:3]
cluster = {key: value['value'] for key, value in json.loads(os.environ['CLUSTER_OUT']).items()}

apps_path = f"/mnt/{cluster['nas_dataset']}/apps"

home = {
    'TZ':                 os.environ['HOME_TZ'],
    'HOME_ZONE':          cluster['home_dns_zone'],
    'PARENT_ZONE':        os.environ['PARENT_DOMAIN'],
    'HOME_GATEWAY_IP':    cluster['home_gateway_ip'],
    'NAS_HOST':           cluster['nas_host'],
    'NAS_MEDIA_PATH':     os.environ['NAS_MEDIA_PATH'],
    'NAS_PHOTOS_PATH':    os.environ['NAS_PHOTOS_PATH'],
    'NAS_KNOWLEDGE_PATH': os.environ['NAS_KNOWLEDGE_PATH'],
    'NAS_EMBY_PATH':      os.environ['NAS_EMBY_PATH'],
    'NAS_APPS_PATH':      apps_path,
    'S3_ENDPOINT':        cluster['s3_endpoint'],
    'S3_BACKUP_BUCKET':   os.environ['S3_BACKUP_BUCKET'],
    'LLM_ENDPOINT':       os.environ['LLM_ENDPOINT'],
    'EGRESS_GATEWAY':     os.environ['EGRESS_GATEWAY'],
    'EGRESS_SUBNET':      os.environ['EGRESS_SUBNET'],
    'EGRESS_POD_RANGE':   os.environ['EGRESS_POD_RANGE'],
    'EGRESS_TRANSMISSION_ADDRESS': os.environ['EGRESS_TRANSMISSION_ADDRESS'],
    'EGRESS_NATPMP_GATEWAY': os.environ['EGRESS_NATPMP_GATEWAY'],
    'DNS_SERVERS':        ','.join(json.loads(os.environ['NAMESERVERS'])),
}

platform = {
    'DNS_ZONE':          cluster['dns_zone'],
    'PARENT_ZONE':       os.environ['PARENT_DOMAIN'],
    'HOME_GATEWAY_IP':   cluster['home_gateway_ip'],
    'HOME_ZONE':         cluster['home_dns_zone'],
    'repoURL':           os.environ['PLATFORM_REPO_URL'],
    'homeRepoURL':       os.environ['HOME_REPO_URL'],
    'GATEWAY_IP':        cluster['gateway_ip'],
    'METALLB_POOL':      cluster['metallb_pool'],
    'GITHUB_ORG':        os.environ['GITHUB_ORG'],
    'LETSENCRYPT_EMAIL': cluster['letsencrypt_email'],
    'S3_ENDPOINT':       cluster['s3_endpoint'],
    'S3_BACKUP_BUCKET':  os.environ['S3_BACKUP_BUCKET'],
}


def patch(path, values):
    with open(path) as f:
        content = f.read()

    missing = [key for key in values
               if not re.search(rf'^\s+{re.escape(key)}:', content, re.MULTILINE)]
    if missing:
        sys.exit(f'{path} is missing keys: {", ".join(missing)}')

    for key, value in values.items():
        new = re.sub(rf'^(\s+{re.escape(key)}:).*$',
                     lambda m, v=value: f'{m.group(1)} {v}',
                     content, flags=re.MULTILINE)
        if new != content:
            print(f'  {os.path.basename(os.path.dirname(path))}: updated {key}')
        content = new

    with open(path, 'w') as f:
        f.write(content)


patch(f'{platform_dir}/config/cluster-config.yaml', platform)
patch(f'{home_dir}/config/cluster-config.yaml', home)
PYEOF

dirty=0
for dir in "$PLATFORM_DIR" "$HOME_DIR"; do
  git -C "$dir" diff --quiet -- config/cluster-config.yaml && continue
  dirty=1
  git -C "$dir" --no-pager diff -- config/cluster-config.yaml
done

if [ "$dirty" -eq 0 ]; then
  echo "No changes — every cluster-config is already up to date."
else
  cat >&2 <<'MSG'
Cluster configs have been updated. 
MSG
fi
