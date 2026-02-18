#!/usr/bin/env bash
set -euo pipefail


echo "== GitLab Runner setup for: Страхов Игорь =="

sudo docker volume create gitlab-runner-config >/dev/null

if ! sudo docker ps --format '{{.Names}}' | grep -q '^gitlab-runner$'; then
  echo "[+] Starting gitlab-runner container..."
  sudo docker run -d --name gitlab-runner --restart always \
    -v /var/run/docker.sock:/var/run/docker.sock \
    -v gitlab-runner-config:/etc/gitlab-runner \
    gitlab/gitlab-runner:latest >/dev/null
else
  echo "[i] gitlab-runner container already running."
fi

echo
echo "GitLab → Project → Settings → CI/CD → Runners (Project runners)"
echo
read -rp "GitLab URL (обычно http://gitlab.localdomain/): " GITLAB_URL
read -rp "Registration token: " REG_TOKEN

echo
echo "[+] Registering runner (executor: docker, default image: alpine:3.20)..."
sudo docker exec -it gitlab-runner gitlab-runner register \
  --non-interactive \
  --url "$GITLAB_URL" \
  --registration-token "$REG_TOKEN" \
  --description "runner-strahov-igor" \
  --executor "docker" \
  --docker-image "alpine:3.20" \
  --tag-list "strahov,igor,hw" \
  --run-untagged="true" \
  --locked="false"

echo