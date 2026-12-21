PYTHON ?= ./bin/python
JOBS ?= $(or $(patsubst -j%,%,$(filter -j%,$(MAKEFLAGS))),2)

.PHONY: all early_checks build force_build documents test benchmark savebenchmark distro release man_check_package man_wheels man_download man_upload clean

all: early_checks
	$(MAKE) build
	$(MAKE) test
	$(MAKE) documents

early_checks:
	actionlint
	black nvarray tests *.py 

build:
	$(PYTHON) setup.py build_ext --inplace -j $(JOBS)

force_build:
	CYTHON_FORCE_REGEN=1 $(PYTHON) setup.py build_ext --inplace --force -j $(JOBS)

documents:
	$(PYTHON) -m pdoc --html --force --output-dir docs --template-dir templates-pdoc3 nvarray
	mv docs/nvarray/* docs
	rmdir docs/nvarray
	$(PYTHON) mk_qh_html.py

test:
	$(PYTHON) -m pytest tests

benchmark:
	$(PYTHON) -m pytest tests --benchmark-enable --benchmark-only

savebenchmark:
	(read -p "Benchmark Name: " -r NAME ; $(PYTHON) -m pytest tests --benchmark-enable --benchmark-only --benchmark-save=`date +%F`"$${NAME}" --benchmark-name=short)

distro:
	$(PYTHON) -m build
	$(PYTHON) -m twine check dist/*

man_check_package:
	$(PYTHON) -m twine check dist/*

man_wheels:
	$(PYTHON) -m cibuildwheel --output-dir dist

man_download:
	@set -eu; \
	run_id="$(RUN_ID)"; \
	if [ -z "$$run_id" ]; then \
		run_id=$$(gh run list --workflow wheels.yml --status success --limit 1 --json databaseId --jq '.[0].databaseId // empty'); \
	fi; \
	if [ -z "$$run_id" ]; then \
		echo "No successful wheel build found." >&2; exit 1; \
	fi; \
	download_dir=$$(mktemp -d); \
	trap 'rm -rf -- "$$download_dir"' EXIT; \
	gh run download "$$run_id" --pattern 'wheels-*' --pattern source-distribution --dir "$$download_dir"; \
	mkdir -p dist; \
	find "$$download_dir" -type f \( -name '*.whl' -o -name '*.tar.gz' \) -exec sh -c 'cp "$$@" dist/' sh {} +; \
	echo "Downloaded packages from workflow run $$run_id to dist/."

# Select the release artifacts explicitly; dist/ may contain older versions.
REPOSITORY ?= pypi
man_upload:
	$(PYTHON) -m twine upload --repository "$(REPOSITORY)" $(FILES)

clean:
	rm -f examples/*.obj

RELEASE_MAKE := $(MAKE)
.PHONY: do_dist_cmds manual manual_local manual_remote
do_dist_cmds:
	$(MAKE) early_checks
	$(MAKE) force_build
	$(MAKE) test
	$(MAKE) documents

release manual:
	@MAKE="$(RELEASE_MAKE)" $(PYTHON) "AI Files/tools/release.py" $@

manual_local manual_remote:
	$(PYTHON) "AI Files/tools/emergency_dist.py" $@ "$(VERSION)"
