PYTHON ?= ./bin/python

.PHONY: all documents test benchmark savebenchmark package check-package wheels clean

all: test documents

documents:
	$(PYTHON) -m pdoc --html --force --output-dir docs --template-dir templates-pdoc3 nvarray
	mv docs/nvarray/* docs
	rmdir docs/nvarray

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
	$(PYTHON) -m cibuildwheel --output-dir wheelhouse

clean:
	rm -f examples/*.obj
