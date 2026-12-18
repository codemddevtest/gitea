#!/usr/bin/env bash
root="$(pwd)"
target="${1:-all}"
status=0
mkdir -p "$root/codemd-reports" "$root/.codemd/test-results"
if [ "$target" = "finalize" ]; then
  if [ ! -f "$root/.codemd/test-results/0.exit" ]; then echo "CODEMD_TIMEOUT 0"; echo "CODEMD_RESULT 0 124"; else code="$(cat "$root/.codemd/test-results/0.exit")"; fi
  if [ ! -f "$root/.codemd/test-results/1.exit" ]; then echo "CODEMD_TIMEOUT 1"; echo "CODEMD_RESULT 1 124"; else code="$(cat "$root/.codemd/test-results/1.exit")"; fi
  exit "$status"
fi
codemd_base_paths=(custom/conf/app.example.ini options/locale/locale_en-US.json options/locale/locale_fr-FR.json options/locale/locale_ja-JP.json routers/web/repo/actions/actions.go routers/web/repo/pull.go routers/web/websocket/websocket.go services/pull/pull.go services/websocket/pull.go services/websocket/websocket.go templates/repo/diff/box.tmpl web_src/css/modules/button.css web_src/js/features/repo-diff.ts web_src/js/modules/worker.ts web_src/js/types.ts web_src/js/user-events.sharedworker.ts)
codemd_base_run() {
  local index="$1" folder="$2" command="$3" out bcode p
  if ! git -C "$root" cat-file -e da51aab5ed3301c3ec5d50551dde01f5b8d91a2b^{commit} 2>/dev/null && ! git -C "$root" fetch --no-tags --quiet --depth=1 origin da51aab5ed3301c3ec5d50551dde01f5b8d91a2b >/dev/null 2>&1; then echo "CODEMD_BASE $index unavailable"; return 0; fi
  for p in "${codemd_base_paths[@]}"; do
    ( cd "$root" && { git checkout --quiet da51aab5ed3301c3ec5d50551dde01f5b8d91a2b -- "$p" 2>/dev/null || rm -f -- "$p"; } )
  done
  echo "CODEMD_BASE_OUTPUT $index"
  out="$( cd "$root" && cd "$folder" && timeout 300 bash -c "$command" 2>&1 )"; bcode=$?
  printf "%s\n" "$out" | tail -n 80
  for p in "${codemd_base_paths[@]}"; do
    ( cd "$root" && if git cat-file -e "HEAD:$p" 2>/dev/null; then git checkout --quiet HEAD -- "$p"; else rm -f -- "$p"; fi )
  done
  echo "CODEMD_BASE $index $bcode"
}
codemd_services() {
  local test_file="$1" dir name port image options ready pattern n
  [ -n "$test_file" ] && [ -f "$root/$test_file" ] && command -v docker >/dev/null 2>&1 || return 0
  dir="$(dirname "$root/$test_file")"
  local files=("$root/$test_file")
  case "$test_file" in *.go) files+=("$dir"/*_test.go);; esac
  [ -f "$dir/conftest.py" ] && files+=("$dir/conftest.py")
  while IFS=$'\t' read -r name port image options ready pattern; do
    grep -qEi -- "$pattern" "${files[@]}" 2>/dev/null || continue
    (exec 3<>"/dev/tcp/127.0.0.1/$port") 2>/dev/null && continue
    [ "$options" = "-" ] && options=""
    echo "CodeMD: starting $name ($image) on port $port: this test names it and the run had none"
    docker run -d --name "codemd-$name" -p "$port:$port" $options "$image" >/dev/null 2>&1 || continue
    grep -qE "[[:space:]]$name([[:space:]]|$)" /etc/hosts || echo "127.0.0.1 $name" | sudo tee -a /etc/hosts >/dev/null 2>&1
    for n in $(seq 1 90); do docker exec "codemd-$name" $ready >/dev/null 2>&1 && break; sleep 1; done
    echo "CODEMD_SERVICE $name"
  done <<'CODEMD_SERVICES'
redis	6379	redis:7	-	redis-cli ping	\bredis\b
postgres	5432	postgres:16	-e POSTGRES_PASSWORD=postgres -e POSTGRES_USER=postgres -e POSTGRES_DB=test -e POSTGRES_HOST_AUTH_METHOD=trust	pg_isready -U postgres -h 127.0.0.1	postgres(ql)?://|:5432\b|psycopg|jackc/pgx|lib/pq\b|asyncpg|POSTGRES_(HOST|URL|DSN)
mysql	3306	mysql:8	-e MYSQL_ALLOW_EMPTY_PASSWORD=yes -e MYSQL_DATABASE=test	mysqladmin ping -h 127.0.0.1 --silent	mysql://|:3306\b|go-sql-driver/mysql|pymysql|MySQLdb|mysql2|MYSQL_(HOST|URL|DSN)
mongo	27017	mongo:7	-	mongosh --quiet --eval 1	mongodb://|:27017\b|mongo-driver|pymongo|mongoose|motor_asyncio
CODEMD_SERVICES
}
if [ "$target" = "all" ] || [ "$target" = "0" ]; then { echo '### CodeMD: changed-line coverage'; echo; echo 'Lines this change touched that the tests ran. The raw reports are in the **codemd-coverage-reports** zip under Artifacts, kept 90 days.'; echo; echo '| File | Changed lines run | Not run |'; echo '|---|---|---|'; } >> "${GITHUB_STEP_SUMMARY:-/dev/null}"; fi
if [ "$target" = "all" ] || [ "$target" = "0" ]; then
codemd_services tests/e2e/events.test.ts
code=0; ( cd . && eval 'npx vitest run "tests/e2e/events.test.ts"' ) || code=$?
echo "$code" > "$root/.codemd/test-results/0.exit"
echo "CODEMD_RESULT 0 $code"
if [ "$code" -ne 0 ] && [ "$code" -ne 124 ] && [ "$code" -ne 125 ] && [ "$code" -ne 126 ] && [ "$code" -ne 127 ]; then passes=0; for n in 1 2; do ( cd . && timeout 300 bash -c 'npx vitest run "tests/e2e/events.test.ts"' ) >/dev/null 2>&1 && passes=$((passes+1)); done; echo "CODEMD_RERUN 0 $passes 2"; fi
if [ "$code" -ne 0 ] && [ "$code" -ne 124 ] && [ "$code" -ne 125 ] && [ "$code" -ne 126 ] && [ "$code" -ne 127 ] && [ "${passes:-0}" -eq 0 ]; then codemd_base_run 0 . 'npx vitest run "tests/e2e/events.test.ts"'; fi
fi
if [ "$target" = "all" ] || [ "$target" = "1" ]; then
codemd_services web_src/js/modules/worker.test.ts
code=0; ( cd . && eval 'if npm install --no-save --no-audit --no-fund "@vitest/coverage-v8@$(node -p "require('"'"'vitest/package.json'"'"').version")" >/dev/null 2>&1; then npx vitest run "web_src/js/modules/worker.test.ts" --coverage --coverage.reporter=json --coverage.include=web_src/js/modules/worker.ts; else npx vitest run "web_src/js/modules/worker.test.ts"; fi' ) || code=$?
echo "$code" > "$root/.codemd/test-results/1.exit"
echo "CODEMD_RESULT 1 $code"
( cd . && [ -f coverage/coverage-final.json ] && cp coverage/coverage-final.json "$root/codemd-reports/"1-istanbul-coverage-final.json ) || true
( cd . && eval 'npx --yes nyc report --temp-dir coverage --reporter=cobertura --report-dir .codemd-cobertura && cp .codemd-cobertura/cobertura-coverage.xml .codemd-cobertura.xml' >/dev/null 2>&1 && [ -s .codemd-cobertura.xml ] && cp .codemd-cobertura.xml "$root/codemd-reports/1-cobertura.xml" ) || true
( cd . && python3 "$root/.codemd/coverage_summary.py" istanbul coverage/coverage-final.json web_src/js/modules/worker.ts 131 135 1 131,132,133,134,135 ) || true
( cd . && python3 "$root/.codemd/coverage_summary.py" istanbul coverage/coverage-final.json web_src/js/modules/worker.ts 132 135 1.f0 132,133,134,135 ) || true
if [ "$code" -ne 0 ] && [ "$code" -ne 124 ] && [ "$code" -ne 125 ] && [ "$code" -ne 126 ] && [ "$code" -ne 127 ]; then passes=0; for n in 1 2; do ( cd . && timeout 300 bash -c 'if npm install --no-save --no-audit --no-fund "@vitest/coverage-v8@$(node -p "require('"'"'vitest/package.json'"'"').version")" >/dev/null 2>&1; then npx vitest run "web_src/js/modules/worker.test.ts" --coverage --coverage.reporter=json --coverage.include=web_src/js/modules/worker.ts; else npx vitest run "web_src/js/modules/worker.test.ts"; fi' ) >/dev/null 2>&1 && passes=$((passes+1)); done; echo "CODEMD_RERUN 1 $passes 2"; fi
if [ "$code" -ne 0 ] && [ "$code" -ne 124 ] && [ "$code" -ne 125 ] && [ "$code" -ne 126 ] && [ "$code" -ne 127 ] && [ "${passes:-0}" -eq 0 ]; then codemd_base_run 1 . 'if npm install --no-save --no-audit --no-fund "@vitest/coverage-v8@$(node -p "require('"'"'vitest/package.json'"'"').version")" >/dev/null 2>&1; then npx vitest run "web_src/js/modules/worker.test.ts" --coverage --coverage.reporter=json --coverage.include=web_src/js/modules/worker.ts; else npx vitest run "web_src/js/modules/worker.test.ts"; fi'; fi
fi
exit "$status"
