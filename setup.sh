#!/usr/bin/env bash
# Linux/Mac : clone le projet + lance SonarQube
set -e
git clone https://github.com/lachgar/jenkins2.git
# Linux seulement : requis par Elasticsearch (SonarQube)
[ "$(uname)" = "Linux" ] && sudo sysctl -w vm.max_map_count=262144
docker compose -f sonarqube-compose.yml up -d
docker ps
echo "SonarQube : http://localhost:9999 (admin/admin) - attends ~1-2 min"
