#!/bin/bash

ROOT="$(cd "$(dirname "$0")/.." && pwd)"
MYSQL="mysql -h 127.0.0.1 -P 3307 -u root -proot"

for task in "$ROOT"/vehicles/tasks/task*.sql; do
  echo "=== $(basename "$task" .sql) ==="
  $MYSQL vehicles_test < "$task"
  echo
done
