# Infrastructure as Code with Terraform

## Files to commit:
- `main.tf` - Main configuration
- `variables.tf` - Variable definitions
- `outputs.tf` - Output values
- `local-setup.tf` - Learning configuration

## Files to ignore (in .gitignore):
- `.terraform/` - Provider cache
- `*.tfstate` - State files
- `*.tfstate.backup` - State backups

## Setup instructions:
1. Run `terraform init` to download providers
2. Run `terraform plan` to see changes
3. Run `terraform apply` to create infrastructure

## For Azure deployment:
- Install Azure CLI: `curl -sL https://aka.ms/InstallAzureCLIDeb | sudo bash`
- Login: `az login`
- Use your Azure credits
