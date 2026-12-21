PYTHON ?= ./bin/python

.PHONY: all documents test benchmark savebenchmark package check-package wheels download clean

all: early_checks force_build test documents

early_checks:
	actionlint
	black nvarray tests *.py 

force_build:
	CYTHON_FORCE_REGEN=1 ./bin/python setup.py build_ext --inplace --force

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

package:
	$(PYTHON) -m build

check-package:
	$(PYTHON) -m twine check dist/*

wheels:
	$(PYTHON) -m cibuildwheel --output-dir dist

download:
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

clean:
	rm -f examples/*.obj
