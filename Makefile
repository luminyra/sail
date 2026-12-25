FLUTTER ?= flutter
DART ?= dart

.DEFAULT_GOAL := help
.PHONY: help get generate fmt fmt-check analyze test test-web test-sqlite test-flutter check e2e example dry-run vectors

help: ## List the available targets
	@awk 'BEGIN { FS = ":.*## " } /^[a-z-]+:.*## / { printf "  %-12s %s\n", $$1, $$2 }' $(MAKEFILE_LIST)

get: ## Resolve the workspace's packages
	$(FLUTTER) pub get

generate: ## Regenerate the services' Dart bindings from ../<service>/api
	sh tool/generate.sh

vectors: ## Rewrite the frame vectors with moor's Go codec
	cd tool/vectors && GOWORK=off go run . > ../../packages/sail/test/vectors.json

fmt: ## Format the Dart sources
	$(DART) format .

fmt-check: ## Verify formatting
	$(DART) format --output=none --set-exit-if-changed .

analyze: ## Static analysis of every package and the example
	$(FLUTTER) analyze

test: ## Core tests on the VM
	cd packages/sail && $(DART) test

test-web: ## Core browser tests in Chrome
	cd packages/sail && $(DART) test -p chrome test/web_test.dart

test-sqlite: ## SQLite store tests
	cd packages/sail_sqlite && $(DART) test

test-flutter: ## Flutter glue and example tests
	cd packages/sail_flutter && $(FLUTTER) test
	cd packages/sail_flutter/example && $(FLUTTER) test

check: get fmt-check analyze test test-web test-sqlite test-flutter ## Everything CI runs

e2e: ## End to end against the workspace's real services behind quay; E2E_LOCAL=1 without Docker
	sh tool/e2e.sh

example: ## Build the example app for the web
	cd packages/sail_flutter/example && $(FLUTTER) build web

dry-run: ## Check that each package can be published
	cd packages/sail && $(FLUTTER) pub publish --dry-run
	cd packages/sail_sqlite && $(FLUTTER) pub publish --dry-run
	cd packages/sail_flutter && $(FLUTTER) pub publish --dry-run
