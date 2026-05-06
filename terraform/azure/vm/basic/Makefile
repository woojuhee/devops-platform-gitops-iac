.PYONY: help

help: ## show this help
	@awk 'BEGIN {FS = ":.*?## "} /^[a-zA-Z_-]+:.*?## / {sub("\\\\n",sprintf("\n%22c"," "), $$2);printf "\033[36m%-20s\033[0m %s\n", $$1, $$2}' $(MAKEFILE_LIST)

fmt: ## Format your configuration
	@terraform fmt -recursive

validate: ## Validate your configuration
	@terraform validate

init: ## Initializing a configuration
	@terraform init

plan: ## Preview the changes
	@terraform plan

apply: ## Apply the configuration
	@terraform apply

show: ## Inspect the current state
	@terraform show

output: ## Show outputs
	@terraform output

destroy: ## Destroy all managed resources
	@terraform destroy
