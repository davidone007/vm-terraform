# VM Terraform - Azure

This project deploys a cost-effective virtual machine on Azure using Terraform.

## Features

- VM Size: Standard_B1s (most economical)
- OS: Ubuntu 20.04 LTS
- Username: azureuser
- Password: TerraformVM123!
- Access: SSH and RDP enabled
- Open ports: 22 (SSH), 80 (HTTP), 443 (HTTPS), 3389 (RDP)

## Prerequisites

1. Azure CLI installed and configured
2. Terraform installed
3. Active Azure subscription

4. Set your Subscription ID in the AzureRM Provider

    ```hcl
    provider "azurerm" {
       features {}
       subscription_id = "<YOUR_SUBSCRIPTION_ID>"
    }
    ```

    Option B: use environment variables (recommended when sharing code):

    ```bash
    export ARM_SUBSCRIPTION_ID="<YOUR_SUBSCRIPTION_ID>"
    # optional if you use Service Principal authentication
    export ARM_CLIENT_ID="<APP_ID>"
    export ARM_CLIENT_SECRET="<PASSWORD>"
    export ARM_TENANT_ID="<TENANT_ID>"
    ```

## Deployment

1. Initialize Terraform:

   ```bash
   terraform init
   ```

2. Plan the deployment:

   ```bash
   terraform plan
   ```

3. Apply the configuration:

   ```bash
   terraform apply
   ```

4. Get the public IP:

   ```bash
   terraform output public_ip_address
   ```

Screenshots:
- Initialization and plan

![Terraform init/plan](deploy.png)

- Apply

![Terraform apply](apply.png)

## Bash scripts

You can automate with the included scripts:

- Make scripts executable:

   ```bash
   chmod +x ./deploy.sh ./destroy.sh
   ```

- Deploy with script:

   ```bash
   ./deploy.sh
   ```

- Destroy resources with script:

   ```bash
   ./destroy.sh
   ```

## Connect to the VM

### SSH (Linux/macOS)

```bash
ssh azureuser@<PUBLIC_IP>
```

Example SSH session:

![SSH connection example 1](connectionVm.png)

![SSH connection example 2](connectionVm1.png)

### PuTTY (Windows)

- Host: PUBLIC_IP
- Port: 22
- Username: azureuser
- Password: TerraformVM123!

### RDP (Windows)

- IP: PUBLIC_IP
- Port: 3389
- Username: azureuser
- Password: TerraformVM123!

## Estimated costs

The Standard_B1s VM costs approximately:

- $7.30 USD/month in East US
- $0.0104 USD/hour

## Included services

- Nginx web server (accessible at http://PUBLIC_IP)
- Basic tools: htop, curl, wget, git, unzip
- Configured firewall (UFW)

## Destroy resources

To remove all resources and avoid charges:

```bash
terraform destroy
```

Screenshots:

![Terraform destroy plan](destroy.png)

![Terraform destroy confirmation](destroy1.png)

## Project files

- `main.tf`: Main resource configuration
- `variables.tf`: Configuration variables
- `outputs.tf`: Deployment outputs
- `cloud-init.txt`: VM initialization script
- `deploy.sh`: Automated deployment script
- `destroy.sh`: Script to destroy resources

## Security

⚠️ IMPORTANT: This configuration is for testing. For production:

- Change the default password
- Use SSH keys instead of passwords
- Restrict access by IP
- Use Azure Key Vault for secrets