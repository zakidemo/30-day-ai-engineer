.PHONY: setup test test-all lint format train docs clean help

PROJECT = my_ai_project

help: ## Show this help
	@grep -E '^[a-zA-Z_-]+:.*?## .*$$' $(MAKEFILE_LIST) | sort | \
		awk 'BEGIN {FS = ":.*?## "}; {printf "\033[36m%-15s\033[0m %s\n", $$1, $$2}'

setup: ## First-time setup
	pip install -e ".[dev]"
	pre-commit install
	@echo "✅ Setup complete! Run 'make test' to verify."

test: ## Run fast tests
	pytest tests/ -v --tb=short -m "not slow and not gpu"

test-all: ## Run ALL tests
	pytest tests/ -v --tb=short

lint: ## Check code quality
	black --check src/ tests/
	isort --check src/ tests/
	flake8 src/ tests/

format: ## Auto-format code
	black src/ tests/
	isort src/ tests/

train: ## Train with default config
	python -m $(PROJECT).training.train

train-debug: ## Quick debug run
	python -m $(PROJECT).training.train --config-name=debug

docs: ## Build documentation
	mkdocs build

docs-serve: ## Serve docs locally
	mkdocs serve

clean: ## Remove build artifacts
	rm -rf build/ dist/ *.egg-info .pytest_cache .mypy_cache
	find . -type d -name __pycache__ -exec rm -rf {} +
