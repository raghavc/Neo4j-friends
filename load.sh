#!/usr/bin/env bash
set -euo pipefail

docker compose up -d neo4j

until docker compose exec -T neo4j cypher-shell -u neo4j -p friends123 "RETURN 1;" >/dev/null 2>&1; do
  sleep 2
done

docker compose exec -T neo4j cypher-shell -u neo4j -p friends123 -f /var/lib/neo4j/import/import.cypher

echo "Neo4j is at http://localhost:7474"
echo "Login: neo4j / friends123"
