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
codemd_base_paths=(Dockerfile Dockerfile.rootless cmd/hook.go custom/conf/app.example.ini models/auth/oauth2.go models/issues/comment_list.go models/issues/issue_search.go models/repo/repo_list.go models/user/email_address.go models/user/search.go modules/actions/path_filter.go modules/actions/scoped_workflows.go modules/actions/workflowpattern/workflow_pattern.go modules/actions/workflows.go modules/git/archive.go modules/git/attribute/batch.go modules/git/attribute/checker.go modules/git/catfile_batch.go modules/git/catfile_batch_command.go modules/git/catfile_batch_legacy.go modules/git/catfile_batch_reader.go modules/git/commit.go modules/git/commit2.go modules/git/commit_file.go modules/git/config.go modules/git/diff.go modules/git/git.go modules/git/gitcmd/command.go modules/git/hooks.go modules/git/languagestats/language_stats_get.go modules/git/merge_tree.go modules/git/pipeline/namerev.go modules/git/ref.go modules/git/remote_managed.go modules/git/repo.go modules/git/repo_branch.go modules/git/repo_commit.go modules/git/repo_index.go modules/git/repo_tag.go modules/git/submodule.go modules/git/tag.go modules/git/tree.go modules/glob/glob.go modules/lfs/content_store.go modules/lfs/endpoint.go modules/lfs/http_client.go modules/lfs/pointer_scanner.go modules/lfstransfer/backend/backend.go modules/lfstransfer/limit.go modules/lfstransfer/main.go modules/markup/common/common.go modules/markup/common/linkify.go modules/markup/html.go modules/markup/html_issue.go modules/markup/html_node.go modules/markup/internal/finalprocessor.go modules/markup/jupyter/jupyter.go modules/markup/markdown/markdown.go modules/markup/markdown/math/block_parser.go modules/markup/markdown/math/inline_parser.go modules/markup/render.go modules/migration/pullrequest.go modules/migration/uploader.go modules/packages/conda/metadata.go modules/packages/npm/creator.go modules/packages/nuget/metadata.go modules/repository/repo.go modules/setting/git.go modules/structs/hook.go modules/structs/repo.go modules/structs/repo_branch.go modules/templates/util_render.go routers/api/packages/conda/conda.go routers/api/packages/nuget/api_v2.go routers/api/v1/api.go routers/api/v1/org/hook.go routers/api/v1/org/org.go routers/api/v1/repo/commits.go routers/api/v1/repo/hook.go routers/api/v1/repo/issue.go routers/api/v1/repo/issue_dependency.go routers/api/v1/utils/hook.go routers/common/compare.go routers/common/markup.go routers/init.go routers/private/hook_pre_receive.go routers/private/hook_proc_receive.go routers/web/auth/auth.go routers/web/explore/user.go routers/web/repo/commit.go routers/web/repo/editor.go routers/web/repo/editor_error.go routers/web/repo/editor_util.go routers/web/repo/githttp.go routers/web/repo/issue_new.go routers/web/repo/issue_page_meta.go routers/web/repo/issue_view.go routers/web/repo/pull.go routers/web/repo/render.go routers/web/repo/setting/lfs.go routers/web/repo/view_file.go routers/web/repo/view_home.go routers/web/repo/view_readme.go routers/web/user/notification.go services/actions/notifier_helper.go services/agit/agit.go services/auth/source/oauth2/source_sync.go services/context/repo.go services/convert/pull.go services/doctor/dbconsistency.go services/forms/repo_form.go services/gitdiff/gitdiff.go services/githook/pre_receive.go services/githook/verification.go routers/private/hook_verification.go services/issue/template.go services/lfs/locks.go services/lfs/server.go services/mailer/mail_issue.go services/migrations/dump.go services/migrations/gitea_downloader.go services/migrations/gitea_uploader.go services/migrations/gitlab.go services/migrations/migrate.go services/migrations/onedev.go services/mirror/mirror_pull.go services/mirror/mirror_push.go services/org/org.go services/pull/merge.go services/pull/merge_ref.go services/pull/merge_tree.go services/pull/patch.go services/pull/pull.go services/pull/review.go services/repository/branch.go services/repository/create.go services/repository/files/cherry_pick.go services/repository/files/temp_repo.go services/repository/files/update.go services/repository/generate.go services/repository/gitgraph/graph.go services/user/email.go templates/repo/issue/branch_selector_field.tmpl templates/repo/issue/view_title.tmpl templates/swagger/v1-openapi3.generated.json templates/swagger/v1-swagger.generated.json web_src/js/modules/codeeditor/main.ts)
codemd_base_run() {
  local index="$1" folder="$2" command="$3" out bcode p
  if ! git -C "$root" cat-file -e fab4e500b9f56b928569a22847f72e62b1bd2c11^{commit} 2>/dev/null && ! git -C "$root" fetch --no-tags --quiet --depth=1 origin fab4e500b9f56b928569a22847f72e62b1bd2c11 >/dev/null 2>&1; then echo "CODEMD_BASE $index unavailable"; return 0; fi
  for p in "${codemd_base_paths[@]}"; do
    ( cd "$root" && { git checkout --quiet fab4e500b9f56b928569a22847f72e62b1bd2c11 -- "$p" 2>/dev/null || rm -f -- "$p"; } )
  done
  echo "CODEMD_BASE_OUTPUT $index"
  out="$( cd "$root" && cd "$folder" && timeout 300 bash -c "$command" 2>&1 )"; bcode=$?
  printf "%s\n" "$out" | tail -n 80
  for p in "${codemd_base_paths[@]}"; do
    ( cd "$root" && if git cat-file -e "HEAD:$p" 2>/dev/null; then git checkout --quiet HEAD -- "$p"; else rm -f -- "$p"; fi )
  done
  echo "CODEMD_BASE $index $bcode"
}
if [ "$target" = "all" ] || [ "$target" = "0" ]; then { echo '### CodeMD: changed-line coverage'; echo; echo 'Lines this change touched that the tests ran. The raw reports are in the **codemd-coverage-reports** zip under Artifacts, kept 90 days.'; echo; echo '| File | Changed lines run | Not run |'; echo '|---|---|---|'; } >> "${GITHUB_STEP_SUMMARY:-/dev/null}"; fi
if [ "$target" = "all" ] || [ "$target" = "0" ]; then
code=0; ( cd . && eval 'go test -v ./cmd' ) || code=$?
echo "$code" > "$root/.codemd/test-results/0.exit"
echo "CODEMD_RESULT 0 $code"
if [ "$code" -ne 0 ] && [ "$code" -ne 124 ] && [ "$code" -ne 126 ] && [ "$code" -ne 127 ]; then passes=0; for n in 1 2; do ( cd . && timeout 300 bash -c 'go test -v ./cmd' ) >/dev/null 2>&1 && passes=$((passes+1)); done; echo "CODEMD_RERUN 0 $passes 2"; fi
if [ "$code" -ne 0 ] && [ "$code" -ne 124 ] && [ "$code" -ne 126 ] && [ "$code" -ne 127 ] && [ "${passes:-0}" -eq 0 ]; then codemd_base_run 0 . 'go test -v ./cmd'; fi
fi
if [ "$target" = "all" ] || [ "$target" = "1" ]; then
code=0; ( cd . && eval 'go test -v -coverprofile=.codemd-go-cover.out ./models/auth' ) || code=$?
echo "$code" > "$root/.codemd/test-results/1.exit"
echo "CODEMD_RESULT 1 $code"
( cd . && [ -f .codemd-go-cover.out ] && cp .codemd-go-cover.out "$root/codemd-reports/"1-go-codemd-go-cover.out ) || true
( cd . && eval '( command -v gocover-cobertura >/dev/null 2>&1 || go install github.com/boumenot/gocover-cobertura@latest ) && "$(go env GOPATH)/bin/gocover-cobertura" < .codemd-go-cover.out > .codemd-cobertura.xml' >/dev/null 2>&1 && [ -s .codemd-cobertura.xml ] && cp .codemd-cobertura.xml "$root/codemd-reports/1-cobertura.xml" ) || true
( cd . && python3 "$root/.codemd/coverage_summary.py" go .codemd-go-cover.out models/auth/oauth2.go 700 716 1 700,701,703,708,712,713,714,715,716 ) || true
if [ "$code" -ne 0 ] && [ "$code" -ne 124 ] && [ "$code" -ne 126 ] && [ "$code" -ne 127 ]; then passes=0; for n in 1 2; do ( cd . && timeout 300 bash -c 'go test -v -coverprofile=.codemd-go-cover.out ./models/auth' ) >/dev/null 2>&1 && passes=$((passes+1)); done; echo "CODEMD_RERUN 1 $passes 2"; fi
if [ "$code" -ne 0 ] && [ "$code" -ne 124 ] && [ "$code" -ne 126 ] && [ "$code" -ne 127 ] && [ "${passes:-0}" -eq 0 ]; then codemd_base_run 1 . 'go test -v -coverprofile=.codemd-go-cover.out ./models/auth'; fi
fi
if [ "$target" = "all" ] || [ "$target" = "2" ]; then
code=0; ( cd . && eval 'go test -v ./models/issues' ) || code=$?
echo "$code" > "$root/.codemd/test-results/2.exit"
echo "CODEMD_RESULT 2 $code"
if [ "$code" -ne 0 ] && [ "$code" -ne 124 ] && [ "$code" -ne 126 ] && [ "$code" -ne 127 ]; then passes=0; for n in 1 2; do ( cd . && timeout 300 bash -c 'go test -v ./models/issues' ) >/dev/null 2>&1 && passes=$((passes+1)); done; echo "CODEMD_RERUN 2 $passes 2"; fi
if [ "$code" -ne 0 ] && [ "$code" -ne 124 ] && [ "$code" -ne 126 ] && [ "$code" -ne 127 ] && [ "${passes:-0}" -eq 0 ]; then codemd_base_run 2 . 'go test -v ./models/issues'; fi
fi
if [ "$target" = "all" ] || [ "$target" = "3" ]; then
code=0; ( cd . && eval 'go test -v ./models/issues' ) || code=$?
echo "$code" > "$root/.codemd/test-results/3.exit"
echo "CODEMD_RESULT 3 $code"
if [ "$code" -ne 0 ] && [ "$code" -ne 124 ] && [ "$code" -ne 126 ] && [ "$code" -ne 127 ]; then passes=0; for n in 1 2; do ( cd . && timeout 300 bash -c 'go test -v ./models/issues' ) >/dev/null 2>&1 && passes=$((passes+1)); done; echo "CODEMD_RERUN 3 $passes 2"; fi
if [ "$code" -ne 0 ] && [ "$code" -ne 124 ] && [ "$code" -ne 126 ] && [ "$code" -ne 127 ] && [ "${passes:-0}" -eq 0 ]; then codemd_base_run 3 . 'go test -v ./models/issues'; fi
fi
if [ "$target" = "all" ] || [ "$target" = "4" ]; then
code=0; ( cd . && eval 'go test -v ./models/perm/access' ) || code=$?
echo "$code" > "$root/.codemd/test-results/4.exit"
echo "CODEMD_RESULT 4 $code"
if [ "$code" -ne 0 ] && [ "$code" -ne 124 ] && [ "$code" -ne 126 ] && [ "$code" -ne 127 ]; then passes=0; for n in 1 2; do ( cd . && timeout 300 bash -c 'go test -v ./models/perm/access' ) >/dev/null 2>&1 && passes=$((passes+1)); done; echo "CODEMD_RERUN 4 $passes 2"; fi
if [ "$code" -ne 0 ] && [ "$code" -ne 124 ] && [ "$code" -ne 126 ] && [ "$code" -ne 127 ] && [ "${passes:-0}" -eq 0 ]; then codemd_base_run 4 . 'go test -v ./models/perm/access'; fi
fi
if [ "$target" = "all" ] || [ "$target" = "5" ]; then
code=0; ( cd . && eval 'go test -v -coverprofile=.codemd-go-cover.out ./models/repo' ) || code=$?
echo "$code" > "$root/.codemd/test-results/5.exit"
echo "CODEMD_RESULT 5 $code"
( cd . && [ -f .codemd-go-cover.out ] && cp .codemd-go-cover.out "$root/codemd-reports/"5-go-codemd-go-cover.out ) || true
( cd . && eval '( command -v gocover-cobertura >/dev/null 2>&1 || go install github.com/boumenot/gocover-cobertura@latest ) && "$(go env GOPATH)/bin/gocover-cobertura" < .codemd-go-cover.out > .codemd-cobertura.xml' >/dev/null 2>&1 && [ -s .codemd-cobertura.xml ] && cp .codemd-cobertura.xml "$root/codemd-reports/5-cobertura.xml" ) || true
( cd . && python3 "$root/.codemd/coverage_summary.py" go .codemd-go-cover.out models/repo/repo_list.go 709 720 5 709,710,711,712,713,714,715,716,717,718,719,720 ) || true
if [ "$code" -ne 0 ] && [ "$code" -ne 124 ] && [ "$code" -ne 126 ] && [ "$code" -ne 127 ]; then passes=0; for n in 1 2; do ( cd . && timeout 300 bash -c 'go test -v -coverprofile=.codemd-go-cover.out ./models/repo' ) >/dev/null 2>&1 && passes=$((passes+1)); done; echo "CODEMD_RERUN 5 $passes 2"; fi
if [ "$code" -ne 0 ] && [ "$code" -ne 124 ] && [ "$code" -ne 126 ] && [ "$code" -ne 127 ] && [ "${passes:-0}" -eq 0 ]; then codemd_base_run 5 . 'go test -v -coverprofile=.codemd-go-cover.out ./models/repo'; fi
fi
if [ "$target" = "all" ] || [ "$target" = "6" ]; then
code=0; ( cd . && eval 'go test -v -coverprofile=.codemd-go-cover.out ./models/user' ) || code=$?
echo "$code" > "$root/.codemd/test-results/6.exit"
echo "CODEMD_RESULT 6 $code"
( cd . && [ -f .codemd-go-cover.out ] && cp .codemd-go-cover.out "$root/codemd-reports/"6-go-codemd-go-cover.out ) || true
( cd . && eval '( command -v gocover-cobertura >/dev/null 2>&1 || go install github.com/boumenot/gocover-cobertura@latest ) && "$(go env GOPATH)/bin/gocover-cobertura" < .codemd-go-cover.out > .codemd-cobertura.xml' >/dev/null 2>&1 && [ -s .codemd-cobertura.xml ] && cp .codemd-cobertura.xml "$root/codemd-reports/6-cobertura.xml" ) || true
( cd . && python3 "$root/.codemd/coverage_summary.py" go .codemd-go-cover.out models/user/email_address.go 104 366 6 104,105,106,107,108,230,231,232,233,234,235,236,237,238,239,240,241,242,243,244,245,246,327,328,329,330,332,335,336,337,338,339,349,350,351,352,353,354,355,356,357,358,359,360,361,362,363,364,365,366 ) || true
( cd . && python3 "$root/.codemd/coverage_summary.py" go .codemd-go-cover.out models/user/email_address.go 230 234 6.f0 230,231,232,233,234 ) || true
if [ "$code" -ne 0 ] && [ "$code" -ne 124 ] && [ "$code" -ne 126 ] && [ "$code" -ne 127 ]; then passes=0; for n in 1 2; do ( cd . && timeout 300 bash -c 'go test -v -coverprofile=.codemd-go-cover.out ./models/user' ) >/dev/null 2>&1 && passes=$((passes+1)); done; echo "CODEMD_RERUN 6 $passes 2"; fi
if [ "$code" -ne 0 ] && [ "$code" -ne 124 ] && [ "$code" -ne 126 ] && [ "$code" -ne 127 ] && [ "${passes:-0}" -eq 0 ]; then codemd_base_run 6 . 'go test -v -coverprofile=.codemd-go-cover.out ./models/user'; fi
fi
if [ "$target" = "all" ] || [ "$target" = "7" ]; then
code=0; ( cd . && eval 'go test -v ./models/user' ) || code=$?
echo "$code" > "$root/.codemd/test-results/7.exit"
echo "CODEMD_RESULT 7 $code"
if [ "$code" -ne 0 ] && [ "$code" -ne 124 ] && [ "$code" -ne 126 ] && [ "$code" -ne 127 ]; then passes=0; for n in 1 2; do ( cd . && timeout 300 bash -c 'go test -v ./models/user' ) >/dev/null 2>&1 && passes=$((passes+1)); done; echo "CODEMD_RERUN 7 $passes 2"; fi
if [ "$code" -ne 0 ] && [ "$code" -ne 124 ] && [ "$code" -ne 126 ] && [ "$code" -ne 127 ] && [ "${passes:-0}" -eq 0 ]; then codemd_base_run 7 . 'go test -v ./models/user'; fi
fi
if [ "$target" = "all" ] || [ "$target" = "8" ]; then
code=0; ( cd . && eval 'go test -v -coverprofile=.codemd-go-cover.out ./models/user' ) || code=$?
echo "$code" > "$root/.codemd/test-results/8.exit"
echo "CODEMD_RESULT 8 $code"
( cd . && [ -f .codemd-go-cover.out ] && cp .codemd-go-cover.out "$root/codemd-reports/"8-go-codemd-go-cover.out ) || true
( cd . && eval '( command -v gocover-cobertura >/dev/null 2>&1 || go install github.com/boumenot/gocover-cobertura@latest ) && "$(go env GOPATH)/bin/gocover-cobertura" < .codemd-go-cover.out > .codemd-cobertura.xml' >/dev/null 2>&1 && [ -s .codemd-cobertura.xml ] && cp .codemd-cobertura.xml "$root/codemd-reports/8-cobertura.xml" ) || true
( cd . && python3 "$root/.codemd/coverage_summary.py" go .codemd-go-cover.out models/user/search.go 69 148 8 69,70,73,146,147,148 ) || true
( cd . && python3 "$root/.codemd/coverage_summary.py" go .codemd-go-cover.out models/user/search.go 146 148 8.f0 146,147,148 ) || true
if [ "$code" -ne 0 ] && [ "$code" -ne 124 ] && [ "$code" -ne 126 ] && [ "$code" -ne 127 ]; then passes=0; for n in 1 2; do ( cd . && timeout 300 bash -c 'go test -v -coverprofile=.codemd-go-cover.out ./models/user' ) >/dev/null 2>&1 && passes=$((passes+1)); done; echo "CODEMD_RERUN 8 $passes 2"; fi
if [ "$code" -ne 0 ] && [ "$code" -ne 124 ] && [ "$code" -ne 126 ] && [ "$code" -ne 127 ] && [ "${passes:-0}" -eq 0 ]; then codemd_base_run 8 . 'go test -v -coverprofile=.codemd-go-cover.out ./models/user'; fi
fi
if [ "$target" = "all" ] || [ "$target" = "9" ]; then
code=0; ( cd . && eval 'go test -v ./models/user' ) || code=$?
echo "$code" > "$root/.codemd/test-results/9.exit"
echo "CODEMD_RESULT 9 $code"
if [ "$code" -ne 0 ] && [ "$code" -ne 124 ] && [ "$code" -ne 126 ] && [ "$code" -ne 127 ]; then passes=0; for n in 1 2; do ( cd . && timeout 300 bash -c 'go test -v ./models/user' ) >/dev/null 2>&1 && passes=$((passes+1)); done; echo "CODEMD_RERUN 9 $passes 2"; fi
if [ "$code" -ne 0 ] && [ "$code" -ne 124 ] && [ "$code" -ne 126 ] && [ "$code" -ne 127 ] && [ "${passes:-0}" -eq 0 ]; then codemd_base_run 9 . 'go test -v ./models/user'; fi
fi
if [ "$target" = "all" ] || [ "$target" = "10" ]; then
code=0; ( cd . && eval 'go test -v -coverprofile=.codemd-go-cover.out ./modules/actions' ) || code=$?
echo "$code" > "$root/.codemd/test-results/10.exit"
echo "CODEMD_RESULT 10 $code"
( cd . && [ -f .codemd-go-cover.out ] && cp .codemd-go-cover.out "$root/codemd-reports/"10-go-codemd-go-cover.out ) || true
( cd . && eval '( command -v gocover-cobertura >/dev/null 2>&1 || go install github.com/boumenot/gocover-cobertura@latest ) && "$(go env GOPATH)/bin/gocover-cobertura" < .codemd-go-cover.out > .codemd-cobertura.xml' >/dev/null 2>&1 && [ -s .codemd-cobertura.xml ] && cp .codemd-cobertura.xml "$root/codemd-reports/10-cobertura.xml" ) || true
( cd . && python3 "$root/.codemd/coverage_summary.py" go .codemd-go-cover.out modules/actions/scoped_workflows.go 70 84 10 70,84 ) || true
( cd . && python3 "$root/.codemd/coverage_summary.py" go .codemd-go-cover.out modules/actions/scoped_workflows.go 70 84 10.f0 70,84 ) || true
( cd . && python3 "$root/.codemd/coverage_summary.py" go .codemd-go-cover.out modules/actions/scoped_workflows.go 84 84 10.f1 84 ) || true
( cd . && python3 "$root/.codemd/coverage_summary.py" go .codemd-go-cover.out modules/actions/workflows.go 45 822 10.1 45,46,47,48,49,50,140,141,142,149,150,151,152,153,154,155,156,157,158,159,160,161,162,163,164,165,166,167,168,169,170,171,172,173,174,175,218,226,227,262,269,329,350,382,426,434,435,436,437,438,439,440,441,442,443,444,445,446,447,455,460,463,464,469,470,471,472,473,476,478,479,486,489,491,493,496,498,501,502,503,512,513,514,515,518,553,580,581,584,591,593,596,597,598,603,606,607,608,609,817,818,821,822 ) || true
( cd . && python3 "$root/.codemd/coverage_summary.py" go .codemd-go-cover.out modules/actions/workflows.go 226 269 10.1.f0 226,227,262,269 ) || true
( cd . && python3 "$root/.codemd/coverage_summary.py" go .codemd-go-cover.out modules/actions/workflows.go 269 269 10.1.f1 269 ) || true
( cd . && python3 "$root/.codemd/coverage_summary.py" go .codemd-go-cover.out modules/actions/workflows.go 140 142 10.1.f2 140,141,142 ) || true
if [ "$code" -ne 0 ] && [ "$code" -ne 124 ] && [ "$code" -ne 126 ] && [ "$code" -ne 127 ]; then passes=0; for n in 1 2; do ( cd . && timeout 300 bash -c 'go test -v -coverprofile=.codemd-go-cover.out ./modules/actions' ) >/dev/null 2>&1 && passes=$((passes+1)); done; echo "CODEMD_RERUN 10 $passes 2"; fi
if [ "$code" -ne 0 ] && [ "$code" -ne 124 ] && [ "$code" -ne 126 ] && [ "$code" -ne 127 ] && [ "${passes:-0}" -eq 0 ]; then codemd_base_run 10 . 'go test -v -coverprofile=.codemd-go-cover.out ./modules/actions'; fi
fi
if [ "$target" = "all" ] || [ "$target" = "11" ]; then
code=0; ( cd . && eval 'go test -v -coverprofile=.codemd-go-cover.out ./modules/actions/workflowpattern' ) || code=$?
echo "$code" > "$root/.codemd/test-results/11.exit"
echo "CODEMD_RESULT 11 $code"
( cd . && [ -f .codemd-go-cover.out ] && cp .codemd-go-cover.out "$root/codemd-reports/"11-go-codemd-go-cover.out ) || true
( cd . && eval '( command -v gocover-cobertura >/dev/null 2>&1 || go install github.com/boumenot/gocover-cobertura@latest ) && "$(go env GOPATH)/bin/gocover-cobertura" < .codemd-go-cover.out > .codemd-cobertura.xml' >/dev/null 2>&1 && [ -s .codemd-cobertura.xml ] && cp .codemd-cobertura.xml "$root/codemd-reports/11-cobertura.xml" ) || true
( cd . && python3 "$root/.codemd/coverage_summary.py" go .codemd-go-cover.out modules/actions/workflowpattern/workflow_pattern.go 8 100 11 8,14,15,16,17,27,28,33,34,35,36,37,38,39,40,41,42,43,44,45,46,47,48,49,50,51,52,53,54,55,56,58,62,63,64,65,66,67,68,69,70,71,75,78,83,84,85,87,91,95,96,97,98,99,100 ) || true
( cd . && python3 "$root/.codemd/coverage_summary.py" go .codemd-go-cover.out modules/actions/workflowpattern/workflow_pattern.go 27 28 11.f0 27,28 ) || true
if [ "$code" -ne 0 ] && [ "$code" -ne 124 ] && [ "$code" -ne 126 ] && [ "$code" -ne 127 ]; then passes=0; for n in 1 2; do ( cd . && timeout 300 bash -c 'go test -v -coverprofile=.codemd-go-cover.out ./modules/actions/workflowpattern' ) >/dev/null 2>&1 && passes=$((passes+1)); done; echo "CODEMD_RERUN 11 $passes 2"; fi
if [ "$code" -ne 0 ] && [ "$code" -ne 124 ] && [ "$code" -ne 126 ] && [ "$code" -ne 127 ] && [ "${passes:-0}" -eq 0 ]; then codemd_base_run 11 . 'go test -v -coverprofile=.codemd-go-cover.out ./modules/actions/workflowpattern'; fi
fi
if [ "$target" = "all" ] || [ "$target" = "12" ]; then
code=0; ( cd . && eval 'go test -v ./modules/actions/workflowpattern' ) || code=$?
echo "$code" > "$root/.codemd/test-results/12.exit"
echo "CODEMD_RESULT 12 $code"
if [ "$code" -ne 0 ] && [ "$code" -ne 124 ] && [ "$code" -ne 126 ] && [ "$code" -ne 127 ]; then passes=0; for n in 1 2; do ( cd . && timeout 300 bash -c 'go test -v ./modules/actions/workflowpattern' ) >/dev/null 2>&1 && passes=$((passes+1)); done; echo "CODEMD_RERUN 12 $passes 2"; fi
if [ "$code" -ne 0 ] && [ "$code" -ne 124 ] && [ "$code" -ne 126 ] && [ "$code" -ne 127 ] && [ "${passes:-0}" -eq 0 ]; then codemd_base_run 12 . 'go test -v ./modules/actions/workflowpattern'; fi
fi
if [ "$target" = "all" ] || [ "$target" = "13" ]; then
code=0; ( cd . && eval 'go test -v ./modules/actions' ) || code=$?
echo "$code" > "$root/.codemd/test-results/13.exit"
echo "CODEMD_RESULT 13 $code"
if [ "$code" -ne 0 ] && [ "$code" -ne 124 ] && [ "$code" -ne 126 ] && [ "$code" -ne 127 ]; then passes=0; for n in 1 2; do ( cd . && timeout 300 bash -c 'go test -v ./modules/actions' ) >/dev/null 2>&1 && passes=$((passes+1)); done; echo "CODEMD_RERUN 13 $passes 2"; fi
if [ "$code" -ne 0 ] && [ "$code" -ne 124 ] && [ "$code" -ne 126 ] && [ "$code" -ne 127 ] && [ "${passes:-0}" -eq 0 ]; then codemd_base_run 13 . 'go test -v ./modules/actions'; fi
fi
if [ "$target" = "all" ] || [ "$target" = "14" ]; then
code=0; ( cd . && eval 'go test -v -coverprofile=.codemd-go-cover.out ./modules/git' ) || code=$?
echo "$code" > "$root/.codemd/test-results/14.exit"
echo "CODEMD_RESULT 14 $code"
( cd . && [ -f .codemd-go-cover.out ] && cp .codemd-go-cover.out "$root/codemd-reports/"14-go-codemd-go-cover.out ) || true
( cd . && eval '( command -v gocover-cobertura >/dev/null 2>&1 || go install github.com/boumenot/gocover-cobertura@latest ) && "$(go env GOPATH)/bin/gocover-cobertura" < .codemd-go-cover.out > .codemd-cobertura.xml' >/dev/null 2>&1 && [ -s .codemd-cobertura.xml ] && cp .codemd-cobertura.xml "$root/codemd-reports/14-cobertura.xml" ) || true
( cd . && python3 "$root/.codemd/coverage_summary.py" go .codemd-go-cover.out modules/git/archive.go 33 38 14 33,36,38 ) || true
( cd . && python3 "$root/.codemd/coverage_summary.py" go .codemd-go-cover.out modules/git/catfile_batch_reader.go 40 68 14.1 40,55,68 ) || true
( cd . && python3 "$root/.codemd/coverage_summary.py" go .codemd-go-cover.out modules/git/catfile_batch_reader.go 68 68 14.1.f0 68 ) || true
( cd . && python3 "$root/.codemd/coverage_summary.py" go .codemd-go-cover.out modules/git/merge_tree.go 17 17 14.2 17 ) || true
( cd . && python3 "$root/.codemd/coverage_summary.py" go .codemd-go-cover.out modules/git/merge_tree.go 17 17 14.2.f0 17 ) || true
if [ "$code" -ne 0 ] && [ "$code" -ne 124 ] && [ "$code" -ne 126 ] && [ "$code" -ne 127 ]; then passes=0; for n in 1 2; do ( cd . && timeout 300 bash -c 'go test -v -coverprofile=.codemd-go-cover.out ./modules/git' ) >/dev/null 2>&1 && passes=$((passes+1)); done; echo "CODEMD_RERUN 14 $passes 2"; fi
if [ "$code" -ne 0 ] && [ "$code" -ne 124 ] && [ "$code" -ne 126 ] && [ "$code" -ne 127 ] && [ "${passes:-0}" -eq 0 ]; then codemd_base_run 14 . 'go test -v -coverprofile=.codemd-go-cover.out ./modules/git'; fi
fi
if [ "$target" = "all" ] || [ "$target" = "15" ]; then
code=0; ( cd . && eval 'go test -v ./modules/git' ) || code=$?
echo "$code" > "$root/.codemd/test-results/15.exit"
echo "CODEMD_RESULT 15 $code"
if [ "$code" -ne 0 ] && [ "$code" -ne 124 ] && [ "$code" -ne 126 ] && [ "$code" -ne 127 ]; then passes=0; for n in 1 2; do ( cd . && timeout 300 bash -c 'go test -v ./modules/git' ) >/dev/null 2>&1 && passes=$((passes+1)); done; echo "CODEMD_RERUN 15 $passes 2"; fi
if [ "$code" -ne 0 ] && [ "$code" -ne 124 ] && [ "$code" -ne 126 ] && [ "$code" -ne 127 ] && [ "${passes:-0}" -eq 0 ]; then codemd_base_run 15 . 'go test -v ./modules/git'; fi
fi
if [ "$target" = "all" ] || [ "$target" = "16" ]; then
code=0; ( cd . && eval 'go test -v -coverprofile=.codemd-go-cover.out ./modules/git/attribute' ) || code=$?
echo "$code" > "$root/.codemd/test-results/16.exit"
echo "CODEMD_RESULT 16 $code"
( cd . && [ -f .codemd-go-cover.out ] && cp .codemd-go-cover.out "$root/codemd-reports/"16-go-codemd-go-cover.out ) || true
( cd . && eval '( command -v gocover-cobertura >/dev/null 2>&1 || go install github.com/boumenot/gocover-cobertura@latest ) && "$(go env GOPATH)/bin/gocover-cobertura" < .codemd-go-cover.out > .codemd-cobertura.xml' >/dev/null 2>&1 && [ -s .codemd-cobertura.xml ] && cp .codemd-cobertura.xml "$root/codemd-reports/16-cobertura.xml" ) || true
( cd . && python3 "$root/.codemd/coverage_summary.py" go .codemd-go-cover.out modules/git/attribute/batch.go 32 68 16 32,35,37,42,53,68 ) || true
if [ "$code" -ne 0 ] && [ "$code" -ne 124 ] && [ "$code" -ne 126 ] && [ "$code" -ne 127 ]; then passes=0; for n in 1 2; do ( cd . && timeout 300 bash -c 'go test -v -coverprofile=.codemd-go-cover.out ./modules/git/attribute' ) >/dev/null 2>&1 && passes=$((passes+1)); done; echo "CODEMD_RERUN 16 $passes 2"; fi
if [ "$code" -ne 0 ] && [ "$code" -ne 124 ] && [ "$code" -ne 126 ] && [ "$code" -ne 127 ] && [ "${passes:-0}" -eq 0 ]; then codemd_base_run 16 . 'go test -v -coverprofile=.codemd-go-cover.out ./modules/git/attribute'; fi
fi
if [ "$target" = "all" ] || [ "$target" = "17" ]; then
code=0; ( cd . && eval 'go test -v ./modules/git/attribute' ) || code=$?
echo "$code" > "$root/.codemd/test-results/17.exit"
echo "CODEMD_RESULT 17 $code"
if [ "$code" -ne 0 ] && [ "$code" -ne 124 ] && [ "$code" -ne 126 ] && [ "$code" -ne 127 ]; then passes=0; for n in 1 2; do ( cd . && timeout 300 bash -c 'go test -v ./modules/git/attribute' ) >/dev/null 2>&1 && passes=$((passes+1)); done; echo "CODEMD_RERUN 17 $passes 2"; fi
if [ "$code" -ne 0 ] && [ "$code" -ne 124 ] && [ "$code" -ne 126 ] && [ "$code" -ne 127 ] && [ "${passes:-0}" -eq 0 ]; then codemd_base_run 17 . 'go test -v ./modules/git/attribute'; fi
fi
if [ "$target" = "all" ] || [ "$target" = "18" ]; then
code=0; ( cd . && eval 'go test -v -coverprofile=.codemd-go-cover.out ./modules/git/attribute' ) || code=$?
echo "$code" > "$root/.codemd/test-results/18.exit"
echo "CODEMD_RESULT 18 $code"
( cd . && [ -f .codemd-go-cover.out ] && cp .codemd-go-cover.out "$root/codemd-reports/"18-go-codemd-go-cover.out ) || true
( cd . && eval '( command -v gocover-cobertura >/dev/null 2>&1 || go install github.com/boumenot/gocover-cobertura@latest ) && "$(go env GOPATH)/bin/gocover-cobertura" < .codemd-go-cover.out > .codemd-cobertura.xml' >/dev/null 2>&1 && [ -s .codemd-cobertura.xml ] && cp .codemd-cobertura.xml "$root/codemd-reports/18-cobertura.xml" ) || true
( cd . && python3 "$root/.codemd/coverage_summary.py" go .codemd-go-cover.out modules/git/attribute/checker.go 17 48 18 17,24,36,47,48 ) || true
( cd . && python3 "$root/.codemd/coverage_summary.py" go .codemd-go-cover.out modules/git/attribute/checker.go 47 48 18.f0 47,48 ) || true
if [ "$code" -ne 0 ] && [ "$code" -ne 124 ] && [ "$code" -ne 126 ] && [ "$code" -ne 127 ]; then passes=0; for n in 1 2; do ( cd . && timeout 300 bash -c 'go test -v -coverprofile=.codemd-go-cover.out ./modules/git/attribute' ) >/dev/null 2>&1 && passes=$((passes+1)); done; echo "CODEMD_RERUN 18 $passes 2"; fi
if [ "$code" -ne 0 ] && [ "$code" -ne 124 ] && [ "$code" -ne 126 ] && [ "$code" -ne 127 ] && [ "${passes:-0}" -eq 0 ]; then codemd_base_run 18 . 'go test -v -coverprofile=.codemd-go-cover.out ./modules/git/attribute'; fi
fi
if [ "$target" = "all" ] || [ "$target" = "19" ]; then
code=0; ( cd . && eval 'go test -v ./modules/git/attribute' ) || code=$?
echo "$code" > "$root/.codemd/test-results/19.exit"
echo "CODEMD_RESULT 19 $code"
if [ "$code" -ne 0 ] && [ "$code" -ne 124 ] && [ "$code" -ne 126 ] && [ "$code" -ne 127 ]; then passes=0; for n in 1 2; do ( cd . && timeout 300 bash -c 'go test -v ./modules/git/attribute' ) >/dev/null 2>&1 && passes=$((passes+1)); done; echo "CODEMD_RERUN 19 $passes 2"; fi
if [ "$code" -ne 0 ] && [ "$code" -ne 124 ] && [ "$code" -ne 126 ] && [ "$code" -ne 127 ] && [ "${passes:-0}" -eq 0 ]; then codemd_base_run 19 . 'go test -v ./modules/git/attribute'; fi
fi
exit "$status"
