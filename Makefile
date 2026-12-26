# Makefile for managing Homebrew formulas and casks

.PHONY: help update-dddns update-dkcp test-formula

# Default target
help:
	@echo "Available targets:"
	@echo "  make update-dddns VERSION=vX.Y.Z  - Update dddns formula to specified version"
	@echo "  make update-dkcp VERSION=vX.Y.Z   - Update dkcp cask to specified version"
	@echo "  make test-formula FORMULA=name    - Test a formula locally"
	@echo ""
	@echo "Example:"
	@echo "  make update-dddns VERSION=v0.1.2"

# Update dddns formula
update-dddns:
ifndef VERSION
	$(error VERSION is required, e.g., make update-dddns VERSION=v0.1.2)
endif
	@./scripts/update-dddns.sh "$(VERSION)"

# Update dkcp cask
update-dkcp:
ifndef VERSION
	$(error VERSION is required, e.g., make update-dkcp VERSION=v0.1.0)
endif
	@./scripts/update-dkcp.sh "$(VERSION)"

# Test a formula locally
test-formula:
ifndef FORMULA
	$(error FORMULA is required, e.g., make test-formula FORMULA=dddns)
endif
	@echo "Testing formula: ${FORMULA}"
	brew install --build-from-source Formula/${FORMULA}.rb
	@echo "✅ Formula test completed!"