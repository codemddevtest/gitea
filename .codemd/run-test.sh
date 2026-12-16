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
if [ "$target" = "all" ] || [ "$target" = "0" ]; then { echo '### CodeMD: changed-line coverage'; echo; echo 'Lines this change touched that the tests ran. The raw reports are in the **codemd-coverage-reports** zip under Artifacts, kept 90 days.'; echo; echo '| File | Changed lines run | Not run |'; echo '|---|---|---|'; } >> "${GITHUB_STEP_SUMMARY:-/dev/null}"; fi
if [ "$target" = "all" ] || [ "$target" = "0" ]; then
code=0; ( cd . && eval 'go test -v -coverprofile=.codemd-go-cover.out ./cmd' ) || code=$?
echo "$code" > "$root/.codemd/test-results/0.exit"
echo "CODEMD_RESULT 0 $code"
( cd . && [ -f .codemd-go-cover.out ] && cp .codemd-go-cover.out "$root/codemd-reports/"0-go-codemd-go-cover.out ) || true
( cd . && eval '( command -v gocover-cobertura >/dev/null 2>&1 || go install github.com/boumenot/gocover-cobertura@latest ) && "$(go env GOPATH)/bin/gocover-cobertura" < .codemd-go-cover.out > .codemd-cobertura.xml' >/dev/null 2>&1 && [ -s .codemd-cobertura.xml ] && cp .codemd-cobertura.xml "$root/codemd-reports/0-cobertura.xml" ) || true
( cd . && python3 "$root/.codemd/coverage_summary.py" go .codemd-go-cover.out cmd/admin_auth_ldap.go 248 250 0 248,249,250 ) || true
( cd . && python3 "$root/.codemd/coverage_summary.py" go .codemd-go-cover.out cmd/admin_auth_ldap.go 248 250 0.f0 248,249,250 ) || true
if [ "$code" -ne 0 ] && [ "$code" -ne 124 ] && [ "$code" -ne 126 ] && [ "$code" -ne 127 ]; then passes=0; for n in 1 2; do ( cd . && timeout 300 bash -c 'go test -v -coverprofile=.codemd-go-cover.out ./cmd' ) >/dev/null 2>&1 && passes=$((passes+1)); done; echo "CODEMD_RERUN 0 $passes 2"; fi
fi
if [ "$target" = "all" ] || [ "$target" = "1" ]; then
code=0; ( cd . && eval 'go test -v ./cmd' ) || code=$?
echo "$code" > "$root/.codemd/test-results/1.exit"
echo "CODEMD_RESULT 1 $code"
if [ "$code" -ne 0 ] && [ "$code" -ne 124 ] && [ "$code" -ne 126 ] && [ "$code" -ne 127 ]; then passes=0; for n in 1 2; do ( cd . && timeout 300 bash -c 'go test -v ./cmd' ) >/dev/null 2>&1 && passes=$((passes+1)); done; echo "CODEMD_RERUN 1 $passes 2"; fi
fi
if [ "$target" = "all" ] || [ "$target" = "2" ]; then
code=0; ( cd . && eval 'go test -v -coverprofile=.codemd-go-cover.out ./cmd' ) || code=$?
echo "$code" > "$root/.codemd/test-results/2.exit"
echo "CODEMD_RESULT 2 $code"
( cd . && [ -f .codemd-go-cover.out ] && cp .codemd-go-cover.out "$root/codemd-reports/"2-go-codemd-go-cover.out ) || true
( cd . && eval '( command -v gocover-cobertura >/dev/null 2>&1 || go install github.com/boumenot/gocover-cobertura@latest ) && "$(go env GOPATH)/bin/gocover-cobertura" < .codemd-go-cover.out > .codemd-cobertura.xml' >/dev/null 2>&1 && [ -s .codemd-cobertura.xml ] && cp .codemd-cobertura.xml "$root/codemd-reports/2-cobertura.xml" ) || true
( cd . && python3 "$root/.codemd/coverage_summary.py" go .codemd-go-cover.out cmd/admin_auth_oauth.go 319 321 2 319,320,321 ) || true
if [ "$code" -ne 0 ] && [ "$code" -ne 124 ] && [ "$code" -ne 126 ] && [ "$code" -ne 127 ]; then passes=0; for n in 1 2; do ( cd . && timeout 300 bash -c 'go test -v -coverprofile=.codemd-go-cover.out ./cmd' ) >/dev/null 2>&1 && passes=$((passes+1)); done; echo "CODEMD_RERUN 2 $passes 2"; fi
fi
if [ "$target" = "all" ] || [ "$target" = "3" ]; then
code=0; ( cd . && eval 'go test -v ./cmd' ) || code=$?
echo "$code" > "$root/.codemd/test-results/3.exit"
echo "CODEMD_RESULT 3 $code"
if [ "$code" -ne 0 ] && [ "$code" -ne 124 ] && [ "$code" -ne 126 ] && [ "$code" -ne 127 ]; then passes=0; for n in 1 2; do ( cd . && timeout 300 bash -c 'go test -v ./cmd' ) >/dev/null 2>&1 && passes=$((passes+1)); done; echo "CODEMD_RERUN 3 $passes 2"; fi
fi
if [ "$target" = "all" ] || [ "$target" = "4" ]; then
code=0; ( cd . && eval 'go test -v -coverprofile=.codemd-go-cover.out ./cmd' ) || code=$?
echo "$code" > "$root/.codemd/test-results/4.exit"
echo "CODEMD_RESULT 4 $code"
( cd . && [ -f .codemd-go-cover.out ] && cp .codemd-go-cover.out "$root/codemd-reports/"4-go-codemd-go-cover.out ) || true
( cd . && eval '( command -v gocover-cobertura >/dev/null 2>&1 || go install github.com/boumenot/gocover-cobertura@latest ) && "$(go env GOPATH)/bin/gocover-cobertura" < .codemd-go-cover.out > .codemd-cobertura.xml' >/dev/null 2>&1 && [ -s .codemd-cobertura.xml ] && cp .codemd-cobertura.xml "$root/codemd-reports/4-cobertura.xml" ) || true
( cd . && python3 "$root/.codemd/coverage_summary.py" go .codemd-go-cover.out cmd/admin_auth_smtp.go 197 199 4 197,198,199 ) || true
if [ "$code" -ne 0 ] && [ "$code" -ne 124 ] && [ "$code" -ne 126 ] && [ "$code" -ne 127 ]; then passes=0; for n in 1 2; do ( cd . && timeout 300 bash -c 'go test -v -coverprofile=.codemd-go-cover.out ./cmd' ) >/dev/null 2>&1 && passes=$((passes+1)); done; echo "CODEMD_RERUN 4 $passes 2"; fi
fi
if [ "$target" = "all" ] || [ "$target" = "5" ]; then
code=0; ( cd . && eval 'go test -v ./cmd' ) || code=$?
echo "$code" > "$root/.codemd/test-results/5.exit"
echo "CODEMD_RESULT 5 $code"
if [ "$code" -ne 0 ] && [ "$code" -ne 124 ] && [ "$code" -ne 126 ] && [ "$code" -ne 127 ]; then passes=0; for n in 1 2; do ( cd . && timeout 300 bash -c 'go test -v ./cmd' ) >/dev/null 2>&1 && passes=$((passes+1)); done; echo "CODEMD_RERUN 5 $passes 2"; fi
fi
if [ "$target" = "all" ] || [ "$target" = "6" ]; then
code=0; ( cd . && eval 'go test -v -coverprofile=.codemd-go-cover.out ./cmd' ) || code=$?
echo "$code" > "$root/.codemd/test-results/6.exit"
echo "CODEMD_RESULT 6 $code"
( cd . && [ -f .codemd-go-cover.out ] && cp .codemd-go-cover.out "$root/codemd-reports/"6-go-codemd-go-cover.out ) || true
( cd . && eval '( command -v gocover-cobertura >/dev/null 2>&1 || go install github.com/boumenot/gocover-cobertura@latest ) && "$(go env GOPATH)/bin/gocover-cobertura" < .codemd-go-cover.out > .codemd-cobertura.xml' >/dev/null 2>&1 && [ -s .codemd-cobertura.xml ] && cp .codemd-cobertura.xml "$root/codemd-reports/6-cobertura.xml" ) || true
( cd . && python3 "$root/.codemd/coverage_summary.py" go .codemd-go-cover.out cmd/admin_user_create.go 10 172 6 10,57,58,59,60,123,131,132,133,134,135,136,157,158,159,160,161,162,172 ) || true
if [ "$code" -ne 0 ] && [ "$code" -ne 124 ] && [ "$code" -ne 126 ] && [ "$code" -ne 127 ]; then passes=0; for n in 1 2; do ( cd . && timeout 300 bash -c 'go test -v -coverprofile=.codemd-go-cover.out ./cmd' ) >/dev/null 2>&1 && passes=$((passes+1)); done; echo "CODEMD_RERUN 6 $passes 2"; fi
fi
if [ "$target" = "all" ] || [ "$target" = "7" ]; then
code=0; ( cd . && eval 'go test -v ./cmd' ) || code=$?
echo "$code" > "$root/.codemd/test-results/7.exit"
echo "CODEMD_RESULT 7 $code"
if [ "$code" -ne 0 ] && [ "$code" -ne 124 ] && [ "$code" -ne 126 ] && [ "$code" -ne 127 ]; then passes=0; for n in 1 2; do ( cd . && timeout 300 bash -c 'go test -v ./cmd' ) >/dev/null 2>&1 && passes=$((passes+1)); done; echo "CODEMD_RERUN 7 $passes 2"; fi
fi
if [ "$target" = "all" ] || [ "$target" = "8" ]; then
code=0; ( cd . && eval 'go test -v -coverprofile=.codemd-go-cover.out ./models/auth' ) || code=$?
echo "$code" > "$root/.codemd/test-results/8.exit"
echo "CODEMD_RESULT 8 $code"
( cd . && [ -f .codemd-go-cover.out ] && cp .codemd-go-cover.out "$root/codemd-reports/"8-go-codemd-go-cover.out ) || true
( cd . && eval '( command -v gocover-cobertura >/dev/null 2>&1 || go install github.com/boumenot/gocover-cobertura@latest ) && "$(go env GOPATH)/bin/gocover-cobertura" < .codemd-go-cover.out > .codemd-cobertura.xml' >/dev/null 2>&1 && [ -s .codemd-cobertura.xml ] && cp .codemd-cobertura.xml "$root/codemd-reports/8-cobertura.xml" ) || true
( cd . && python3 "$root/.codemd/coverage_summary.py" go .codemd-go-cover.out models/auth/twofactor.go 16 145 8 16,145 ) || true
if [ "$code" -ne 0 ] && [ "$code" -ne 124 ] && [ "$code" -ne 126 ] && [ "$code" -ne 127 ]; then passes=0; for n in 1 2; do ( cd . && timeout 300 bash -c 'go test -v -coverprofile=.codemd-go-cover.out ./models/auth' ) >/dev/null 2>&1 && passes=$((passes+1)); done; echo "CODEMD_RERUN 8 $passes 2"; fi
fi
if [ "$target" = "all" ] || [ "$target" = "9" ]; then
code=0; ( cd . && eval 'go test -v ./models/auth' ) || code=$?
echo "$code" > "$root/.codemd/test-results/9.exit"
echo "CODEMD_RESULT 9 $code"
if [ "$code" -ne 0 ] && [ "$code" -ne 124 ] && [ "$code" -ne 126 ] && [ "$code" -ne 127 ]; then passes=0; for n in 1 2; do ( cd . && timeout 300 bash -c 'go test -v ./models/auth' ) >/dev/null 2>&1 && passes=$((passes+1)); done; echo "CODEMD_RERUN 9 $passes 2"; fi
fi
if [ "$target" = "all" ] || [ "$target" = "10" ]; then
code=0; ( cd . && eval 'go test -v -coverprofile=.codemd-go-cover.out ./models/git' ) || code=$?
echo "$code" > "$root/.codemd/test-results/10.exit"
echo "CODEMD_RESULT 10 $code"
( cd . && [ -f .codemd-go-cover.out ] && cp .codemd-go-cover.out "$root/codemd-reports/"10-go-codemd-go-cover.out ) || true
( cd . && eval '( command -v gocover-cobertura >/dev/null 2>&1 || go install github.com/boumenot/gocover-cobertura@latest ) && "$(go env GOPATH)/bin/gocover-cobertura" < .codemd-go-cover.out > .codemd-cobertura.xml' >/dev/null 2>&1 && [ -s .codemd-cobertura.xml ] && cp .codemd-cobertura.xml "$root/codemd-reports/10-cobertura.xml" ) || true
( cd . && python3 "$root/.codemd/coverage_summary.py" go .codemd-go-cover.out models/git/protected_branch.go 281 355 10 281,282,285,326,329,333,336,337,341,342,343,344,345,346,347,348,349,350,351,352,353,354,355 ) || true
( cd . && python3 "$root/.codemd/coverage_summary.py" go .codemd-go-cover.out models/git/protected_branch.go 326 355 10.f0 326,329,333,336,337,341,342,343,344,345,346,347,348,349,350,351,352,353,354,355 ) || true
if [ "$code" -ne 0 ] && [ "$code" -ne 124 ] && [ "$code" -ne 126 ] && [ "$code" -ne 127 ]; then passes=0; for n in 1 2; do ( cd . && timeout 300 bash -c 'go test -v -coverprofile=.codemd-go-cover.out ./models/git' ) >/dev/null 2>&1 && passes=$((passes+1)); done; echo "CODEMD_RERUN 10 $passes 2"; fi
fi
if [ "$target" = "all" ] || [ "$target" = "11" ]; then
code=0; ( cd . && eval 'go test -v ./models/git' ) || code=$?
echo "$code" > "$root/.codemd/test-results/11.exit"
echo "CODEMD_RESULT 11 $code"
if [ "$code" -ne 0 ] && [ "$code" -ne 124 ] && [ "$code" -ne 126 ] && [ "$code" -ne 127 ]; then passes=0; for n in 1 2; do ( cd . && timeout 300 bash -c 'go test -v ./models/git' ) >/dev/null 2>&1 && passes=$((passes+1)); done; echo "CODEMD_RERUN 11 $passes 2"; fi
fi
if [ "$target" = "all" ] || [ "$target" = "12" ]; then
code=0; ( cd . && eval 'go test -v ./models/issues' ) || code=$?
echo "$code" > "$root/.codemd/test-results/12.exit"
echo "CODEMD_RESULT 12 $code"
if [ "$code" -ne 0 ] && [ "$code" -ne 124 ] && [ "$code" -ne 126 ] && [ "$code" -ne 127 ]; then passes=0; for n in 1 2; do ( cd . && timeout 300 bash -c 'go test -v ./models/issues' ) >/dev/null 2>&1 && passes=$((passes+1)); done; echo "CODEMD_RERUN 12 $passes 2"; fi
fi
if [ "$target" = "all" ] || [ "$target" = "13" ]; then
code=0; ( cd . && eval 'go test -v -coverprofile=.codemd-go-cover.out ./models/issues' ) || code=$?
echo "$code" > "$root/.codemd/test-results/13.exit"
echo "CODEMD_RESULT 13 $code"
( cd . && [ -f .codemd-go-cover.out ] && cp .codemd-go-cover.out "$root/codemd-reports/"13-go-codemd-go-cover.out ) || true
( cd . && eval '( command -v gocover-cobertura >/dev/null 2>&1 || go install github.com/boumenot/gocover-cobertura@latest ) && "$(go env GOPATH)/bin/gocover-cobertura" < .codemd-go-cover.out > .codemd-cobertura.xml' >/dev/null 2>&1 && [ -s .codemd-cobertura.xml ] && cp .codemd-cobertura.xml "$root/codemd-reports/13-cobertura.xml" ) || true
( cd . && python3 "$root/.codemd/coverage_summary.py" go .codemd-go-cover.out models/issues/dependency.go 72 131 13 72,73,74,75,129,130,131 ) || true
if [ "$code" -ne 0 ] && [ "$code" -ne 124 ] && [ "$code" -ne 126 ] && [ "$code" -ne 127 ]; then passes=0; for n in 1 2; do ( cd . && timeout 300 bash -c 'go test -v -coverprofile=.codemd-go-cover.out ./models/issues' ) >/dev/null 2>&1 && passes=$((passes+1)); done; echo "CODEMD_RERUN 13 $passes 2"; fi
fi
if [ "$target" = "all" ] || [ "$target" = "14" ]; then
code=0; ( cd . && eval 'go test -v ./models/issues' ) || code=$?
echo "$code" > "$root/.codemd/test-results/14.exit"
echo "CODEMD_RESULT 14 $code"
if [ "$code" -ne 0 ] && [ "$code" -ne 124 ] && [ "$code" -ne 126 ] && [ "$code" -ne 127 ]; then passes=0; for n in 1 2; do ( cd . && timeout 300 bash -c 'go test -v ./models/issues' ) >/dev/null 2>&1 && passes=$((passes+1)); done; echo "CODEMD_RERUN 14 $passes 2"; fi
fi
if [ "$target" = "all" ] || [ "$target" = "15" ]; then
code=0; ( cd . && eval 'go test -v -coverprofile=.codemd-go-cover.out ./models/issues' ) || code=$?
echo "$code" > "$root/.codemd/test-results/15.exit"
echo "CODEMD_RESULT 15 $code"
( cd . && [ -f .codemd-go-cover.out ] && cp .codemd-go-cover.out "$root/codemd-reports/"15-go-codemd-go-cover.out ) || true
( cd . && eval '( command -v gocover-cobertura >/dev/null 2>&1 || go install github.com/boumenot/gocover-cobertura@latest ) && "$(go env GOPATH)/bin/gocover-cobertura" < .codemd-go-cover.out > .codemd-cobertura.xml' >/dev/null 2>&1 && [ -s .codemd-cobertura.xml ] && cp .codemd-cobertura.xml "$root/codemd-reports/15-cobertura.xml" ) || true
( cd . && python3 "$root/.codemd/coverage_summary.py" go .codemd-go-cover.out models/issues/pull.go 21 829 15 21,786,795,796,797,798,799,800,801,802,803,804,805,806,807,808,809,810,816,817,818,819,820,821,822,823,824,825,826,827,828,829 ) || true
if [ "$code" -ne 0 ] && [ "$code" -ne 124 ] && [ "$code" -ne 126 ] && [ "$code" -ne 127 ]; then passes=0; for n in 1 2; do ( cd . && timeout 300 bash -c 'go test -v -coverprofile=.codemd-go-cover.out ./models/issues' ) >/dev/null 2>&1 && passes=$((passes+1)); done; echo "CODEMD_RERUN 15 $passes 2"; fi
fi
if [ "$target" = "all" ] || [ "$target" = "16" ]; then
code=0; ( cd . && eval 'go test -v ./models/issues' ) || code=$?
echo "$code" > "$root/.codemd/test-results/16.exit"
echo "CODEMD_RESULT 16 $code"
if [ "$code" -ne 0 ] && [ "$code" -ne 124 ] && [ "$code" -ne 126 ] && [ "$code" -ne 127 ]; then passes=0; for n in 1 2; do ( cd . && timeout 300 bash -c 'go test -v ./models/issues' ) >/dev/null 2>&1 && passes=$((passes+1)); done; echo "CODEMD_RERUN 16 $passes 2"; fi
fi
if [ "$target" = "all" ] || [ "$target" = "17" ]; then
code=0; ( cd . && eval 'go test -v -coverprofile=.codemd-go-cover.out ./models/issues' ) || code=$?
echo "$code" > "$root/.codemd/test-results/17.exit"
echo "CODEMD_RESULT 17 $code"
( cd . && [ -f .codemd-go-cover.out ] && cp .codemd-go-cover.out "$root/codemd-reports/"17-go-codemd-go-cover.out ) || true
( cd . && eval '( command -v gocover-cobertura >/dev/null 2>&1 || go install github.com/boumenot/gocover-cobertura@latest ) && "$(go env GOPATH)/bin/gocover-cobertura" < .codemd-go-cover.out > .codemd-cobertura.xml' >/dev/null 2>&1 && [ -s .codemd-cobertura.xml ] && cp .codemd-cobertura.xml "$root/codemd-reports/17-cobertura.xml" ) || true
( cd . && python3 "$root/.codemd/coverage_summary.py" go .codemd-go-cover.out models/issues/review.go 315 608 17 315,330,331,332,333,334,335,336,337,338,339,340,602,603,605,606,607,608 ) || true
( cd . && python3 "$root/.codemd/coverage_summary.py" go .codemd-go-cover.out models/issues/review.go 602 608 17.f0 602,603,605,606,607,608 ) || true
if [ "$code" -ne 0 ] && [ "$code" -ne 124 ] && [ "$code" -ne 126 ] && [ "$code" -ne 127 ]; then passes=0; for n in 1 2; do ( cd . && timeout 300 bash -c 'go test -v -coverprofile=.codemd-go-cover.out ./models/issues' ) >/dev/null 2>&1 && passes=$((passes+1)); done; echo "CODEMD_RERUN 17 $passes 2"; fi
fi
if [ "$target" = "all" ] || [ "$target" = "18" ]; then
code=0; ( cd . && eval 'go test -v ./models/issues' ) || code=$?
echo "$code" > "$root/.codemd/test-results/18.exit"
echo "CODEMD_RESULT 18 $code"
if [ "$code" -ne 0 ] && [ "$code" -ne 124 ] && [ "$code" -ne 126 ] && [ "$code" -ne 127 ]; then passes=0; for n in 1 2; do ( cd . && timeout 300 bash -c 'go test -v ./models/issues' ) >/dev/null 2>&1 && passes=$((passes+1)); done; echo "CODEMD_RERUN 18 $passes 2"; fi
fi
if [ "$target" = "all" ] || [ "$target" = "19" ]; then
code=0; ( cd . && eval 'go test -v ./models/renderhelper' ) || code=$?
echo "$code" > "$root/.codemd/test-results/19.exit"
echo "CODEMD_RESULT 19 $code"
if [ "$code" -ne 0 ] && [ "$code" -ne 124 ] && [ "$code" -ne 126 ] && [ "$code" -ne 127 ]; then passes=0; for n in 1 2; do ( cd . && timeout 300 bash -c 'go test -v ./models/renderhelper' ) >/dev/null 2>&1 && passes=$((passes+1)); done; echo "CODEMD_RERUN 19 $passes 2"; fi
fi
exit "$status"
