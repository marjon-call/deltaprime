.PHONY: build

build:
	@if [ -f nexus_build_result.yaml ]; then \
		echo "nexus_build_result.yaml already exists, skipping build."; \
		exit 0; \
	fi
	forge build
	@echo "language: solidity" > nexus_build_result.yaml
	@echo "build_targets:" >> nexus_build_result.yaml
	@echo "  - ." >> nexus_build_result.yaml
	@echo 'installation_script: "forge build"' >> nexus_build_result.yaml
	@echo 'run_test_command: "forge test"' >> nexus_build_result.yaml
	@echo 'developer_note: "OpenZeppelin libs must be v4.9.6. The lib/ directory has correct versions checked out. Do NOT run git submodule update as .gitmodules points to wrong HEAD revisions."' >> nexus_build_result.yaml
	@echo 'blocking_error: ""' >> nexus_build_result.yaml
	@echo "Build complete. nexus_build_result.yaml created."
