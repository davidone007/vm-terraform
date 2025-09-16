# VM Terraform - Azure (Modular Architecture)

This project deploys a cost-effective virtual machine on Azure using Terraform with a modular architecture for better maintainability, reusability, and separation of concerns.

## Features

- **Modular Design**: Infrastructure divided into network, storage, and compute modules
- VM Size: Standard_B1s (most economical)
- OS: Ubuntu 20.04 LTS
- Username: azureuser
- Password: TerraformVM123!
- Access: SSH and RDP enabled
- Open ports: 22 (SSH), 80 (HTTP), 443 (HTTPS), 3389 (RDP)

## Architecture

The project follows Terraform best practices with a modular structure:

```text
vm-terraform/
├── modules/
│   ├── network/          # Network resources (VNet, Subnet, NSG, Public IP)
│   │   ├── main.tf
│   │   ├── variables.tf
│   │   └── outputs.tf
│   ├── storage/          # Storage account for boot diagnostics
│   │   ├── main.tf
│   │   ├── variables.tf
│   │   └── outputs.tf
│   └── compute/          # Virtual machine and associated resources
│       ├── main.tf
│       ├── variables.tf
│       └── outputs.tf
├── main.tf               # Main configuration orchestrating modules
├── variables.tf          # Global variables
├── outputs.tf            # Project outputs
└── deploy.sh / destroy.sh # Automation scripts
```

### Module Benefits

- **Separation of Concerns**: Each module handles specific infrastructure components
- **Reusability**: Modules can be reused across different projects
- **Maintainability**: Easier to update and maintain individual components
- **Testing**: Each module can be tested independently
- **Collaboration**: Teams can work on different modules simultaneously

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

- `main.tf`: Main configuration orchestrating all modules
- `variables.tf`: Global configuration variables (now utilized)
- `outputs.tf`: Deployment outputs
- `modules/network/`: Network infrastructure module
- `modules/storage/`: Storage resources module  
- `modules/compute/`: Virtual machine module
- `cloud-init.txt`: VM initialization script
- `deploy.sh`: Automated deployment script
- `destroy.sh`: Script to destroy resources

## Module Details

### Network Module (`modules/network/`)

- Virtual Network (VNet) with 10.0.0.0/16 address space
- Subnet with 10.0.2.0/24 address space
- Public IP with static allocation
- Network Security Group with SSH, RDP, HTTP, HTTPS rules
- Network Interface with dynamic private IP

### Storage Module (`modules/storage/`)

- Storage account for VM boot diagnostics
- Random naming to ensure uniqueness
- Standard LRS replication for cost optimization

### Compute Module (`modules/compute/`)

- Ubuntu 20.04 LTS virtual machine
- Standard_B1s size (most cost-effective)
- Password authentication enabled
- Custom cloud-init script integration
- Boot diagnostics enabled

## Security

⚠️ IMPORTANT: This configuration is for testing and learning. For production:

- Change the default password
- Use SSH keys instead of passwords
- Restrict access by IP addresses
- Use Azure Key Vault for secrets
- Implement proper RBAC and governance