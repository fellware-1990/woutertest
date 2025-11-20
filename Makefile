#VENV = . .venv/bin/activate &&
#
#.PHONY: run fmt lint type test quality clean
#
#run:
#	@echo "▶️  Running app..."
#	@$(VENV) python src/main.py
#
#fmt:
#	@echo "🎨 Formatting (ruff --fix + black)…"
#	@$(VENV) ruff check . --fix --quiet
#	@$(VENV) black . --quiet
#	@echo "✅ Formatting ok."
#
#lint:
#	@echo "🔎 Linting (ruff)…"
#	@$(VENV) ruff check . --quiet
#	@echo "✅ Lint clean."
#
#type:
#	@echo "📐 Type-checking (mypy)…"
#	@$(VENV) mypy . --no-error-summary --no-pretty >/dev/null 2>&1 \
#      && echo "✅ Types ok." \
#      || (echo "❌ Type errors found:" && $(VENV) mypy . --show-error-codes)
#
#test:
#	@echo "🧪 Running tests (pytest)…"
#	@$(VENV) pytest -q --tb=no --disable-warnings >/dev/null 2>&1 \
#      && echo "✅ Tests finished." \
#      || (echo "❌ Tests failed. Running with details:" && $(VENV) pytest --tb=short)
#
#quality:
#	@echo "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━"
#	@echo "  🚦 Running full quality suite"
#	@echo "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━"
#	@$(MAKE) fmt
#	@$(MAKE) lint
#	@$(MAKE) type
#	@$(MAKE) test
#	@echo "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━"
#	@echo "  ✅ All quality checks passed"
#	@echo "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━"
#
#quality-all:
#	@echo "🧪 Running full quality suite (all tools, no fail-fast)"
#	@fails=0; \
#	echo "🎨 ruff --fix"; \
#	$(VENV) ruff check . --fix || fails=1; \
#	echo ""; \
#	echo "🎨 black --check"; \
#	$(VENV) black . --check || fails=1; \
#	echo ""; \
#	echo "📐 mypy"; \
#	$(VENV) mypy . || fails=1; \
#	echo ""; \
#	echo "🧪 pytest"; \
#	$(VENV) pytest -q || fails=1; \
#	echo ""; \
#	if [ "$$fails" -eq 0 ]; then \
#	  echo "✅ All quality checks passed."; \
#	else \
#	  echo "❌ Some quality checks failed."; exit 1; \
#	fi
#
#clean:
#	@echo "🧹 Cleaning caches..."
#	@rm -rf .mypy_cache .ruff_cache .pytest_cache **/__pycache__ __pycache__
#	@echo "✅ Clean done."

# Project Makefile (wrapper). Comments in English.

# Activate local venv for shell commands (used inside the snippet recipes)
VENV = . .venv/bin/activate &&

# Path to the shared targets snippet that contains fmt/lint/type/test/coverage/quality/clean
SNIP := templates/ci/Makefile.snip

# Load shared targets if present (no error if missing)
-include $(SNIP)

# Fallback help so `make` has at least one target even if the snippet is missing
.PHONY: help
help:
	@echo "Makefile wrapper loaded."
	@if [ -f "$(SNIP)" ]; then \
	  echo "Shared targets available: fmt lint type test coverage quality clean"; \
	else \
	  echo "WARNING: $(SNIP) not found."; \
	  echo "Create it with:  mkdir -p templates/ci && cp ~/dotfiles/templates/ci/Makefile.snip $(SNIP)"; \
	fi
