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
	$(PYTHON) -m pytest tests "AI Files/tools/test_path_effects.py"

.PHONY: audit_tests audit_coverage audit_numpy
audit_tests:
	$(PYTHON) -m pytest -q "AI Files/tools"

audit_numpy:
	$(PYTHON) -B "AI Files/tools/numpy_contract.py" build/numpy-contract --check "AI Files/numpy-contract"
	$(PYTHON) -B "AI Files/tools/numpy_values.py" build/numpy-contract
	$(PYTHON) -B "AI Files/tools/numpy_controls.py" build/numpy-contract
	$(PYTHON) -B -m pytest -q "AI Files/tools/test_numpy_contract.py"

audit_coverage:
	$(PYTHON) "AI Files/tools/path_coverage.py" --manifest "AI Files/vectorization-audit/path-coverage/manifest.json"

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
	$(PYTHON) "AI Files/tools/emergency_dist.py" man_download "$(VERSION)"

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
