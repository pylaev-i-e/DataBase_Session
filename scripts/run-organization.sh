#!/bin/bash

ROOT="$(cd "$(dirname "$0")/.." && pwd)"
MYSQL="mysql -h 127.0.0.1 -P 3307 -u root -proot --default-character-set=utf8mb4"

for task in "$ROOT"/organization/tasks/task*.sql; do
  echo "=== $(basename "$task" .sql) ==="
  $MYSQL organization_test < "$task"
  echo
done
