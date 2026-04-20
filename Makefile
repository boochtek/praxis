.DEFAULT_GOAL := help

help: ## Show this help
	@grep -E '^[a-zA-Z_-]+:.*?## .*$$' $(MAKEFILE_LIST) | sort | awk 'BEGIN {FS = ":.*?## "}; {printf "\033[36m%-20s\033[0m %s\n", $$1, $$2}'

setup: ## Install dependencies and set up dev environment
	mise install
	mix deps.get
	mix compile

test: ## Run unit + integration tests (Ollama only)
	mix test --include integration

test-unit: ## Run unit tests only
	mix test

test-integration: ## Run all integration tests including cloud providers (requires API keys in .env)
	mise exec -- mix test --include integration --include cloud

specs: test ## Run tests (alias)

lint: ## Run linters
	mix format --check-formatted
	mix credo --strict

build: ## Compile the project
	mix compile

clean: ## Remove build artifacts
	rm -rf _build deps

ci: lint test ## Run lint + test (for CI)

version: ## Show current version
	@mix run -e 'IO.puts(Mix.Project.config()[:version])'

.PHONY: help setup test test-unit test-integration specs lint build clean ci version
