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

.PHONY: audit_tests audit_combined audit_combined_compiler audit_scopes audit_dispatch audit_flush audit_protocols audit_portable audit_mirrors audit_adapters audit_quotients audit_division audit_teams audit_workers audit_selection audit_rows audit_features audit_boundary audit_access audit_reorder audit_private audit_fallback audit_three audit_exports audit_linked audit_single audit_layout audit_codes audit_options audit_directed audit_supplement_counts audit_matrices audit_irregular audit_destinations audit_coverage audit_contours audit_frontier audit_routes audit_compiler audit_contour_tests audit_numpy audit_extrema
audit_tests:
	$(PYTHON) -m pytest -q "AI Files/tools"

audit_numpy:
	$(PYTHON) -B "AI Files/tools/numpy_contract.py" build/numpy-contract --check "AI Files/numpy-contract"
	$(PYTHON) -B "AI Files/tools/numpy_values.py" build/numpy-contract
	$(PYTHON) -B "AI Files/tools/numpy_controls.py" build/numpy-contract
	$(PYTHON) -B "AI Files/tools/numpy_view_controls.py" build/numpy-contract/view-controls.json.gz
	$(PYTHON) -B -m pytest -q "AI Files/tools/test_numpy_contract.py"

audit_extrema:
	$(PYTHON) -B "AI Files/tools/path_strided_extrema.py"
	$(PYTHON) -B "AI Files/tools/path_strided_extrema.py" --common

audit_coverage:
	$(PYTHON) "AI Files/tools/path_coverage.py" --manifest "AI Files/vectorization-audit/path-coverage/manifest.json"

audit_scopes:
	$(PYTHON) -B "AI Files/tools/scope_review.py" --original
	$(PYTHON) -B "AI Files/tools/scope_review.py"

audit_dispatch:
	$(PYTHON) -B "AI Files/tools/dispatch_review.py" --original
	$(PYTHON) -B "AI Files/tools/dispatch_review.py"

audit_flush:
	$(PYTHON) -B "AI Files/tools/flush_review.py"
	$(PYTHON) -B "AI Files/tools/flush_counts.py"

audit_protocols:
	$(PYTHON) -B "AI Files/tools/protocol_review.py"
	$(PYTHON) -B "AI Files/tools/protocol_counts.py"

audit_portable:
	$(PYTHON) -B "AI Files/tools/portable_review.py"

audit_mirrors:
	$(PYTHON) -B "AI Files/tools/mirror_review.py"
	$(PYTHON) -B "AI Files/tools/mirror_counts.py"

audit_adapters:
	$(PYTHON) -B "AI Files/tools/adapter_review.py"

audit_quotients:
	$(PYTHON) -B "AI Files/tools/quotient_review.py"
	$(PYTHON) -B "AI Files/tools/quotient_counts.py"

audit_division:
	$(PYTHON) -B "AI Files/tools/division_review.py"

audit_teams:
	$(PYTHON) -B "AI Files/tools/team_review.py"
	$(PYTHON) -B "AI Files/tools/team_counts.py"
	$(PYTHON) -B "AI Files/tools/team_repeat_review.py"
	$(PYTHON) -B "AI Files/tools/team_repeat_counts.py"
	$(PYTHON) -B "AI Files/tools/apple_worker_review.py"
	$(PYTHON) -B "AI Files/tools/wake_review.py"
	$(PYTHON) -B "AI Files/tools/wake_counts.py"

audit_workers:
	$(PYTHON) -B "AI Files/tools/worker_review.py"

audit_selection:
	$(PYTHON) -B "AI Files/tools/selection_review.py"
	$(PYTHON) -B "AI Files/tools/selection_counts.py"

audit_rows:
	$(PYTHON) -B "AI Files/tools/row_review.py"

audit_features:
	$(PYTHON) -B "AI Files/tools/feature_review.py"

audit_boundary:
	$(PYTHON) -B "AI Files/tools/boundary_review.py"
	$(PYTHON) -B "AI Files/tools/boundary_counts.py"

audit_access:
	$(PYTHON) -B "AI Files/tools/access_review.py"
	$(PYTHON) -B "AI Files/tools/access_counts.py"

audit_reorder:
	$(PYTHON) -B "AI Files/tools/reorder_review.py"

audit_private:
	$(PYTHON) -B "AI Files/tools/private_review.py"

audit_fallback:
	$(PYTHON) -B "AI Files/tools/fallback_review.py"

audit_three:
	$(PYTHON) -B "AI Files/tools/three_review.py"
	$(PYTHON) -B "AI Files/tools/three_counts.py"

audit_exports:
	$(PYTHON) -B "AI Files/tools/export_review.py"

audit_linked:
	$(PYTHON) -B "AI Files/tools/linked_review.py"

audit_single:
	$(PYTHON) -B "AI Files/tools/single_review.py"
	$(PYTHON) -B "AI Files/tools/single_counts.py"

audit_layout:
	$(PYTHON) -B "AI Files/tools/layout_review.py"
	$(PYTHON) -B "AI Files/tools/layout_counts.py"

audit_codes:
	$(PYTHON) -B "AI Files/tools/codes_review.py"

audit_options:
	$(PYTHON) -B "AI Files/tools/option_review.py"
	$(PYTHON) -B "AI Files/tools/option_counts.py"

audit_directed:
	$(PYTHON) -B "AI Files/tools/directed_review.py"
	$(PYTHON) -B "AI Files/tools/directed_counts.py"

audit_supplement_counts:
	$(PYTHON) -B "AI Files/tools/supplement_counts.py"

audit_matrices:
	$(PYTHON) -B "AI Files/tools/matrix_review.py"

audit_irregular:
	$(PYTHON) -B "AI Files/tools/irregular_review.py"

audit_destinations:
	$(PYTHON) -B "AI Files/tools/destination_review.py"

audit_combined:
	$(PYTHON) -B "AI Files/tools/combined_review.py"
	$(PYTHON) -B "AI Files/tools/combined_fixtures.py"

audit_combined_compiler:
	$(PYTHON) -B "AI Files/tools/combined_compiler.py"

audit_contour_tests:
	$(PYTHON) -B "AI Files/tools/contour_snapshot.py" tests

audit_compiler:
	$(PYTHON) -B "AI Files/tools/contour_snapshot.py" compiler
	$(PYTHON) -B "AI Files/tools/contour_snapshot.py" templates

audit_routes:
	$(PYTHON) -B "AI Files/tools/contour_snapshot.py" routes

audit_frontier:
	$(PYTHON) -B "AI Files/tools/contour_snapshot.py" supplement

audit_contours:
	$(PYTHON) -B "AI Files/tools/contour_snapshot.py" contour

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
