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
code=0; ( cd . && eval 'go test -v -coverprofile=.codemd-go-cover.out ./models/auth' ) || code=$?
echo "$code" > "$root/.codemd/test-results/0.exit"
echo "CODEMD_RESULT 0 $code"
( cd . && [ -f .codemd-go-cover.out ] && cp .codemd-go-cover.out "$root/codemd-reports/"0-go-codemd-go-cover.out ) || true
( cd . && eval '( command -v gocover-cobertura >/dev/null 2>&1 || go install github.com/boumenot/gocover-cobertura@latest ) && "$(go env GOPATH)/bin/gocover-cobertura" < .codemd-go-cover.out > .codemd-cobertura.xml' >/dev/null 2>&1 && [ -s .codemd-cobertura.xml ] && cp .codemd-cobertura.xml "$root/codemd-reports/0-cobertura.xml" ) || true
( cd . && python3 "$root/.codemd/coverage_summary.py" go .codemd-go-cover.out models/auth/oauth2.go 575 579 0 575,576,577,578,579 ) || true
if [ "$code" -ne 0 ] && [ "$code" -ne 124 ] && [ "$code" -ne 126 ] && [ "$code" -ne 127 ]; then passes=0; for n in 1 2; do ( cd . && timeout 300 bash -c 'go test -v -coverprofile=.codemd-go-cover.out ./models/auth' ) >/dev/null 2>&1 && passes=$((passes+1)); done; echo "CODEMD_RERUN 0 $passes 2"; fi
fi
if [ "$target" = "all" ] || [ "$target" = "1" ]; then
code=0; ( cd . && eval 'go test -v ./models/auth' ) || code=$?
echo "$code" > "$root/.codemd/test-results/1.exit"
echo "CODEMD_RESULT 1 $code"
if [ "$code" -ne 0 ] && [ "$code" -ne 124 ] && [ "$code" -ne 126 ] && [ "$code" -ne 127 ]; then passes=0; for n in 1 2; do ( cd . && timeout 300 bash -c 'go test -v ./models/auth' ) >/dev/null 2>&1 && passes=$((passes+1)); done; echo "CODEMD_RERUN 1 $passes 2"; fi
fi
if [ "$target" = "all" ] || [ "$target" = "2" ]; then
code=0; ( cd . && eval 'go test -v ./modules/git' ) || code=$?
echo "$code" > "$root/.codemd/test-results/2.exit"
echo "CODEMD_RESULT 2 $code"
if [ "$code" -ne 0 ] && [ "$code" -ne 124 ] && [ "$code" -ne 126 ] && [ "$code" -ne 127 ]; then passes=0; for n in 1 2; do ( cd . && timeout 300 bash -c 'go test -v ./modules/git' ) >/dev/null 2>&1 && passes=$((passes+1)); done; echo "CODEMD_RERUN 2 $passes 2"; fi
fi
if [ "$target" = "all" ] || [ "$target" = "3" ]; then
code=0; ( cd . && eval 'go test -v -coverprofile=.codemd-go-cover.out ./modules/git' ) || code=$?
echo "$code" > "$root/.codemd/test-results/3.exit"
echo "CODEMD_RESULT 3 $code"
( cd . && [ -f .codemd-go-cover.out ] && cp .codemd-go-cover.out "$root/codemd-reports/"3-go-codemd-go-cover.out ) || true
( cd . && eval '( command -v gocover-cobertura >/dev/null 2>&1 || go install github.com/boumenot/gocover-cobertura@latest ) && "$(go env GOPATH)/bin/gocover-cobertura" < .codemd-go-cover.out > .codemd-cobertura.xml' >/dev/null 2>&1 && [ -s .codemd-cobertura.xml ] && cp .codemd-cobertura.xml "$root/codemd-reports/3-cobertura.xml" ) || true
( cd . && python3 "$root/.codemd/coverage_summary.py" go .codemd-go-cover.out modules/git/repo.go 229 256 3 229,230,254,255,256 ) || true
if [ "$code" -ne 0 ] && [ "$code" -ne 124 ] && [ "$code" -ne 126 ] && [ "$code" -ne 127 ]; then passes=0; for n in 1 2; do ( cd . && timeout 300 bash -c 'go test -v -coverprofile=.codemd-go-cover.out ./modules/git' ) >/dev/null 2>&1 && passes=$((passes+1)); done; echo "CODEMD_RERUN 3 $passes 2"; fi
fi
if [ "$target" = "all" ] || [ "$target" = "4" ]; then
code=0; ( cd . && eval 'go test -v -coverprofile=.codemd-go-cover.out ./tests/integration' ) || code=$?
echo "$code" > "$root/.codemd/test-results/4.exit"
echo "CODEMD_RESULT 4 $code"
( cd . && [ -f .codemd-go-cover.out ] && cp .codemd-go-cover.out "$root/codemd-reports/"4-go-codemd-go-cover.out ) || true
( cd . && eval '( command -v gocover-cobertura >/dev/null 2>&1 || go install github.com/boumenot/gocover-cobertura@latest ) && "$(go env GOPATH)/bin/gocover-cobertura" < .codemd-go-cover.out > .codemd-cobertura.xml' >/dev/null 2>&1 && [ -s .codemd-cobertura.xml ] && cp .codemd-cobertura.xml "$root/codemd-reports/4-cobertura.xml" ) || true
( cd . && python3 "$root/.codemd/coverage_summary.py" go .codemd-go-cover.out routers/api/packages/chef/chef.go 18 242 4 18,63,127,187,242 ) || true
( cd . && python3 "$root/.codemd/coverage_summary.py" go .codemd-go-cover.out routers/api/packages/chef/chef.go 127 127 4.f0 127 ) || true
( cd . && python3 "$root/.codemd/coverage_summary.py" go .codemd-go-cover.out routers/api/packages/chef/chef.go 187 187 4.f1 187 ) || true
( cd . && python3 "$root/.codemd/coverage_summary.py" go .codemd-go-cover.out routers/api/packages/chef/chef.go 242 242 4.f2 242 ) || true
( cd . && python3 "$root/.codemd/coverage_summary.py" go .codemd-go-cover.out routers/api/packages/chef/chef.go 18 18 4.f3 18 ) || true
if [ "$code" -ne 0 ] && [ "$code" -ne 124 ] && [ "$code" -ne 126 ] && [ "$code" -ne 127 ]; then passes=0; for n in 1 2; do ( cd . && timeout 300 bash -c 'go test -v -coverprofile=.codemd-go-cover.out ./tests/integration' ) >/dev/null 2>&1 && passes=$((passes+1)); done; echo "CODEMD_RERUN 4 $passes 2"; fi
fi
if [ "$target" = "all" ] || [ "$target" = "5" ]; then
code=0; ( cd . && eval 'go test -v -coverprofile=.codemd-go-cover.out ./tests/integration' ) || code=$?
echo "$code" > "$root/.codemd/test-results/5.exit"
echo "CODEMD_RESULT 5 $code"
( cd . && [ -f .codemd-go-cover.out ] && cp .codemd-go-cover.out "$root/codemd-reports/"5-go-codemd-go-cover.out ) || true
( cd . && eval '( command -v gocover-cobertura >/dev/null 2>&1 || go install github.com/boumenot/gocover-cobertura@latest ) && "$(go env GOPATH)/bin/gocover-cobertura" < .codemd-go-cover.out > .codemd-cobertura.xml' >/dev/null 2>&1 && [ -s .codemd-cobertura.xml ] && cp .codemd-cobertura.xml "$root/codemd-reports/5-cobertura.xml" ) || true
( cd . && python3 "$root/.codemd/coverage_summary.py" go .codemd-go-cover.out routers/api/packages/composer/composer.go 15 150 5 15,43,79,150 ) || true
( cd . && python3 "$root/.codemd/coverage_summary.py" go .codemd-go-cover.out routers/api/packages/composer/composer.go 150 150 5.f0 150 ) || true
( cd . && python3 "$root/.codemd/coverage_summary.py" go .codemd-go-cover.out routers/api/packages/composer/composer.go 43 43 5.f1 43 ) || true
( cd . && python3 "$root/.codemd/coverage_summary.py" go .codemd-go-cover.out routers/api/packages/composer/composer.go 15 15 5.f2 15 ) || true
if [ "$code" -ne 0 ] && [ "$code" -ne 124 ] && [ "$code" -ne 126 ] && [ "$code" -ne 127 ]; then passes=0; for n in 1 2; do ( cd . && timeout 300 bash -c 'go test -v -coverprofile=.codemd-go-cover.out ./tests/integration' ) >/dev/null 2>&1 && passes=$((passes+1)); done; echo "CODEMD_RERUN 5 $passes 2"; fi
fi
if [ "$target" = "all" ] || [ "$target" = "6" ]; then
code=0; ( cd . && eval 'go test -v -coverprofile=.codemd-go-cover.out ./modules/packages/conan' ) || code=$?
echo "$code" > "$root/.codemd/test-results/6.exit"
echo "CODEMD_RESULT 6 $code"
( cd . && [ -f .codemd-go-cover.out ] && cp .codemd-go-cover.out "$root/codemd-reports/"6-go-codemd-go-cover.out ) || true
( cd . && eval '( command -v gocover-cobertura >/dev/null 2>&1 || go install github.com/boumenot/gocover-cobertura@latest ) && "$(go env GOPATH)/bin/gocover-cobertura" < .codemd-go-cover.out > .codemd-cobertura.xml' >/dev/null 2>&1 && [ -s .codemd-cobertura.xml ] && cp .codemd-cobertura.xml "$root/codemd-reports/6-cobertura.xml" ) || true
( cd . && python3 "$root/.codemd/coverage_summary.py" go .codemd-go-cover.out routers/api/packages/conan/conan.go 20 70 6 20,70 ) || true
( cd . && python3 "$root/.codemd/coverage_summary.py" go .codemd-go-cover.out routers/api/packages/conan/conan.go 20 20 6.f0 20 ) || true
if [ "$code" -ne 0 ] && [ "$code" -ne 124 ] && [ "$code" -ne 126 ] && [ "$code" -ne 127 ]; then passes=0; for n in 1 2; do ( cd . && timeout 300 bash -c 'go test -v -coverprofile=.codemd-go-cover.out ./modules/packages/conan' ) >/dev/null 2>&1 && passes=$((passes+1)); done; echo "CODEMD_RERUN 6 $passes 2"; fi
fi
if [ "$target" = "all" ] || [ "$target" = "7" ]; then
code=0; ( cd . && eval 'go test -v -coverprofile=.codemd-go-cover.out ./tests/integration' ) || code=$?
echo "$code" > "$root/.codemd/test-results/7.exit"
echo "CODEMD_RESULT 7 $code"
( cd . && [ -f .codemd-go-cover.out ] && cp .codemd-go-cover.out "$root/codemd-reports/"7-go-codemd-go-cover.out ) || true
( cd . && eval '( command -v gocover-cobertura >/dev/null 2>&1 || go install github.com/boumenot/gocover-cobertura@latest ) && "$(go env GOPATH)/bin/gocover-cobertura" < .codemd-go-cover.out > .codemd-cobertura.xml' >/dev/null 2>&1 && [ -s .codemd-cobertura.xml ] && cp .codemd-cobertura.xml "$root/codemd-reports/7-cobertura.xml" ) || true
( cd . && python3 "$root/.codemd/coverage_summary.py" go .codemd-go-cover.out routers/api/packages/helm/helm.go 16 52 7 16,52 ) || true
( cd . && python3 "$root/.codemd/coverage_summary.py" go .codemd-go-cover.out routers/api/packages/helm/helm.go 52 52 7.f0 52 ) || true
( cd . && python3 "$root/.codemd/coverage_summary.py" go .codemd-go-cover.out routers/api/packages/helm/helm.go 16 16 7.f1 16 ) || true
if [ "$code" -ne 0 ] && [ "$code" -ne 124 ] && [ "$code" -ne 126 ] && [ "$code" -ne 127 ]; then passes=0; for n in 1 2; do ( cd . && timeout 300 bash -c 'go test -v -coverprofile=.codemd-go-cover.out ./tests/integration' ) >/dev/null 2>&1 && passes=$((passes+1)); done; echo "CODEMD_RERUN 7 $passes 2"; fi
fi
if [ "$target" = "all" ] || [ "$target" = "8" ]; then
code=0; ( cd . && eval 'go test -v -coverprofile=.codemd-go-cover.out ./tests/integration' ) || code=$?
echo "$code" > "$root/.codemd/test-results/8.exit"
echo "CODEMD_RESULT 8 $code"
( cd . && [ -f .codemd-go-cover.out ] && cp .codemd-go-cover.out "$root/codemd-reports/"8-go-codemd-go-cover.out ) || true
( cd . && eval '( command -v gocover-cobertura >/dev/null 2>&1 || go install github.com/boumenot/gocover-cobertura@latest ) && "$(go env GOPATH)/bin/gocover-cobertura" < .codemd-go-cover.out > .codemd-cobertura.xml' >/dev/null 2>&1 && [ -s .codemd-cobertura.xml ] && cp .codemd-cobertura.xml "$root/codemd-reports/8-cobertura.xml" ) || true
( cd . && python3 "$root/.codemd/coverage_summary.py" go .codemd-go-cover.out routers/api/packages/pub/pub.go 17 75 8 17,75 ) || true
( cd . && python3 "$root/.codemd/coverage_summary.py" go .codemd-go-cover.out routers/api/packages/pub/pub.go 17 17 8.f0 17 ) || true
if [ "$code" -ne 0 ] && [ "$code" -ne 124 ] && [ "$code" -ne 126 ] && [ "$code" -ne 127 ]; then passes=0; for n in 1 2; do ( cd . && timeout 300 bash -c 'go test -v -coverprofile=.codemd-go-cover.out ./tests/integration' ) >/dev/null 2>&1 && passes=$((passes+1)); done; echo "CODEMD_RERUN 8 $passes 2"; fi
fi
if [ "$target" = "all" ] || [ "$target" = "9" ]; then
code=0; ( cd . && eval 'go test -v -coverprofile=.codemd-go-cover.out ./tests/integration' ) || code=$?
echo "$code" > "$root/.codemd/test-results/9.exit"
echo "CODEMD_RESULT 9 $code"
( cd . && [ -f .codemd-go-cover.out ] && cp .codemd-go-cover.out "$root/codemd-reports/"9-go-codemd-go-cover.out ) || true
( cd . && eval '( command -v gocover-cobertura >/dev/null 2>&1 || go install github.com/boumenot/gocover-cobertura@latest ) && "$(go env GOPATH)/bin/gocover-cobertura" < .codemd-go-cover.out > .codemd-cobertura.xml' >/dev/null 2>&1 && [ -s .codemd-cobertura.xml ] && cp .codemd-cobertura.xml "$root/codemd-reports/9-cobertura.xml" ) || true
( cd . && python3 "$root/.codemd/coverage_summary.py" go .codemd-go-cover.out routers/api/packages/pypi/pypi.go 17 77 9 17,77 ) || true
( cd . && python3 "$root/.codemd/coverage_summary.py" go .codemd-go-cover.out routers/api/packages/pypi/pypi.go 77 77 9.f0 77 ) || true
if [ "$code" -ne 0 ] && [ "$code" -ne 124 ] && [ "$code" -ne 126 ] && [ "$code" -ne 127 ]; then passes=0; for n in 1 2; do ( cd . && timeout 300 bash -c 'go test -v -coverprofile=.codemd-go-cover.out ./tests/integration' ) >/dev/null 2>&1 && passes=$((passes+1)); done; echo "CODEMD_RERUN 9 $passes 2"; fi
fi
if [ "$target" = "all" ] || [ "$target" = "10" ]; then
code=0; ( cd . && eval 'go test -v -coverprofile=.codemd-go-cover.out ./tests/integration' ) || code=$?
echo "$code" > "$root/.codemd/test-results/10.exit"
echo "CODEMD_RESULT 10 $code"
( cd . && [ -f .codemd-go-cover.out ] && cp .codemd-go-cover.out "$root/codemd-reports/"10-go-codemd-go-cover.out ) || true
( cd . && eval '( command -v gocover-cobertura >/dev/null 2>&1 || go install github.com/boumenot/gocover-cobertura@latest ) && "$(go env GOPATH)/bin/gocover-cobertura" < .codemd-go-cover.out > .codemd-cobertura.xml' >/dev/null 2>&1 && [ -s .codemd-cobertura.xml ] && cp .codemd-cobertura.xml "$root/codemd-reports/10-cobertura.xml" ) || true
( cd . && python3 "$root/.codemd/coverage_summary.py" go .codemd-go-cover.out routers/api/packages/rpm/rpm.go 18 46 10 18,46 ) || true
( cd . && python3 "$root/.codemd/coverage_summary.py" go .codemd-go-cover.out routers/api/packages/rpm/rpm.go 18 18 10.f0 18 ) || true
if [ "$code" -ne 0 ] && [ "$code" -ne 124 ] && [ "$code" -ne 126 ] && [ "$code" -ne 127 ]; then passes=0; for n in 1 2; do ( cd . && timeout 300 bash -c 'go test -v -coverprofile=.codemd-go-cover.out ./tests/integration' ) >/dev/null 2>&1 && passes=$((passes+1)); done; echo "CODEMD_RERUN 10 $passes 2"; fi
fi
if [ "$target" = "all" ] || [ "$target" = "11" ]; then
code=0; ( cd . && eval 'go test -v -coverprofile=.codemd-go-cover.out ./tests/integration' ) || code=$?
echo "$code" > "$root/.codemd/test-results/11.exit"
echo "CODEMD_RESULT 11 $code"
( cd . && [ -f .codemd-go-cover.out ] && cp .codemd-go-cover.out "$root/codemd-reports/"11-go-codemd-go-cover.out ) || true
( cd . && eval '( command -v gocover-cobertura >/dev/null 2>&1 || go install github.com/boumenot/gocover-cobertura@latest ) && "$(go env GOPATH)/bin/gocover-cobertura" < .codemd-go-cover.out > .codemd-cobertura.xml' >/dev/null 2>&1 && [ -s .codemd-cobertura.xml ] && cp .codemd-cobertura.xml "$root/codemd-reports/11-cobertura.xml" ) || true
( cd . && python3 "$root/.codemd/coverage_summary.py" go .codemd-go-cover.out routers/api/packages/swift/swift.go 18 292 11 18,155,292 ) || true
( cd . && python3 "$root/.codemd/coverage_summary.py" go .codemd-go-cover.out routers/api/packages/swift/swift.go 292 292 11.f0 292 ) || true
( cd . && python3 "$root/.codemd/coverage_summary.py" go .codemd-go-cover.out routers/api/packages/swift/swift.go 155 155 11.f1 155 ) || true
if [ "$code" -ne 0 ] && [ "$code" -ne 124 ] && [ "$code" -ne 126 ] && [ "$code" -ne 127 ]; then passes=0; for n in 1 2; do ( cd . && timeout 300 bash -c 'go test -v -coverprofile=.codemd-go-cover.out ./tests/integration' ) >/dev/null 2>&1 && passes=$((passes+1)); done; echo "CODEMD_RERUN 11 $passes 2"; fi
fi
if [ "$target" = "all" ] || [ "$target" = "12" ]; then
code=0; ( cd . && eval 'go test -v -coverprofile=.codemd-go-cover.out ./tests/integration' ) || code=$?
echo "$code" > "$root/.codemd/test-results/12.exit"
echo "CODEMD_RESULT 12 $code"
( cd . && [ -f .codemd-go-cover.out ] && cp .codemd-go-cover.out "$root/codemd-reports/"12-go-codemd-go-cover.out ) || true
( cd . && eval '( command -v gocover-cobertura >/dev/null 2>&1 || go install github.com/boumenot/gocover-cobertura@latest ) && "$(go env GOPATH)/bin/gocover-cobertura" < .codemd-go-cover.out > .codemd-cobertura.xml' >/dev/null 2>&1 && [ -s .codemd-cobertura.xml ] && cp .codemd-cobertura.xml "$root/codemd-reports/12-cobertura.xml" ) || true
( cd . && python3 "$root/.codemd/coverage_summary.py" go .codemd-go-cover.out routers/api/packages/vagrant/vagrant.go 16 125 12 16,125 ) || true
( cd . && python3 "$root/.codemd/coverage_summary.py" go .codemd-go-cover.out routers/api/packages/vagrant/vagrant.go 125 125 12.f0 125 ) || true
( cd . && python3 "$root/.codemd/coverage_summary.py" go .codemd-go-cover.out routers/api/packages/vagrant/vagrant.go 16 16 12.f1 16 ) || true
if [ "$code" -ne 0 ] && [ "$code" -ne 124 ] && [ "$code" -ne 126 ] && [ "$code" -ne 127 ]; then passes=0; for n in 1 2; do ( cd . && timeout 300 bash -c 'go test -v -coverprofile=.codemd-go-cover.out ./tests/integration' ) >/dev/null 2>&1 && passes=$((passes+1)); done; echo "CODEMD_RERUN 12 $passes 2"; fi
fi
if [ "$target" = "all" ] || [ "$target" = "13" ]; then
code=0; ( cd . && eval 'go test -v -coverprofile=.codemd-go-cover.out ./modelmigration/v29' ) || code=$?
echo "$code" > "$root/.codemd/test-results/13.exit"
echo "CODEMD_RESULT 13 $code"
( cd . && [ -f .codemd-go-cover.out ] && cp .codemd-go-cover.out "$root/codemd-reports/"13-go-codemd-go-cover.out ) || true
( cd . && eval '( command -v gocover-cobertura >/dev/null 2>&1 || go install github.com/boumenot/gocover-cobertura@latest ) && "$(go env GOPATH)/bin/gocover-cobertura" < .codemd-go-cover.out > .codemd-cobertura.xml' >/dev/null 2>&1 && [ -s .codemd-cobertura.xml ] && cp .codemd-cobertura.xml "$root/codemd-reports/13-cobertura.xml" ) || true
( cd . && python3 "$root/.codemd/coverage_summary.py" go .codemd-go-cover.out routers/api/v1/org/team.go 631 648 13 631,632,633,634,635,643,644,645,646,647,648 ) || true
( cd . && python3 "$root/.codemd/coverage_summary.py" go .codemd-go-cover.out routers/api/v1/org/team.go 631 648 13.f0 631,632,633,634,635,643,644,645,646,647,648 ) || true
if [ "$code" -ne 0 ] && [ "$code" -ne 124 ] && [ "$code" -ne 126 ] && [ "$code" -ne 127 ]; then passes=0; for n in 1 2; do ( cd . && timeout 300 bash -c 'go test -v -coverprofile=.codemd-go-cover.out ./modelmigration/v29' ) >/dev/null 2>&1 && passes=$((passes+1)); done; echo "CODEMD_RERUN 13 $passes 2"; fi
fi
if [ "$target" = "all" ] || [ "$target" = "14" ]; then
code=0; ( cd . && eval 'go test -v -coverprofile=.codemd-go-cover.out ./tests/integration' ) || code=$?
echo "$code" > "$root/.codemd/test-results/14.exit"
echo "CODEMD_RESULT 14 $code"
( cd . && [ -f .codemd-go-cover.out ] && cp .codemd-go-cover.out "$root/codemd-reports/"14-go-codemd-go-cover.out ) || true
( cd . && eval '( command -v gocover-cobertura >/dev/null 2>&1 || go install github.com/boumenot/gocover-cobertura@latest ) && "$(go env GOPATH)/bin/gocover-cobertura" < .codemd-go-cover.out > .codemd-cobertura.xml' >/dev/null 2>&1 && [ -s .codemd-cobertura.xml ] && cp .codemd-cobertura.xml "$root/codemd-reports/14-cobertura.xml" ) || true
( cd . && python3 "$root/.codemd/coverage_summary.py" go .codemd-go-cover.out routers/api/v1/repo/issue.go 273 273 14 273 ) || true
( cd . && python3 "$root/.codemd/coverage_summary.py" go .codemd-go-cover.out routers/api/v1/repo/issue.go 273 273 14.f0 273 ) || true
( cd . && python3 "$root/.codemd/coverage_summary.py" go .codemd-go-cover.out routers/api/v1/repo/issue.go 273 273 14.f1 273 ) || true
if [ "$code" -ne 0 ] && [ "$code" -ne 124 ] && [ "$code" -ne 126 ] && [ "$code" -ne 127 ]; then passes=0; for n in 1 2; do ( cd . && timeout 300 bash -c 'go test -v -coverprofile=.codemd-go-cover.out ./tests/integration' ) >/dev/null 2>&1 && passes=$((passes+1)); done; echo "CODEMD_RERUN 14 $passes 2"; fi
fi
if [ "$target" = "all" ] || [ "$target" = "15" ]; then
code=0; ( cd . && eval 'go test -v -coverprofile=.codemd-go-cover.out ./routers/web/auth' ) || code=$?
echo "$code" > "$root/.codemd/test-results/15.exit"
echo "CODEMD_RESULT 15 $code"
( cd . && [ -f .codemd-go-cover.out ] && cp .codemd-go-cover.out "$root/codemd-reports/"15-go-codemd-go-cover.out ) || true
( cd . && eval '( command -v gocover-cobertura >/dev/null 2>&1 || go install github.com/boumenot/gocover-cobertura@latest ) && "$(go env GOPATH)/bin/gocover-cobertura" < .codemd-go-cover.out > .codemd-cobertura.xml' >/dev/null 2>&1 && [ -s .codemd-cobertura.xml ] && cp .codemd-cobertura.xml "$root/codemd-reports/15-cobertura.xml" ) || true
( cd . && python3 "$root/.codemd/coverage_summary.py" go .codemd-go-cover.out routers/web/auth/oauth2_provider.go 631 633 15 631,632,633 ) || true
( cd . && python3 "$root/.codemd/coverage_summary.py" go .codemd-go-cover.out routers/web/auth/oauth2_provider.go 631 633 15.f0 631,632,633 ) || true
( cd . && python3 "$root/.codemd/coverage_summary.py" go .codemd-go-cover.out routers/web/auth/oauth2_provider.go 631 633 15.f1 631,632,633 ) || true
if [ "$code" -ne 0 ] && [ "$code" -ne 124 ] && [ "$code" -ne 126 ] && [ "$code" -ne 127 ]; then passes=0; for n in 1 2; do ( cd . && timeout 300 bash -c 'go test -v -coverprofile=.codemd-go-cover.out ./routers/web/auth' ) >/dev/null 2>&1 && passes=$((passes+1)); done; echo "CODEMD_RERUN 15 $passes 2"; fi
fi
if [ "$target" = "all" ] || [ "$target" = "16" ]; then
code=0; ( cd . && eval 'go test -v -coverprofile=.codemd-go-cover.out ./services/pull' ) || code=$?
echo "$code" > "$root/.codemd/test-results/16.exit"
echo "CODEMD_RESULT 16 $code"
( cd . && [ -f .codemd-go-cover.out ] && cp .codemd-go-cover.out "$root/codemd-reports/"16-go-codemd-go-cover.out ) || true
( cd . && eval '( command -v gocover-cobertura >/dev/null 2>&1 || go install github.com/boumenot/gocover-cobertura@latest ) && "$(go env GOPATH)/bin/gocover-cobertura" < .codemd-go-cover.out > .codemd-cobertura.xml' >/dev/null 2>&1 && [ -s .codemd-cobertura.xml ] && cp .codemd-cobertura.xml "$root/codemd-reports/16-cobertura.xml" ) || true
( cd . && python3 "$root/.codemd/coverage_summary.py" go .codemd-go-cover.out services/pull/merge.go 532 534 16 532,533,534 ) || true
( cd . && python3 "$root/.codemd/coverage_summary.py" go .codemd-go-cover.out services/pull/merge.go 532 534 16.f0 532,533,534 ) || true
( cd . && python3 "$root/.codemd/coverage_summary.py" go .codemd-go-cover.out services/pull/merge.go 532 534 16.f1 532,533,534 ) || true
if [ "$code" -ne 0 ] && [ "$code" -ne 124 ] && [ "$code" -ne 126 ] && [ "$code" -ne 127 ]; then passes=0; for n in 1 2; do ( cd . && timeout 300 bash -c 'go test -v -coverprofile=.codemd-go-cover.out ./services/pull' ) >/dev/null 2>&1 && passes=$((passes+1)); done; echo "CODEMD_RERUN 16 $passes 2"; fi
fi
if [ "$target" = "all" ] || [ "$target" = "17" ]; then
code=0; ( cd . && eval 'go test -v -coverprofile=.codemd-go-cover.out ./services/pull' ) || code=$?
echo "$code" > "$root/.codemd/test-results/17.exit"
echo "CODEMD_RESULT 17 $code"
( cd . && [ -f .codemd-go-cover.out ] && cp .codemd-go-cover.out "$root/codemd-reports/"17-go-codemd-go-cover.out ) || true
( cd . && eval '( command -v gocover-cobertura >/dev/null 2>&1 || go install github.com/boumenot/gocover-cobertura@latest ) && "$(go env GOPATH)/bin/gocover-cobertura" < .codemd-go-cover.out > .codemd-cobertura.xml' >/dev/null 2>&1 && [ -s .codemd-cobertura.xml ] && cp .codemd-cobertura.xml "$root/codemd-reports/17-cobertura.xml" ) || true
( cd . && python3 "$root/.codemd/coverage_summary.py" go .codemd-go-cover.out services/pull/merge_queue.go 200 202 17 200,201,202 ) || true
( cd . && python3 "$root/.codemd/coverage_summary.py" go .codemd-go-cover.out services/pull/merge_queue.go 200 202 17.f0 200,201,202 ) || true
if [ "$code" -ne 0 ] && [ "$code" -ne 124 ] && [ "$code" -ne 126 ] && [ "$code" -ne 127 ]; then passes=0; for n in 1 2; do ( cd . && timeout 300 bash -c 'go test -v -coverprofile=.codemd-go-cover.out ./services/pull' ) >/dev/null 2>&1 && passes=$((passes+1)); done; echo "CODEMD_RERUN 17 $passes 2"; fi
fi
if [ "$target" = "all" ] || [ "$target" = "18" ]; then
code=0; ( cd . && eval 'go test -v -coverprofile=.codemd-go-cover.out ./tests/integration' ) || code=$?
echo "$code" > "$root/.codemd/test-results/18.exit"
echo "CODEMD_RESULT 18 $code"
( cd . && [ -f .codemd-go-cover.out ] && cp .codemd-go-cover.out "$root/codemd-reports/"18-go-codemd-go-cover.out ) || true
( cd . && eval '( command -v gocover-cobertura >/dev/null 2>&1 || go install github.com/boumenot/gocover-cobertura@latest ) && "$(go env GOPATH)/bin/gocover-cobertura" < .codemd-go-cover.out > .codemd-cobertura.xml' >/dev/null 2>&1 && [ -s .codemd-cobertura.xml ] && cp .codemd-cobertura.xml "$root/codemd-reports/18-cobertura.xml" ) || true
( cd . && python3 "$root/.codemd/coverage_summary.py" go .codemd-go-cover.out services/repository/branch.go 466 618 18 466,467,468,615,616,617,618 ) || true
( cd . && python3 "$root/.codemd/coverage_summary.py" go .codemd-go-cover.out services/repository/branch.go 466 468 18.f0 466,467,468 ) || true
if [ "$code" -ne 0 ] && [ "$code" -ne 124 ] && [ "$code" -ne 126 ] && [ "$code" -ne 127 ]; then passes=0; for n in 1 2; do ( cd . && timeout 300 bash -c 'go test -v -coverprofile=.codemd-go-cover.out ./tests/integration' ) >/dev/null 2>&1 && passes=$((passes+1)); done; echo "CODEMD_RERUN 18 $passes 2"; fi
fi
if [ "$target" = "all" ] || [ "$target" = "19" ]; then
code=0; ( cd . && eval 'go test -v -coverprofile=.codemd-go-cover.out ./services/repository/files' ) || code=$?
echo "$code" > "$root/.codemd/test-results/19.exit"
echo "CODEMD_RESULT 19 $code"
( cd . && [ -f .codemd-go-cover.out ] && cp .codemd-go-cover.out "$root/codemd-reports/"19-go-codemd-go-cover.out ) || true
( cd . && eval '( command -v gocover-cobertura >/dev/null 2>&1 || go install github.com/boumenot/gocover-cobertura@latest ) && "$(go env GOPATH)/bin/gocover-cobertura" < .codemd-go-cover.out > .codemd-cobertura.xml' >/dev/null 2>&1 && [ -s .codemd-cobertura.xml ] && cp .codemd-cobertura.xml "$root/codemd-reports/19-cobertura.xml" ) || true
( cd . && python3 "$root/.codemd/coverage_summary.py" go .codemd-go-cover.out services/repository/files/temp_repo.go 337 340 19 337,338,339,340 ) || true
if [ "$code" -ne 0 ] && [ "$code" -ne 124 ] && [ "$code" -ne 126 ] && [ "$code" -ne 127 ]; then passes=0; for n in 1 2; do ( cd . && timeout 300 bash -c 'go test -v -coverprofile=.codemd-go-cover.out ./services/repository/files' ) >/dev/null 2>&1 && passes=$((passes+1)); done; echo "CODEMD_RERUN 19 $passes 2"; fi
fi
exit "$status"
