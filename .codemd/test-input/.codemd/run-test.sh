#!/usr/bin/env bash
root="$(pwd)"
target="${1:-all}"
status=0
mkdir -p "$root/codemd-reports" "$root/.codemd/test-results"
if [ "$target" = "finalize" ]; then
  if [ ! -f "$root/.codemd/test-results/0.exit" ]; then echo "CODEMD_TIMEOUT 0"; echo "CODEMD_RESULT 0 124"; else code="$(cat "$root/.codemd/test-results/0.exit")"; fi
  if [ ! -f "$root/.codemd/test-results/1.exit" ]; then echo "CODEMD_TIMEOUT 1"; echo "CODEMD_RESULT 1 124"; else code="$(cat "$root/.codemd/test-results/1.exit")"; fi
  if [ ! -f "$root/.codemd/test-results/2.exit" ]; then echo "CODEMD_TIMEOUT 2"; echo "CODEMD_RESULT 2 124"; else code="$(cat "$root/.codemd/test-results/2.exit")"; fi
  if [ ! -f "$root/.codemd/test-results/3.exit" ]; then echo "CODEMD_TIMEOUT 3"; echo "CODEMD_RESULT 3 124"; else code="$(cat "$root/.codemd/test-results/3.exit")"; fi
  if [ ! -f "$root/.codemd/test-results/4.exit" ]; then echo "CODEMD_TIMEOUT 4"; echo "CODEMD_RESULT 4 124"; else code="$(cat "$root/.codemd/test-results/4.exit")"; fi
  if [ ! -f "$root/.codemd/test-results/5.exit" ]; then echo "CODEMD_TIMEOUT 5"; echo "CODEMD_RESULT 5 124"; else code="$(cat "$root/.codemd/test-results/5.exit")"; fi
  if [ ! -f "$root/.codemd/test-results/6.exit" ]; then echo "CODEMD_TIMEOUT 6"; echo "CODEMD_RESULT 6 124"; else code="$(cat "$root/.codemd/test-results/6.exit")"; fi
  if [ ! -f "$root/.codemd/test-results/7.exit" ]; then echo "CODEMD_TIMEOUT 7"; echo "CODEMD_RESULT 7 124"; else code="$(cat "$root/.codemd/test-results/7.exit")"; fi
  if [ ! -f "$root/.codemd/test-results/8.exit" ]; then echo "CODEMD_TIMEOUT 8"; echo "CODEMD_RESULT 8 124"; else code="$(cat "$root/.codemd/test-results/8.exit")"; fi
  if [ ! -f "$root/.codemd/test-results/9.exit" ]; then echo "CODEMD_TIMEOUT 9"; echo "CODEMD_RESULT 9 124"; else code="$(cat "$root/.codemd/test-results/9.exit")"; fi
  if [ ! -f "$root/.codemd/test-results/10.exit" ]; then echo "CODEMD_TIMEOUT 10"; echo "CODEMD_RESULT 10 124"; else code="$(cat "$root/.codemd/test-results/10.exit")"; fi
  if [ ! -f "$root/.codemd/test-results/11.exit" ]; then echo "CODEMD_TIMEOUT 11"; echo "CODEMD_RESULT 11 124"; else code="$(cat "$root/.codemd/test-results/11.exit")"; fi
  if [ ! -f "$root/.codemd/test-results/12.exit" ]; then echo "CODEMD_TIMEOUT 12"; echo "CODEMD_RESULT 12 124"; else code="$(cat "$root/.codemd/test-results/12.exit")"; fi
  if [ ! -f "$root/.codemd/test-results/13.exit" ]; then echo "CODEMD_TIMEOUT 13"; echo "CODEMD_RESULT 13 124"; else code="$(cat "$root/.codemd/test-results/13.exit")"; fi
  if [ ! -f "$root/.codemd/test-results/14.exit" ]; then echo "CODEMD_TIMEOUT 14"; echo "CODEMD_RESULT 14 124"; else code="$(cat "$root/.codemd/test-results/14.exit")"; fi
  if [ ! -f "$root/.codemd/test-results/15.exit" ]; then echo "CODEMD_TIMEOUT 15"; echo "CODEMD_RESULT 15 124"; else code="$(cat "$root/.codemd/test-results/15.exit")"; fi
  if [ ! -f "$root/.codemd/test-results/16.exit" ]; then echo "CODEMD_TIMEOUT 16"; echo "CODEMD_RESULT 16 124"; else code="$(cat "$root/.codemd/test-results/16.exit")"; fi
  if [ ! -f "$root/.codemd/test-results/17.exit" ]; then echo "CODEMD_TIMEOUT 17"; echo "CODEMD_RESULT 17 124"; else code="$(cat "$root/.codemd/test-results/17.exit")"; fi
  if [ ! -f "$root/.codemd/test-results/18.exit" ]; then echo "CODEMD_TIMEOUT 18"; echo "CODEMD_RESULT 18 124"; else code="$(cat "$root/.codemd/test-results/18.exit")"; fi
  if [ ! -f "$root/.codemd/test-results/19.exit" ]; then echo "CODEMD_TIMEOUT 19"; echo "CODEMD_RESULT 19 124"; else code="$(cat "$root/.codemd/test-results/19.exit")"; fi
  exit "$status"
fi
codemd_base_paths=(cmd/admin_auth_oauth.go cmd/admin_user_create.go cmd/helper.go custom/conf/app.example.ini docs/guidelines-backend.md modelmigration/migrations.go modelmigration/v29/v383.go modelmigration/v29/v384.go modelmigration/v29/v385.go models/activities/notification_list.go models/activities/repo_activity.go models/audit/action.go models/git/protected_branch.go models/issues/comment.go models/issues/issue_list.go models/issues/pull.go models/issues/pull_list.go models/pull/merge_queue.go models/renderhelper/commit_checker.go models/repo/mirror.go models/repo/pushmirror.go models/repo/release.go models/repo/repo.go models/repo/repo_unit.go models/user/setting_options.go models/user/ssh_keypair.go modules/egress/policy/policy.go modules/git/gitrepo.go modules/git/remote.go modules/git/repo.go modules/git/repo_base.go modules/git/url/url.go modules/indexer/code/indexer.go modules/lfs/endpoint.go modules/migration/null_downloader.go modules/migration/options.go modules/packages/terraform/lock.go modules/private/request.go modules/repository/repo.go modules/reqctx/datastore.go modules/setting/migrations.go modules/structs/issue.go modules/structs/user_key.go modules/templates/util_misc.go modules/util/url.go options/locale/locale_cs-CZ.json options/locale/locale_de-DE.json options/locale/locale_el-GR.json options/locale/locale_en-US.json options/locale/locale_es-ES.json options/locale/locale_fr-FR.json options/locale/locale_ga-IE.json options/locale/locale_ja-JP.json options/locale/locale_ko-KR.json options/locale/locale_lv-LV.json options/locale/locale_pl-PL.json options/locale/locale_pt-BR.json options/locale/locale_pt-PT.json options/locale/locale_tr-TR.json options/locale/locale_uk-UA.json options/locale/locale_zh-CN.json options/locale/locale_zh-TW.json routers/api/packages/rubygems/rubygems.go routers/api/packages/terraform/terraform.go routers/api/v1/api.go routers/api/v1/repo/branch.go routers/api/v1/repo/compare.go routers/api/v1/repo/migrate.go routers/api/v1/repo/mirror.go routers/api/v1/repo/pull.go routers/api/v1/repo/pull_merge_queue.go routers/api/v1/repo/pull_review.go routers/api/v1/repo/repo.go routers/api/v1/repo/transfer.go routers/api/v1/shared/managed_ssh_key.go routers/api/v1/swagger/key.go routers/api/v1/utils/git.go routers/api/v1/utils/hook.go routers/private/internal_repo.go routers/web/org/setting_managed_ssh_key.go routers/web/repo/actions/actions.go routers/web/repo/commit.go routers/web/repo/compare.go routers/web/repo/issue_list.go routers/web/repo/migrate.go routers/web/repo/pull.go routers/web/repo/pull_merge_form.go routers/web/repo/pull_merge_queue.go routers/web/repo/release.go routers/web/repo/setting/protected_branch.go routers/web/repo/setting/setting.go routers/web/repo/view_home.go routers/web/repo/wiki.go routers/web/shared/user/header.go routers/web/user/setting/keys.go routers/web/web.go services/audit/scoped.go services/automerge/automerge.go services/context/api.go services/context/base_form.go services/context/repo.go services/contexttest/context_tests.go services/convert/convert.go services/convert/issue.go services/convert/merge_queue.go services/convert/pull.go services/forms/repo_form.go services/gitproxy/server.go services/issue/comments.go services/issue/pull.go services/issue/suggestion.go services/markup/renderhelper_issueicontitle.go services/mergequeue/mergequeue.go services/mergequeue/service.go services/migrations/dump.go services/migrations/gitea_uploader.go services/migrations/migrate.go services/mirror/mirror_pull.go services/mirror/mirror_push.go services/org/org.go services/pull/check.go services/pull/comment.go services/pull/commit_status.go services/pull/merge.go services/pull/merge_prepare.go services/pull/patch.go services/pull/pull.go services/pull/review.go services/release/release.go services/repository/branch.go services/repository/commitstatus/commitstatus.go services/repository/contributors_graph.go services/repository/files/cherry_pick.go services/repository/files/patch.go services/repository/files/update.go services/repository/managed_ssh_key.go services/repository/managed_ssh_key_unix.go services/repository/managed_ssh_key_windows.go services/repository/migrate.go services/repository/repository.go services/repository/setting.go services/repository/transfer.go services/wiki/wiki.go templates/org/settings/managed_ssh_key.tmpl templates/org/settings/navbar.tmpl templates/repo/branch/list.tmpl templates/repo/diff/compare.tmpl templates/repo/header.tmpl templates/repo/issue/card.tmpl templates/repo/issue/view_content/comments.tmpl templates/repo/issue/view_content/pull_merge_box.tmpl templates/repo/issue/view_title.tmpl templates/repo/migrate/common-clone-addr.tmpl templates/repo/migrate/git.tmpl templates/repo/pulls/merge_queue.tmpl templates/repo/settings/options.tmpl templates/repo/settings/protected_branch.tmpl templates/shared/issueicon.tmpl templates/shared/issuelist.tmpl templates/swagger/v1-openapi3.generated.json templates/swagger/v1-swagger.generated.json templates/user/notification/notification_div.tmpl templates/user/settings/keys.tmpl templates/user/settings/keys_managed_ssh.tmpl web_src/css/repo.css web_src/js/features/issue.ts web_src/js/features/repo-issue-pull.ts web_src/js/features/repo-migration.ts web_src/js/svg.ts web_src/js/types.ts)
codemd_base_run() {
  local index="$1" folder="$2" command="$3" out bcode p
  if ! git -C "$root" cat-file -e c74f35064b542c66a00075114f9e70a67fb8e9a9^{commit} 2>/dev/null && ! git -C "$root" fetch --no-tags --quiet --depth=1 origin c74f35064b542c66a00075114f9e70a67fb8e9a9 >/dev/null 2>&1; then echo "CODEMD_BASE $index unavailable"; return 0; fi
  for p in "${codemd_base_paths[@]}"; do
    ( cd "$root" && { git checkout --quiet c74f35064b542c66a00075114f9e70a67fb8e9a9 -- "$p" 2>/dev/null || rm -f -- "$p"; } )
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
codemd_services cmd/admin_auth_oauth_test.go
code=0; ( cd . && eval 'go test -v -coverprofile=.codemd-go-cover.out ./cmd' ) || code=$?
echo "$code" > "$root/.codemd/test-results/0.exit"
echo "CODEMD_RESULT 0 $code"
( cd . && [ -f .codemd-go-cover.out ] && cp .codemd-go-cover.out "$root/codemd-reports/"0-go-codemd-go-cover.out ) || true
( cd . && eval '( command -v gocover-cobertura >/dev/null 2>&1 || go install github.com/boumenot/gocover-cobertura@latest ) && "$(go env GOPATH)/bin/gocover-cobertura" < .codemd-go-cover.out > .codemd-cobertura.xml' >/dev/null 2>&1 && [ -s .codemd-cobertura.xml ] && cp .codemd-cobertura.xml "$root/codemd-reports/0-cobertura.xml" ) || true
( cd . && python3 "$root/.codemd/coverage_summary.py" go .codemd-go-cover.out cmd/admin_auth_oauth.go 41 256 0 41,42,43,44,164,177,178,179,180,184,198,206,207,208,209,253,254,255,256 ) || true
( cd . && python3 "$root/.codemd/coverage_summary.py" go .codemd-go-cover.out cmd/admin_auth_oauth.go 164 198 0.f0 164,177,178,179,180,184,198 ) || true
if [ "$code" -ne 0 ] && [ "$code" -ne 124 ] && [ "$code" -ne 125 ] && [ "$code" -ne 126 ] && [ "$code" -ne 127 ]; then passes=0; for n in 1 2; do ( cd . && timeout 300 bash -c 'go test -v -coverprofile=.codemd-go-cover.out ./cmd' ) >/dev/null 2>&1 && passes=$((passes+1)); done; echo "CODEMD_RERUN 0 $passes 2"; fi
if [ "$code" -ne 0 ] && [ "$code" -ne 124 ] && [ "$code" -ne 125 ] && [ "$code" -ne 126 ] && [ "$code" -ne 127 ] && [ "${passes:-0}" -eq 0 ]; then codemd_base_run 0 . 'go test -v -coverprofile=.codemd-go-cover.out ./cmd'; fi
fi
if [ "$target" = "all" ] || [ "$target" = "1" ]; then
codemd_services cmd/admin_auth_oauth_test.go
code=0; ( cd . && eval 'go test -v ./cmd' ) || code=$?
echo "$code" > "$root/.codemd/test-results/1.exit"
echo "CODEMD_RESULT 1 $code"
if [ "$code" -ne 0 ] && [ "$code" -ne 124 ] && [ "$code" -ne 125 ] && [ "$code" -ne 126 ] && [ "$code" -ne 127 ]; then passes=0; for n in 1 2; do ( cd . && timeout 300 bash -c 'go test -v ./cmd' ) >/dev/null 2>&1 && passes=$((passes+1)); done; echo "CODEMD_RERUN 1 $passes 2"; fi
if [ "$code" -ne 0 ] && [ "$code" -ne 124 ] && [ "$code" -ne 125 ] && [ "$code" -ne 126 ] && [ "$code" -ne 127 ] && [ "${passes:-0}" -eq 0 ]; then codemd_base_run 1 . 'go test -v ./cmd'; fi
fi
if [ "$target" = "all" ] || [ "$target" = "2" ]; then
codemd_services cmd/admin_user_create_test.go
code=0; ( cd . && eval 'go test -v -coverprofile=.codemd-go-cover.out ./cmd' ) || code=$?
echo "$code" > "$root/.codemd/test-results/2.exit"
echo "CODEMD_RESULT 2 $code"
( cd . && [ -f .codemd-go-cover.out ] && cp .codemd-go-cover.out "$root/codemd-reports/"2-go-codemd-go-cover.out ) || true
( cd . && eval '( command -v gocover-cobertura >/dev/null 2>&1 || go install github.com/boumenot/gocover-cobertura@latest ) && "$(go env GOPATH)/bin/gocover-cobertura" < .codemd-go-cover.out > .codemd-cobertura.xml' >/dev/null 2>&1 && [ -s .codemd-cobertura.xml ] && cp .codemd-cobertura.xml "$root/codemd-reports/2-cobertura.xml" ) || true
( cd . && python3 "$root/.codemd/coverage_summary.py" go .codemd-go-cover.out cmd/admin_user_create.go 16 213 2 16,19,59,128,129,130,131,132,133,134,135,136,137,140,143,144,145,147,148,149,150,151,152,153,154,155,156,157,158,159,199,210,211,212,213 ) || true
if [ "$code" -ne 0 ] && [ "$code" -ne 124 ] && [ "$code" -ne 125 ] && [ "$code" -ne 126 ] && [ "$code" -ne 127 ]; then passes=0; for n in 1 2; do ( cd . && timeout 300 bash -c 'go test -v -coverprofile=.codemd-go-cover.out ./cmd' ) >/dev/null 2>&1 && passes=$((passes+1)); done; echo "CODEMD_RERUN 2 $passes 2"; fi
if [ "$code" -ne 0 ] && [ "$code" -ne 124 ] && [ "$code" -ne 125 ] && [ "$code" -ne 126 ] && [ "$code" -ne 127 ] && [ "${passes:-0}" -eq 0 ]; then codemd_base_run 2 . 'go test -v -coverprofile=.codemd-go-cover.out ./cmd'; fi
fi
if [ "$target" = "all" ] || [ "$target" = "3" ]; then
codemd_services cmd/admin_user_create_test.go
code=0; ( cd . && eval 'go test -v ./cmd' ) || code=$?
echo "$code" > "$root/.codemd/test-results/3.exit"
echo "CODEMD_RESULT 3 $code"
if [ "$code" -ne 0 ] && [ "$code" -ne 124 ] && [ "$code" -ne 125 ] && [ "$code" -ne 126 ] && [ "$code" -ne 127 ]; then passes=0; for n in 1 2; do ( cd . && timeout 300 bash -c 'go test -v ./cmd' ) >/dev/null 2>&1 && passes=$((passes+1)); done; echo "CODEMD_RERUN 3 $passes 2"; fi
if [ "$code" -ne 0 ] && [ "$code" -ne 124 ] && [ "$code" -ne 125 ] && [ "$code" -ne 126 ] && [ "$code" -ne 127 ] && [ "${passes:-0}" -eq 0 ]; then codemd_base_run 3 . 'go test -v ./cmd'; fi
fi
if [ "$target" = "all" ] || [ "$target" = "4" ]; then
codemd_services cmd/main_test.go
code=0; ( cd . && eval 'go test -v -coverprofile=.codemd-go-cover.out ./cmd' ) || code=$?
echo "$code" > "$root/.codemd/test-results/4.exit"
echo "CODEMD_RESULT 4 $code"
( cd . && [ -f .codemd-go-cover.out ] && cp .codemd-go-cover.out "$root/codemd-reports/"4-go-codemd-go-cover.out ) || true
( cd . && eval '( command -v gocover-cobertura >/dev/null 2>&1 || go install github.com/boumenot/gocover-cobertura@latest ) && "$(go env GOPATH)/bin/gocover-cobertura" < .codemd-go-cover.out > .codemd-cobertura.xml' >/dev/null 2>&1 && [ -s .codemd-cobertura.xml ] && cp .codemd-cobertura.xml "$root/codemd-reports/4-cobertura.xml" ) || true
( cd . && python3 "$root/.codemd/coverage_summary.py" go .codemd-go-cover.out cmd/helper.go 150 185 4 150,151,152,153,154,155,156,157,158,159,160,161,162,163,164,165,166,167,168,169,170,171,172,173,174,175,176,177,178,179,180,181,182,183,184,185 ) || true
( cd . && python3 "$root/.codemd/coverage_summary.py" go .codemd-go-cover.out cmd/helper.go 150 185 4.f0 150,151,152,153,154,155,156,157,158,159,160,161,162,163,164,165,166,167,168,169,170,171,172,173,174,175,176,177,178,179,180,181,182,183,184,185 ) || true
if [ "$code" -ne 0 ] && [ "$code" -ne 124 ] && [ "$code" -ne 125 ] && [ "$code" -ne 126 ] && [ "$code" -ne 127 ]; then passes=0; for n in 1 2; do ( cd . && timeout 300 bash -c 'go test -v -coverprofile=.codemd-go-cover.out ./cmd' ) >/dev/null 2>&1 && passes=$((passes+1)); done; echo "CODEMD_RERUN 4 $passes 2"; fi
if [ "$code" -ne 0 ] && [ "$code" -ne 124 ] && [ "$code" -ne 125 ] && [ "$code" -ne 126 ] && [ "$code" -ne 127 ] && [ "${passes:-0}" -eq 0 ]; then codemd_base_run 4 . 'go test -v -coverprofile=.codemd-go-cover.out ./cmd'; fi
fi
if [ "$target" = "all" ] || [ "$target" = "5" ]; then
codemd_services modelmigration/migrations_test.go
code=0; ( cd . && eval 'go test -v -coverprofile=.codemd-go-cover.out ./modelmigration' ) || code=$?
echo "$code" > "$root/.codemd/test-results/5.exit"
echo "CODEMD_RESULT 5 $code"
( cd . && [ -f .codemd-go-cover.out ] && cp .codemd-go-cover.out "$root/codemd-reports/"5-go-codemd-go-cover.out ) || true
( cd . && eval '( command -v gocover-cobertura >/dev/null 2>&1 || go install github.com/boumenot/gocover-cobertura@latest ) && "$(go env GOPATH)/bin/gocover-cobertura" < .codemd-go-cover.out > .codemd-cobertura.xml' >/dev/null 2>&1 && [ -s .codemd-cobertura.xml ] && cp .codemd-cobertura.xml "$root/codemd-reports/5-cobertura.xml" ) || true
( cd . && python3 "$root/.codemd/coverage_summary.py" go .codemd-go-cover.out modelmigration/migrations.go 462 464 5 462,463,464 ) || true
if [ "$code" -ne 0 ] && [ "$code" -ne 124 ] && [ "$code" -ne 125 ] && [ "$code" -ne 126 ] && [ "$code" -ne 127 ]; then passes=0; for n in 1 2; do ( cd . && timeout 300 bash -c 'go test -v -coverprofile=.codemd-go-cover.out ./modelmigration' ) >/dev/null 2>&1 && passes=$((passes+1)); done; echo "CODEMD_RERUN 5 $passes 2"; fi
if [ "$code" -ne 0 ] && [ "$code" -ne 124 ] && [ "$code" -ne 125 ] && [ "$code" -ne 126 ] && [ "$code" -ne 127 ] && [ "${passes:-0}" -eq 0 ]; then codemd_base_run 5 . 'go test -v -coverprofile=.codemd-go-cover.out ./modelmigration'; fi
fi
if [ "$target" = "all" ] || [ "$target" = "6" ]; then
codemd_services modelmigration/v29/v384_test.go
code=0; ( cd . && eval 'go test -v -coverprofile=.codemd-go-cover.out ./modelmigration/v29' ) || code=$?
echo "$code" > "$root/.codemd/test-results/6.exit"
echo "CODEMD_RESULT 6 $code"
( cd . && [ -f .codemd-go-cover.out ] && cp .codemd-go-cover.out "$root/codemd-reports/"6-go-codemd-go-cover.out ) || true
( cd . && eval '( command -v gocover-cobertura >/dev/null 2>&1 || go install github.com/boumenot/gocover-cobertura@latest ) && "$(go env GOPATH)/bin/gocover-cobertura" < .codemd-go-cover.out > .codemd-cobertura.xml' >/dev/null 2>&1 && [ -s .codemd-cobertura.xml ] && cp .codemd-cobertura.xml "$root/codemd-reports/6-cobertura.xml" ) || true
( cd . && python3 "$root/.codemd/coverage_summary.py" go .codemd-go-cover.out modelmigration/v29/v384.go 1 34 6 1,2,3,4,5,6,7,8,9,10,11,12,13,14,15,16,17,18,19,20,21,22,23,24,25,26,27,28,29,30,31,32,33,34 ) || true
if [ "$code" -ne 0 ] && [ "$code" -ne 124 ] && [ "$code" -ne 125 ] && [ "$code" -ne 126 ] && [ "$code" -ne 127 ]; then passes=0; for n in 1 2; do ( cd . && timeout 300 bash -c 'go test -v -coverprofile=.codemd-go-cover.out ./modelmigration/v29' ) >/dev/null 2>&1 && passes=$((passes+1)); done; echo "CODEMD_RERUN 6 $passes 2"; fi
if [ "$code" -ne 0 ] && [ "$code" -ne 124 ] && [ "$code" -ne 125 ] && [ "$code" -ne 126 ] && [ "$code" -ne 127 ] && [ "${passes:-0}" -eq 0 ]; then codemd_base_run 6 . 'go test -v -coverprofile=.codemd-go-cover.out ./modelmigration/v29'; fi
fi
if [ "$target" = "all" ] || [ "$target" = "7" ]; then
codemd_services modelmigration/v29/v384_test.go
code=0; ( cd . && eval 'go test -v ./modelmigration/v29' ) || code=$?
echo "$code" > "$root/.codemd/test-results/7.exit"
echo "CODEMD_RESULT 7 $code"
if [ "$code" -ne 0 ] && [ "$code" -ne 124 ] && [ "$code" -ne 125 ] && [ "$code" -ne 126 ] && [ "$code" -ne 127 ]; then passes=0; for n in 1 2; do ( cd . && timeout 300 bash -c 'go test -v ./modelmigration/v29' ) >/dev/null 2>&1 && passes=$((passes+1)); done; echo "CODEMD_RERUN 7 $passes 2"; fi
if [ "$code" -ne 0 ] && [ "$code" -ne 124 ] && [ "$code" -ne 125 ] && [ "$code" -ne 126 ] && [ "$code" -ne 127 ] && [ "${passes:-0}" -eq 0 ]; then codemd_base_run 7 . 'go test -v ./modelmigration/v29'; fi
fi
if [ "$target" = "all" ] || [ "$target" = "8" ]; then
codemd_services models/activities/notification_test.go
code=0; ( cd . && eval 'go test -v -coverprofile=.codemd-go-cover.out ./models/activities' ) || code=$?
echo "$code" > "$root/.codemd/test-results/8.exit"
echo "CODEMD_RESULT 8 $code"
( cd . && [ -f .codemd-go-cover.out ] && cp .codemd-go-cover.out "$root/codemd-reports/"8-go-codemd-go-cover.out ) || true
( cd . && eval '( command -v gocover-cobertura >/dev/null 2>&1 || go install github.com/boumenot/gocover-cobertura@latest ) && "$(go env GOPATH)/bin/gocover-cobertura" < .codemd-go-cover.out > .codemd-cobertura.xml' >/dev/null 2>&1 && [ -s .codemd-cobertura.xml ] && cp .codemd-cobertura.xml "$root/codemd-reports/8-cobertura.xml" ) || true
( cd . && python3 "$root/.codemd/coverage_summary.py" go .codemd-go-cover.out models/activities/notification_list.go 416 422 8 416,419,422 ) || true
( cd . && python3 "$root/.codemd/coverage_summary.py" go .codemd-go-cover.out models/activities/notification_list.go 416 422 8.f0 416,419,422 ) || true
if [ "$code" -ne 0 ] && [ "$code" -ne 124 ] && [ "$code" -ne 125 ] && [ "$code" -ne 126 ] && [ "$code" -ne 127 ]; then passes=0; for n in 1 2; do ( cd . && timeout 300 bash -c 'go test -v -coverprofile=.codemd-go-cover.out ./models/activities' ) >/dev/null 2>&1 && passes=$((passes+1)); done; echo "CODEMD_RERUN 8 $passes 2"; fi
if [ "$code" -ne 0 ] && [ "$code" -ne 124 ] && [ "$code" -ne 125 ] && [ "$code" -ne 126 ] && [ "$code" -ne 127 ] && [ "${passes:-0}" -eq 0 ]; then codemd_base_run 8 . 'go test -v -coverprofile=.codemd-go-cover.out ./models/activities'; fi
fi
if [ "$target" = "all" ] || [ "$target" = "9" ]; then
codemd_services models/activities/repo_activity_test.go
code=0; ( cd . && eval 'go test -v -coverprofile=.codemd-go-cover.out ./models/activities' ) || code=$?
echo "$code" > "$root/.codemd/test-results/9.exit"
echo "CODEMD_RESULT 9 $code"
( cd . && [ -f .codemd-go-cover.out ] && cp .codemd-go-cover.out "$root/codemd-reports/"9-go-codemd-go-cover.out ) || true
( cd . && eval '( command -v gocover-cobertura >/dev/null 2>&1 || go install github.com/boumenot/gocover-cobertura@latest ) && "$(go env GOPATH)/bin/gocover-cobertura" < .codemd-go-cover.out > .codemd-cobertura.xml' >/dev/null 2>&1 && [ -s .codemd-cobertura.xml ] && cp .codemd-cobertura.xml "$root/codemd-reports/9-cobertura.xml" ) || true
( cd . && python3 "$root/.codemd/coverage_summary.py" go .codemd-go-cover.out models/activities/repo_activity.go 70 74 9 70,74 ) || true
( cd . && python3 "$root/.codemd/coverage_summary.py" go .codemd-go-cover.out models/activities/repo_activity.go 70 74 9.f0 70,74 ) || true
if [ "$code" -ne 0 ] && [ "$code" -ne 124 ] && [ "$code" -ne 125 ] && [ "$code" -ne 126 ] && [ "$code" -ne 127 ]; then passes=0; for n in 1 2; do ( cd . && timeout 300 bash -c 'go test -v -coverprofile=.codemd-go-cover.out ./models/activities' ) >/dev/null 2>&1 && passes=$((passes+1)); done; echo "CODEMD_RERUN 9 $passes 2"; fi
if [ "$code" -ne 0 ] && [ "$code" -ne 124 ] && [ "$code" -ne 125 ] && [ "$code" -ne 126 ] && [ "$code" -ne 127 ] && [ "${passes:-0}" -eq 0 ]; then codemd_base_run 9 . 'go test -v -coverprofile=.codemd-go-cover.out ./models/activities'; fi
fi
if [ "$target" = "all" ] || [ "$target" = "10" ]; then
codemd_services models/git/protected_branch_test.go
code=0; ( cd . && eval 'go test -v -coverprofile=.codemd-go-cover.out ./models/git' ) || code=$?
echo "$code" > "$root/.codemd/test-results/10.exit"
echo "CODEMD_RESULT 10 $code"
( cd . && [ -f .codemd-go-cover.out ] && cp .codemd-go-cover.out "$root/codemd-reports/"10-go-codemd-go-cover.out ) || true
( cd . && eval '( command -v gocover-cobertura >/dev/null 2>&1 || go install github.com/boumenot/gocover-cobertura@latest ) && "$(go env GOPATH)/bin/gocover-cobertura" < .codemd-go-cover.out > .codemd-cobertura.xml' >/dev/null 2>&1 && [ -s .codemd-cobertura.xml ] && cp .codemd-cobertura.xml "$root/codemd-reports/10-cobertura.xml" ) || true
( cd . && python3 "$root/.codemd/coverage_summary.py" go .codemd-go-cover.out models/git/protected_branch.go 102 137 10 102,103,104,105,106,107,108,109,110,111,112,113,114,116,126,127,137 ) || true
if [ "$code" -ne 0 ] && [ "$code" -ne 124 ] && [ "$code" -ne 125 ] && [ "$code" -ne 126 ] && [ "$code" -ne 127 ]; then passes=0; for n in 1 2; do ( cd . && timeout 300 bash -c 'go test -v -coverprofile=.codemd-go-cover.out ./models/git' ) >/dev/null 2>&1 && passes=$((passes+1)); done; echo "CODEMD_RERUN 10 $passes 2"; fi
if [ "$code" -ne 0 ] && [ "$code" -ne 124 ] && [ "$code" -ne 125 ] && [ "$code" -ne 126 ] && [ "$code" -ne 127 ] && [ "${passes:-0}" -eq 0 ]; then codemd_base_run 10 . 'go test -v -coverprofile=.codemd-go-cover.out ./models/git'; fi
fi
if [ "$target" = "all" ] || [ "$target" = "11" ]; then
codemd_services models/git/protected_branch_test.go
code=0; ( cd . && eval 'go test -v ./models/git' ) || code=$?
echo "$code" > "$root/.codemd/test-results/11.exit"
echo "CODEMD_RESULT 11 $code"
if [ "$code" -ne 0 ] && [ "$code" -ne 124 ] && [ "$code" -ne 125 ] && [ "$code" -ne 126 ] && [ "$code" -ne 127 ]; then passes=0; for n in 1 2; do ( cd . && timeout 300 bash -c 'go test -v ./models/git' ) >/dev/null 2>&1 && passes=$((passes+1)); done; echo "CODEMD_RERUN 11 $passes 2"; fi
if [ "$code" -ne 0 ] && [ "$code" -ne 124 ] && [ "$code" -ne 125 ] && [ "$code" -ne 126 ] && [ "$code" -ne 127 ] && [ "${passes:-0}" -eq 0 ]; then codemd_base_run 11 . 'go test -v ./models/git'; fi
fi
if [ "$target" = "all" ] || [ "$target" = "12" ]; then
codemd_services models/issues/comment_test.go
code=0; ( cd . && eval 'go test -v -coverprofile=.codemd-go-cover.out ./models/issues' ) || code=$?
echo "$code" > "$root/.codemd/test-results/12.exit"
echo "CODEMD_RESULT 12 $code"
( cd . && [ -f .codemd-go-cover.out ] && cp .codemd-go-cover.out "$root/codemd-reports/"12-go-codemd-go-cover.out ) || true
( cd . && eval '( command -v gocover-cobertura >/dev/null 2>&1 || go install github.com/boumenot/gocover-cobertura@latest ) && "$(go env GOPATH)/bin/gocover-cobertura" < .codemd-go-cover.out > .codemd-cobertura.xml' >/dev/null 2>&1 && [ -s .codemd-cobertura.xml ] && cp .codemd-cobertura.xml "$root/codemd-reports/12-cobertura.xml" ) || true
( cd . && python3 "$root/.codemd/coverage_summary.py" go .codemd-go-cover.out models/issues/comment.go 263 1313 12 263,264,877,1086,1087,1313 ) || true
( cd . && python3 "$root/.codemd/coverage_summary.py" go .codemd-go-cover.out models/issues/comment.go 1086 1087 12.f0 1086,1087 ) || true
if [ "$code" -ne 0 ] && [ "$code" -ne 124 ] && [ "$code" -ne 125 ] && [ "$code" -ne 126 ] && [ "$code" -ne 127 ]; then passes=0; for n in 1 2; do ( cd . && timeout 300 bash -c 'go test -v -coverprofile=.codemd-go-cover.out ./models/issues' ) >/dev/null 2>&1 && passes=$((passes+1)); done; echo "CODEMD_RERUN 12 $passes 2"; fi
if [ "$code" -ne 0 ] && [ "$code" -ne 124 ] && [ "$code" -ne 125 ] && [ "$code" -ne 126 ] && [ "$code" -ne 127 ] && [ "${passes:-0}" -eq 0 ]; then codemd_base_run 12 . 'go test -v -coverprofile=.codemd-go-cover.out ./models/issues'; fi
fi
if [ "$target" = "all" ] || [ "$target" = "13" ]; then
codemd_services models/issues/issue_list_test.go
code=0; ( cd . && eval 'go test -v -coverprofile=.codemd-go-cover.out ./models/issues' ) || code=$?
echo "$code" > "$root/.codemd/test-results/13.exit"
echo "CODEMD_RESULT 13 $code"
( cd . && [ -f .codemd-go-cover.out ] && cp .codemd-go-cover.out "$root/codemd-reports/"13-go-codemd-go-cover.out ) || true
( cd . && eval '( command -v gocover-cobertura >/dev/null 2>&1 || go install github.com/boumenot/gocover-cobertura@latest ) && "$(go env GOPATH)/bin/gocover-cobertura" < .codemd-go-cover.out > .codemd-cobertura.xml' >/dev/null 2>&1 && [ -s .codemd-cobertura.xml ] && cp .codemd-cobertura.xml "$root/codemd-reports/13-cobertura.xml" ) || true
( cd . && python3 "$root/.codemd/coverage_summary.py" go .codemd-go-cover.out models/issues/issue_list.go 12 284 13 12,16,268,273,274,275,278,279,280,281,282,283,284 ) || true
if [ "$code" -ne 0 ] && [ "$code" -ne 124 ] && [ "$code" -ne 125 ] && [ "$code" -ne 126 ] && [ "$code" -ne 127 ]; then passes=0; for n in 1 2; do ( cd . && timeout 300 bash -c 'go test -v -coverprofile=.codemd-go-cover.out ./models/issues' ) >/dev/null 2>&1 && passes=$((passes+1)); done; echo "CODEMD_RERUN 13 $passes 2"; fi
if [ "$code" -ne 0 ] && [ "$code" -ne 124 ] && [ "$code" -ne 125 ] && [ "$code" -ne 126 ] && [ "$code" -ne 127 ] && [ "${passes:-0}" -eq 0 ]; then codemd_base_run 13 . 'go test -v -coverprofile=.codemd-go-cover.out ./models/issues'; fi
fi
if [ "$target" = "all" ] || [ "$target" = "14" ]; then
codemd_services models/issues/pull_test.go
code=0; ( cd . && eval 'go test -v -coverprofile=.codemd-go-cover.out ./models/issues' ) || code=$?
echo "$code" > "$root/.codemd/test-results/14.exit"
echo "CODEMD_RESULT 14 $code"
( cd . && [ -f .codemd-go-cover.out ] && cp .codemd-go-cover.out "$root/codemd-reports/"14-go-codemd-go-cover.out ) || true
( cd . && eval '( command -v gocover-cobertura >/dev/null 2>&1 || go install github.com/boumenot/gocover-cobertura@latest ) && "$(go env GOPATH)/bin/gocover-cobertura" < .codemd-go-cover.out > .codemd-cobertura.xml' >/dev/null 2>&1 && [ -s .codemd-cobertura.xml ] && cp .codemd-cobertura.xml "$root/codemd-reports/14-cobertura.xml" ) || true
( cd . && python3 "$root/.codemd/coverage_summary.py" go .codemd-go-cover.out models/issues/pull.go 24 691 14 24,167,168,680,681,682,683,684,685,686,687,688,689,690,691 ) || true
if [ "$code" -ne 0 ] && [ "$code" -ne 124 ] && [ "$code" -ne 125 ] && [ "$code" -ne 126 ] && [ "$code" -ne 127 ]; then passes=0; for n in 1 2; do ( cd . && timeout 300 bash -c 'go test -v -coverprofile=.codemd-go-cover.out ./models/issues' ) >/dev/null 2>&1 && passes=$((passes+1)); done; echo "CODEMD_RERUN 14 $passes 2"; fi
if [ "$code" -ne 0 ] && [ "$code" -ne 124 ] && [ "$code" -ne 125 ] && [ "$code" -ne 126 ] && [ "$code" -ne 127 ] && [ "${passes:-0}" -eq 0 ]; then codemd_base_run 14 . 'go test -v -coverprofile=.codemd-go-cover.out ./models/issues'; fi
fi
if [ "$target" = "all" ] || [ "$target" = "15" ]; then
codemd_services models/issues/pull_list_test.go
code=0; ( cd . && eval 'go test -v -coverprofile=.codemd-go-cover.out ./models/issues' ) || code=$?
echo "$code" > "$root/.codemd/test-results/15.exit"
echo "CODEMD_RESULT 15 $code"
( cd . && [ -f .codemd-go-cover.out ] && cp .codemd-go-cover.out "$root/codemd-reports/"15-go-codemd-go-cover.out ) || true
( cd . && eval '( command -v gocover-cobertura >/dev/null 2>&1 || go install github.com/boumenot/gocover-cobertura@latest ) && "$(go env GOPATH)/bin/gocover-cobertura" < .codemd-go-cover.out > .codemd-cobertura.xml' >/dev/null 2>&1 && [ -s .codemd-cobertura.xml ] && cp .codemd-cobertura.xml "$root/codemd-reports/15-cobertura.xml" ) || true
( cd . && python3 "$root/.codemd/coverage_summary.py" go .codemd-go-cover.out models/issues/pull_list.go 407 423 15 407,408,409,410,411,412,413,414,415,416,417,418,419,420,421,422,423 ) || true
( cd . && python3 "$root/.codemd/coverage_summary.py" go .codemd-go-cover.out models/issues/pull_list.go 413 423 15.f0 413,414,415,416,417,418,419,420,421,422,423 ) || true
if [ "$code" -ne 0 ] && [ "$code" -ne 124 ] && [ "$code" -ne 125 ] && [ "$code" -ne 126 ] && [ "$code" -ne 127 ]; then passes=0; for n in 1 2; do ( cd . && timeout 300 bash -c 'go test -v -coverprofile=.codemd-go-cover.out ./models/issues' ) >/dev/null 2>&1 && passes=$((passes+1)); done; echo "CODEMD_RERUN 15 $passes 2"; fi
if [ "$code" -ne 0 ] && [ "$code" -ne 124 ] && [ "$code" -ne 125 ] && [ "$code" -ne 126 ] && [ "$code" -ne 127 ] && [ "${passes:-0}" -eq 0 ]; then codemd_base_run 15 . 'go test -v -coverprofile=.codemd-go-cover.out ./models/issues'; fi
fi
if [ "$target" = "all" ] || [ "$target" = "16" ]; then
codemd_services models/repo/pushmirror_test.go
code=0; ( cd . && eval 'go test -v -coverprofile=.codemd-go-cover.out ./models/repo' ) || code=$?
echo "$code" > "$root/.codemd/test-results/16.exit"
echo "CODEMD_RESULT 16 $code"
( cd . && [ -f .codemd-go-cover.out ] && cp .codemd-go-cover.out "$root/codemd-reports/"16-go-codemd-go-cover.out ) || true
( cd . && eval '( command -v gocover-cobertura >/dev/null 2>&1 || go install github.com/boumenot/gocover-cobertura@latest ) && "$(go env GOPATH)/bin/gocover-cobertura" < .codemd-go-cover.out > .codemd-cobertura.xml' >/dev/null 2>&1 && [ -s .codemd-cobertura.xml ] && cp .codemd-cobertura.xml "$root/codemd-reports/16-cobertura.xml" ) || true
( cd . && python3 "$root/.codemd/coverage_summary.py" go .codemd-go-cover.out models/repo/pushmirror.go 20 25 16 20,21,22,23,24,25 ) || true
if [ "$code" -ne 0 ] && [ "$code" -ne 124 ] && [ "$code" -ne 125 ] && [ "$code" -ne 126 ] && [ "$code" -ne 127 ]; then passes=0; for n in 1 2; do ( cd . && timeout 300 bash -c 'go test -v -coverprofile=.codemd-go-cover.out ./models/repo' ) >/dev/null 2>&1 && passes=$((passes+1)); done; echo "CODEMD_RERUN 16 $passes 2"; fi
if [ "$code" -ne 0 ] && [ "$code" -ne 124 ] && [ "$code" -ne 125 ] && [ "$code" -ne 126 ] && [ "$code" -ne 127 ] && [ "${passes:-0}" -eq 0 ]; then codemd_base_run 16 . 'go test -v -coverprofile=.codemd-go-cover.out ./models/repo'; fi
fi
if [ "$target" = "all" ] || [ "$target" = "17" ]; then
codemd_services services/release/release_test.go
code=0; ( cd . && eval 'go test -v -coverprofile=.codemd-go-cover.out ./services/release' ) || code=$?
echo "$code" > "$root/.codemd/test-results/17.exit"
echo "CODEMD_RESULT 17 $code"
( cd . && [ -f .codemd-go-cover.out ] && cp .codemd-go-cover.out "$root/codemd-reports/"17-go-codemd-go-cover.out ) || true
( cd . && eval '( command -v gocover-cobertura >/dev/null 2>&1 || go install github.com/boumenot/gocover-cobertura@latest ) && "$(go env GOPATH)/bin/gocover-cobertura" < .codemd-go-cover.out > .codemd-cobertura.xml' >/dev/null 2>&1 && [ -s .codemd-cobertura.xml ] && cp .codemd-cobertura.xml "$root/codemd-reports/17-cobertura.xml" ) || true
( cd . && python3 "$root/.codemd/coverage_summary.py" go .codemd-go-cover.out models/repo/release.go 18 427 17 18,380,381,382,383,385,386,413,420,421,422,423,424,425,426,427 ) || true
( cd . && python3 "$root/.codemd/coverage_summary.py" go .codemd-go-cover.out models/repo/release.go 385 386 17.f0 385,386 ) || true
( cd . && python3 "$root/.codemd/coverage_summary.py" go .codemd-go-cover.out services/release/release.go 176 270 17.1 176,181,182,184,192,194,266,270 ) || true
if [ "$code" -ne 0 ] && [ "$code" -ne 124 ] && [ "$code" -ne 125 ] && [ "$code" -ne 126 ] && [ "$code" -ne 127 ]; then passes=0; for n in 1 2; do ( cd . && timeout 300 bash -c 'go test -v -coverprofile=.codemd-go-cover.out ./services/release' ) >/dev/null 2>&1 && passes=$((passes+1)); done; echo "CODEMD_RERUN 17 $passes 2"; fi
if [ "$code" -ne 0 ] && [ "$code" -ne 124 ] && [ "$code" -ne 125 ] && [ "$code" -ne 126 ] && [ "$code" -ne 127 ] && [ "${passes:-0}" -eq 0 ]; then codemd_base_run 17 . 'go test -v -coverprofile=.codemd-go-cover.out ./services/release'; fi
fi
if [ "$target" = "all" ] || [ "$target" = "18" ]; then
codemd_services models/repo/repo_test.go
code=0; ( cd . && eval 'go test -v -coverprofile=.codemd-go-cover.out ./models/repo' ) || code=$?
echo "$code" > "$root/.codemd/test-results/18.exit"
echo "CODEMD_RESULT 18 $code"
( cd . && [ -f .codemd-go-cover.out ] && cp .codemd-go-cover.out "$root/codemd-reports/"18-go-codemd-go-cover.out ) || true
( cd . && eval '( command -v gocover-cobertura >/dev/null 2>&1 || go install github.com/boumenot/gocover-cobertura@latest ) && "$(go env GOPATH)/bin/gocover-cobertura" < .codemd-go-cover.out > .codemd-cobertura.xml' >/dev/null 2>&1 && [ -s .codemd-cobertura.xml ] && cp .codemd-cobertura.xml "$root/codemd-reports/18-cobertura.xml" ) || true
( cd . && python3 "$root/.codemd/coverage_summary.py" go .codemd-go-cover.out models/repo/repo.go 229 422 18 229,421,422 ) || true
if [ "$code" -ne 0 ] && [ "$code" -ne 124 ] && [ "$code" -ne 125 ] && [ "$code" -ne 126 ] && [ "$code" -ne 127 ]; then passes=0; for n in 1 2; do ( cd . && timeout 300 bash -c 'go test -v -coverprofile=.codemd-go-cover.out ./models/repo' ) >/dev/null 2>&1 && passes=$((passes+1)); done; echo "CODEMD_RERUN 18 $passes 2"; fi
if [ "$code" -ne 0 ] && [ "$code" -ne 124 ] && [ "$code" -ne 125 ] && [ "$code" -ne 126 ] && [ "$code" -ne 127 ] && [ "${passes:-0}" -eq 0 ]; then codemd_base_run 18 . 'go test -v -coverprofile=.codemd-go-cover.out ./models/repo'; fi
fi
if [ "$target" = "all" ] || [ "$target" = "19" ]; then
codemd_services models/repo/repo_unit_test.go
code=0; ( cd . && eval 'go test -v -coverprofile=.codemd-go-cover.out ./models/repo' ) || code=$?
echo "$code" > "$root/.codemd/test-results/19.exit"
echo "CODEMD_RESULT 19 $code"
( cd . && [ -f .codemd-go-cover.out ] && cp .codemd-go-cover.out "$root/codemd-reports/"19-go-codemd-go-cover.out ) || true
( cd . && eval '( command -v gocover-cobertura >/dev/null 2>&1 || go install github.com/boumenot/gocover-cobertura@latest ) && "$(go env GOPATH)/bin/gocover-cobertura" < .codemd-go-cover.out > .codemd-cobertura.xml' >/dev/null 2>&1 && [ -s .codemd-cobertura.xml ] && cp .codemd-cobertura.xml "$root/codemd-reports/19-cobertura.xml" ) || true
( cd . && python3 "$root/.codemd/coverage_summary.py" go .codemd-go-cover.out models/repo/repo_unit.go 136 342 19 136,137,138,139,140,141,142,143,144,145,146,147,148,298,299,300,341,342 ) || true
if [ "$code" -ne 0 ] && [ "$code" -ne 124 ] && [ "$code" -ne 125 ] && [ "$code" -ne 126 ] && [ "$code" -ne 127 ]; then passes=0; for n in 1 2; do ( cd . && timeout 300 bash -c 'go test -v -coverprofile=.codemd-go-cover.out ./models/repo' ) >/dev/null 2>&1 && passes=$((passes+1)); done; echo "CODEMD_RERUN 19 $passes 2"; fi
if [ "$code" -ne 0 ] && [ "$code" -ne 124 ] && [ "$code" -ne 125 ] && [ "$code" -ne 126 ] && [ "$code" -ne 127 ] && [ "${passes:-0}" -eq 0 ]; then codemd_base_run 19 . 'go test -v -coverprofile=.codemd-go-cover.out ./models/repo'; fi
fi
exit "$status"
