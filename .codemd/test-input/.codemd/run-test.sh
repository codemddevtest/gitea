#!/usr/bin/env bash
root="$(pwd)"
target="${1:-all}"
status=0
mkdir -p "$root/codemd-reports" "$root/.codemd/test-results"
if [ "$target" = "finalize" ]; then
  if [ ! -f "$root/.codemd/test-results/0.exit" ]; then if [ -f "$root/.codemd/test-results/0.started" ]; then echo "CODEMD_TIMEOUT 0"; else echo "CODEMD_NOT_REACHED 0"; fi; echo "CODEMD_RESULT 0 124"; else code="$(cat "$root/.codemd/test-results/0.exit")"; fi
  if [ ! -f "$root/.codemd/test-results/1.exit" ]; then if [ -f "$root/.codemd/test-results/1.started" ]; then echo "CODEMD_TIMEOUT 1"; else echo "CODEMD_NOT_REACHED 1"; fi; echo "CODEMD_RESULT 1 124"; else code="$(cat "$root/.codemd/test-results/1.exit")"; fi
  if [ ! -f "$root/.codemd/test-results/2.exit" ]; then if [ -f "$root/.codemd/test-results/2.started" ]; then echo "CODEMD_TIMEOUT 2"; else echo "CODEMD_NOT_REACHED 2"; fi; echo "CODEMD_RESULT 2 124"; else code="$(cat "$root/.codemd/test-results/2.exit")"; fi
  if [ ! -f "$root/.codemd/test-results/3.exit" ]; then if [ -f "$root/.codemd/test-results/3.started" ]; then echo "CODEMD_TIMEOUT 3"; else echo "CODEMD_NOT_REACHED 3"; fi; echo "CODEMD_RESULT 3 124"; else code="$(cat "$root/.codemd/test-results/3.exit")"; fi
  if [ ! -f "$root/.codemd/test-results/4.exit" ]; then if [ -f "$root/.codemd/test-results/4.started" ]; then echo "CODEMD_TIMEOUT 4"; else echo "CODEMD_NOT_REACHED 4"; fi; echo "CODEMD_RESULT 4 124"; else code="$(cat "$root/.codemd/test-results/4.exit")"; fi
  if [ ! -f "$root/.codemd/test-results/5.exit" ]; then if [ -f "$root/.codemd/test-results/5.started" ]; then echo "CODEMD_TIMEOUT 5"; else echo "CODEMD_NOT_REACHED 5"; fi; echo "CODEMD_RESULT 5 124"; else code="$(cat "$root/.codemd/test-results/5.exit")"; fi
  if [ ! -f "$root/.codemd/test-results/6.exit" ]; then if [ -f "$root/.codemd/test-results/6.started" ]; then echo "CODEMD_TIMEOUT 6"; else echo "CODEMD_NOT_REACHED 6"; fi; echo "CODEMD_RESULT 6 124"; else code="$(cat "$root/.codemd/test-results/6.exit")"; fi
  if [ ! -f "$root/.codemd/test-results/7.exit" ]; then if [ -f "$root/.codemd/test-results/7.started" ]; then echo "CODEMD_TIMEOUT 7"; else echo "CODEMD_NOT_REACHED 7"; fi; echo "CODEMD_RESULT 7 124"; else code="$(cat "$root/.codemd/test-results/7.exit")"; fi
  exit "$status"
fi
codemd_base_paths=(modelmigration/migrationtest/tests.go modules/setting/testenv.go routers/api/v1/org/action.go routers/api/v1/repo/action.go routers/api/v1/repo/release.go routers/api/v1/shared/action.go routers/api/v1/user/action.go routers/web/repo/setting/protected_branch.go routers/web/shared/actions/secrets.go routers/web/shared/secrets/secrets.go routers/web/web.go services/actions/variables.go services/release/release.go services/secrets/secrets.go templates/shared/secrets/add_list.tmpl)
codemd_base_put() (
  cd "$root" || exit 1
  export GIT_LITERAL_PATHSPECS=1
  list="$(mktemp)" || exit 1
  trap 'rm -f -- "$list"' EXIT
  git ls-tree -z --name-only "$1" -- "${codemd_base_paths[@]}" >"$list" 2>/dev/null || exit 1
  present=()
  while IFS= read -r -d "" p; do present+=("$p"); done <"$list"
  git rm -r -f --cached --quiet --ignore-unmatch -- "${codemd_base_paths[@]}" >/dev/null 2>&1
  rm -f -- "${codemd_base_paths[@]}" 2>/dev/null
  [ "${#present[@]}" -eq 0 ] || git checkout --quiet "$1" -- "${present[@]}" 2>/dev/null
)
codemd_base_run() {
  local index="$1" folder="$2" command="$3" out bcode
  if ! git -C "$root" cat-file -e 06c6be68f5b0e26c60cab76b676418ce924f7d1a^{commit} 2>/dev/null && ! git -C "$root" fetch --no-tags --quiet --depth=1 origin 06c6be68f5b0e26c60cab76b676418ce924f7d1a >/dev/null 2>&1; then echo "CODEMD_BASE $index unavailable"; return 0; fi
  if ! codemd_base_put 06c6be68f5b0e26c60cab76b676418ce924f7d1a; then codemd_base_put HEAD; echo "CODEMD_BASE $index unavailable"; return 0; fi
  echo "CODEMD_BASE_OUTPUT $index"
  out="$( cd "$root" && cd "$folder" && PYTHONPYCACHEPREFIX="$(mktemp -d 2>/dev/null)" timeout 300 bash -c "$command" 2>&1 )"; bcode=$?
  printf "%s\n" "$out" | tail -n 80
  codemd_base_put HEAD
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
codemd_services cmd/cmdtest/cmd_test.go
: > "$root/.codemd/test-results/0.started"
code=0; ( cd . && eval 'go test -v -coverprofile=.codemd-go-cover.out ./cmd/cmdtest' ) || code=$?
echo "$code" > "$root/.codemd/test-results/0.exit"
echo "CODEMD_RESULT 0 $code"
( cd . && [ -f .codemd-go-cover.out ] && cp .codemd-go-cover.out "$root/codemd-reports/"0-go-codemd-go-cover.out ) || true
( cd . && eval '( command -v gocover-cobertura >/dev/null 2>&1 || go install github.com/boumenot/gocover-cobertura@latest ) && "$(go env GOPATH)/bin/gocover-cobertura" < .codemd-go-cover.out > .codemd-cobertura.xml' >/dev/null 2>&1 && [ -s .codemd-cobertura.xml ] && cp .codemd-cobertura.xml "$root/codemd-reports/0-cobertura.xml" ) || true
( cd . && python3 "$root/.codemd/coverage_summary.py" go .codemd-go-cover.out routers/api/v1/org/action.go 107 107 0 107 ) || true
( cd . && python3 "$root/.codemd/coverage_summary.py" go .codemd-go-cover.out routers/api/v1/org/action.go 107 107 0.f0 107 ) || true
( cd . && python3 "$root/.codemd/coverage_summary.py" go .codemd-go-cover.out routers/api/v1/repo/action.go 122 122 0.1 122 ) || true
( cd . && python3 "$root/.codemd/coverage_summary.py" go .codemd-go-cover.out routers/api/v1/repo/action.go 122 122 0.1.f0 122 ) || true
( cd . && python3 "$root/.codemd/coverage_summary.py" go .codemd-go-cover.out routers/api/v1/user/action.go 47 47 0.2 47 ) || true
( cd . && python3 "$root/.codemd/coverage_summary.py" go .codemd-go-cover.out routers/api/v1/user/action.go 47 47 0.2.f0 47 ) || true
if [ "$code" -ne 0 ] && [ "$code" -ne 124 ] && [ "$code" -ne 125 ] && [ "$code" -ne 126 ] && [ "$code" -ne 127 ]; then passes=0; for n in 1 2; do ( cd . && timeout 300 bash -c 'go test -v -coverprofile=.codemd-go-cover.out ./cmd/cmdtest' ) >/dev/null 2>&1 && passes=$((passes+1)); done; echo "CODEMD_RERUN 0 $passes 2"; fi
if [ "$code" -ne 0 ] && [ "$code" -ne 124 ] && [ "$code" -ne 125 ] && [ "$code" -ne 126 ] && [ "$code" -ne 127 ] && [ "${passes:-0}" -eq 0 ]; then codemd_base_run 0 . 'go test -v -coverprofile=.codemd-go-cover.out ./cmd/cmdtest'; fi
fi
if [ "$target" = "all" ] || [ "$target" = "1" ]; then
codemd_services services/release/release_test.go
: > "$root/.codemd/test-results/1.started"
code=0; ( cd . && eval 'go test -v -coverprofile=.codemd-go-cover.out ./services/release' ) || code=$?
echo "$code" > "$root/.codemd/test-results/1.exit"
echo "CODEMD_RESULT 1 $code"
( cd . && [ -f .codemd-go-cover.out ] && cp .codemd-go-cover.out "$root/codemd-reports/"1-go-codemd-go-cover.out ) || true
( cd . && eval '( command -v gocover-cobertura >/dev/null 2>&1 || go install github.com/boumenot/gocover-cobertura@latest ) && "$(go env GOPATH)/bin/gocover-cobertura" < .codemd-go-cover.out > .codemd-cobertura.xml' >/dev/null 2>&1 && [ -s .codemd-cobertura.xml ] && cp .codemd-cobertura.xml "$root/codemd-reports/1-cobertura.xml" ) || true
( cd . && python3 "$root/.codemd/coverage_summary.py" go .codemd-go-cover.out routers/api/v1/repo/release.go 272 272 1 272 ) || true
( cd . && python3 "$root/.codemd/coverage_summary.py" go .codemd-go-cover.out routers/api/v1/repo/release.go 272 272 1.f0 272 ) || true
( cd . && python3 "$root/.codemd/coverage_summary.py" go .codemd-go-cover.out services/release/release.go 356 362 1.1 356,357,358,359,360,361,362 ) || true
if [ "$code" -ne 0 ] && [ "$code" -ne 124 ] && [ "$code" -ne 125 ] && [ "$code" -ne 126 ] && [ "$code" -ne 127 ]; then passes=0; for n in 1 2; do ( cd . && timeout 300 bash -c 'go test -v -coverprofile=.codemd-go-cover.out ./services/release' ) >/dev/null 2>&1 && passes=$((passes+1)); done; echo "CODEMD_RERUN 1 $passes 2"; fi
if [ "$code" -ne 0 ] && [ "$code" -ne 124 ] && [ "$code" -ne 125 ] && [ "$code" -ne 126 ] && [ "$code" -ne 127 ] && [ "${passes:-0}" -eq 0 ]; then codemd_base_run 1 . 'go test -v -coverprofile=.codemd-go-cover.out ./services/release'; fi
fi
if [ "$target" = "all" ] || [ "$target" = "2" ]; then
codemd_services routers/web/repo/setting/settings_test.go
: > "$root/.codemd/test-results/2.started"
code=0; ( cd . && eval 'go test -v -coverprofile=.codemd-go-cover.out ./routers/web/repo/setting' ) || code=$?
echo "$code" > "$root/.codemd/test-results/2.exit"
echo "CODEMD_RESULT 2 $code"
( cd . && [ -f .codemd-go-cover.out ] && cp .codemd-go-cover.out "$root/codemd-reports/"2-go-codemd-go-cover.out ) || true
( cd . && eval '( command -v gocover-cobertura >/dev/null 2>&1 || go install github.com/boumenot/gocover-cobertura@latest ) && "$(go env GOPATH)/bin/gocover-cobertura" < .codemd-go-cover.out > .codemd-cobertura.xml' >/dev/null 2>&1 && [ -s .codemd-cobertura.xml ] && cp .codemd-cobertura.xml "$root/codemd-reports/2-cobertura.xml" ) || true
( cd . && python3 "$root/.codemd/coverage_summary.py" go .codemd-go-cover.out routers/web/repo/setting/protected_branch.go 164 174 2 164,165,166,171,172,173,174 ) || true
( cd . && python3 "$root/.codemd/coverage_summary.py" go .codemd-go-cover.out routers/web/repo/setting/protected_branch.go 164 174 2.f0 164,165,166,171,172,173,174 ) || true
if [ "$code" -ne 0 ] && [ "$code" -ne 124 ] && [ "$code" -ne 125 ] && [ "$code" -ne 126 ] && [ "$code" -ne 127 ]; then passes=0; for n in 1 2; do ( cd . && timeout 300 bash -c 'go test -v -coverprofile=.codemd-go-cover.out ./routers/web/repo/setting' ) >/dev/null 2>&1 && passes=$((passes+1)); done; echo "CODEMD_RERUN 2 $passes 2"; fi
if [ "$code" -ne 0 ] && [ "$code" -ne 124 ] && [ "$code" -ne 125 ] && [ "$code" -ne 126 ] && [ "$code" -ne 127 ] && [ "${passes:-0}" -eq 0 ]; then codemd_base_run 2 . 'go test -v -coverprofile=.codemd-go-cover.out ./routers/web/repo/setting'; fi
fi
if [ "$target" = "all" ] || [ "$target" = "3" ]; then
codemd_services routers/web/auth/oauth2_provider_test.go
: > "$root/.codemd/test-results/3.started"
code=0; ( cd . && eval 'go test -v -coverprofile=.codemd-go-cover.out ./routers/web/auth' ) || code=$?
echo "$code" > "$root/.codemd/test-results/3.exit"
echo "CODEMD_RESULT 3 $code"
( cd . && [ -f .codemd-go-cover.out ] && cp .codemd-go-cover.out "$root/codemd-reports/"3-go-codemd-go-cover.out ) || true
( cd . && eval '( command -v gocover-cobertura >/dev/null 2>&1 || go install github.com/boumenot/gocover-cobertura@latest ) && "$(go env GOPATH)/bin/gocover-cobertura" < .codemd-go-cover.out > .codemd-cobertura.xml' >/dev/null 2>&1 && [ -s .codemd-cobertura.xml ] && cp .codemd-cobertura.xml "$root/codemd-reports/3-cobertura.xml" ) || true
( cd . && python3 "$root/.codemd/coverage_summary.py" go .codemd-go-cover.out routers/web/web.go 491 492 3 491,492 ) || true
( cd . && python3 "$root/.codemd/coverage_summary.py" go .codemd-go-cover.out routers/web/web.go 491 492 3.f0 491,492 ) || true
if [ "$code" -ne 0 ] && [ "$code" -ne 124 ] && [ "$code" -ne 125 ] && [ "$code" -ne 126 ] && [ "$code" -ne 127 ]; then passes=0; for n in 1 2; do ( cd . && timeout 300 bash -c 'go test -v -coverprofile=.codemd-go-cover.out ./routers/web/auth' ) >/dev/null 2>&1 && passes=$((passes+1)); done; echo "CODEMD_RERUN 3 $passes 2"; fi
if [ "$code" -ne 0 ] && [ "$code" -ne 124 ] && [ "$code" -ne 125 ] && [ "$code" -ne 126 ] && [ "$code" -ne 127 ] && [ "${passes:-0}" -eq 0 ]; then codemd_base_run 3 . 'go test -v -coverprofile=.codemd-go-cover.out ./routers/web/auth'; fi
fi
if [ "$target" = "all" ] || [ "$target" = "4" ]; then
codemd_services models/secret/secret_test.go
: > "$root/.codemd/test-results/4.started"
code=0; ( cd . && eval 'go test -v -coverprofile=.codemd-go-cover.out ./models/secret' ) || code=$?
echo "$code" > "$root/.codemd/test-results/4.exit"
echo "CODEMD_RESULT 4 $code"
( cd . && [ -f .codemd-go-cover.out ] && cp .codemd-go-cover.out "$root/codemd-reports/"4-go-codemd-go-cover.out ) || true
( cd . && eval '( command -v gocover-cobertura >/dev/null 2>&1 || go install github.com/boumenot/gocover-cobertura@latest ) && "$(go env GOPATH)/bin/gocover-cobertura" < .codemd-go-cover.out > .codemd-cobertura.xml' >/dev/null 2>&1 && [ -s .codemd-cobertura.xml ] && cp .codemd-cobertura.xml "$root/codemd-reports/4-cobertura.xml" ) || true
( cd . && python3 "$root/.codemd/coverage_summary.py" go .codemd-go-cover.out services/secrets/secrets.go 12 34 4 12,15,32,33,34 ) || true
( cd . && python3 "$root/.codemd/coverage_summary.py" go .codemd-go-cover.out services/secrets/secrets.go 12 34 4.f0 12,15,32,33,34 ) || true
if [ "$code" -ne 0 ] && [ "$code" -ne 124 ] && [ "$code" -ne 125 ] && [ "$code" -ne 126 ] && [ "$code" -ne 127 ]; then passes=0; for n in 1 2; do ( cd . && timeout 300 bash -c 'go test -v -coverprofile=.codemd-go-cover.out ./models/secret' ) >/dev/null 2>&1 && passes=$((passes+1)); done; echo "CODEMD_RERUN 4 $passes 2"; fi
if [ "$code" -ne 0 ] && [ "$code" -ne 124 ] && [ "$code" -ne 125 ] && [ "$code" -ne 126 ] && [ "$code" -ne 127 ] && [ "${passes:-0}" -eq 0 ]; then codemd_base_run 4 . 'go test -v -coverprofile=.codemd-go-cover.out ./models/secret'; fi
fi
if [ "$target" = "all" ] || [ "$target" = "5" ]; then
codemd_services tests/integration/actions_secrets_test.go
: > "$root/.codemd/test-results/5.started"
code=0; ( cd . && eval 'go test -v ./tests/integration' ) || code=$?
echo "$code" > "$root/.codemd/test-results/5.exit"
echo "CODEMD_RESULT 5 $code"
if [ "$code" -ne 0 ] && [ "$code" -ne 124 ] && [ "$code" -ne 125 ] && [ "$code" -ne 126 ] && [ "$code" -ne 127 ]; then passes=0; for n in 1 2; do ( cd . && timeout 300 bash -c 'go test -v ./tests/integration' ) >/dev/null 2>&1 && passes=$((passes+1)); done; echo "CODEMD_RERUN 5 $passes 2"; fi
if [ "$code" -ne 0 ] && [ "$code" -ne 124 ] && [ "$code" -ne 125 ] && [ "$code" -ne 126 ] && [ "$code" -ne 127 ] && [ "${passes:-0}" -eq 0 ]; then codemd_base_run 5 . 'go test -v ./tests/integration'; fi
fi
if [ "$target" = "all" ] || [ "$target" = "6" ]; then
codemd_services tests/integration/migration-test/migration_test.go
: > "$root/.codemd/test-results/6.started"
code=0; ( cd . && eval 'go test -v ./tests/integration/migration-test' ) || code=$?
echo "$code" > "$root/.codemd/test-results/6.exit"
echo "CODEMD_RESULT 6 $code"
if [ "$code" -ne 0 ] && [ "$code" -ne 124 ] && [ "$code" -ne 125 ] && [ "$code" -ne 126 ] && [ "$code" -ne 127 ]; then passes=0; for n in 1 2; do ( cd . && timeout 300 bash -c 'go test -v ./tests/integration/migration-test' ) >/dev/null 2>&1 && passes=$((passes+1)); done; echo "CODEMD_RERUN 6 $passes 2"; fi
if [ "$code" -ne 0 ] && [ "$code" -ne 124 ] && [ "$code" -ne 125 ] && [ "$code" -ne 126 ] && [ "$code" -ne 127 ] && [ "${passes:-0}" -eq 0 ]; then codemd_base_run 6 . 'go test -v ./tests/integration/migration-test'; fi
fi
if [ "$target" = "all" ] || [ "$target" = "7" ]; then
codemd_services tests/test_utils.go
: > "$root/.codemd/test-results/7.started"
code=0; ( cd . && eval 'go test -v ./tests' ) || code=$?
echo "$code" > "$root/.codemd/test-results/7.exit"
echo "CODEMD_RESULT 7 $code"
if [ "$code" -ne 0 ] && [ "$code" -ne 124 ] && [ "$code" -ne 125 ] && [ "$code" -ne 126 ] && [ "$code" -ne 127 ]; then passes=0; for n in 1 2; do ( cd . && timeout 300 bash -c 'go test -v ./tests' ) >/dev/null 2>&1 && passes=$((passes+1)); done; echo "CODEMD_RERUN 7 $passes 2"; fi
if [ "$code" -ne 0 ] && [ "$code" -ne 124 ] && [ "$code" -ne 125 ] && [ "$code" -ne 126 ] && [ "$code" -ne 127 ] && [ "${passes:-0}" -eq 0 ]; then codemd_base_run 7 . 'go test -v ./tests'; fi
fi
exit "$status"
