# CLOUD - AWS Infrastructure Automation with Ansible

An Ansible-based infrastructure automation project for deploying and managing WordPress applications on AWS EC2 instances with Docker containers.

## 📋 Overview

This project automates the complete lifecycle of WordPress infrastructure on AWS, including:
- EC2 instance provisioning
- Security group configuration
- Docker container deployment (WordPress, MariaDB, phpMyAdmin)
- Instance lifecycle management (start, stop, reboot, terminate)

## 🏗️ Architecture

- **Cloud Provider**: AWS (eu-north-1 region)
- **Instance Type**: t3.micro
- **OS**: Ubuntu
- **Containerization**: Docker & Docker Compose
- **Automation**: Ansible
- **Services**:
  - WordPress (PHP 8.1 Apache) - Port 8080
  - MariaDB 10.6
  - phpMyAdmin - Port 80

## 📁 Project Structure

```
.
├── ansible.cfg                     # Ansible configuration
├── cloud-key.pem                   # AWS SSH key (auto-generated)
├── Makefile                        # Main automation commands
├── ansible_inv/
│   └── inv.ini                     # Dynamic inventory file
├── containers/
│   ├── docker-compose.yml          # Container definitions
│   ├── Makefile                    # Container management commands
│   └── .env                        # Environment variables (create this)
├── env/                            # Environment files directory
└── playbooks/
    ├── playbook_aws_instance.yml   # EC2 provisioning
    ├── playbook_ctl_containers.yml # Container control
    ├── playbook_start.yml          # Start instances
    ├── playbook_stop.yml           # Stop instances
    ├── playbook_reboot.yml         # Reboot instances
    ├── playbook_fullreboot.yml     # Full reboot
    └── playbook_terminate.yml      # Terminate instances
```

## 🚀 Prerequisites

### Required Software
- Python 3.x
- Ansible 2.9+
- AWS CLI configured with credentials
- Docker & Docker Compose (on remote instances)

### Required Python Packages
```bash
pip install ansible boto3 botocore
```

### AWS Configuration
```bash
aws configure
# Enter your AWS Access Key ID
# Enter your AWS Secret Access Key
# Default region: eu-north-1
```

### Environment Variables
Create a `.env` file in the `containers/` directory:
```env
# Database Configuration
MYSQL_ROOT_PASSWORD=your_root_password
MYSQL_DATABASE=wordpress
MYSQL_USER=wordpress
MYSQL_PASSWORD=your_wordpress_password

# WordPress Configuration
WORDPRESS_DB_HOST=d-base:3306
WORDPRESS_DB_NAME=wordpress
WORDPRESS_DB_USER=wordpress
WORDPRESS_DB_PASSWORD=your_wordpress_password

# phpMyAdmin Configuration
PMA_HOST=d-base
```

## 📖 Usage

### 1. Provision AWS Infrastructure

Create a single EC2 instance:
```bash
make provision
```

Create multiple EC2 instances:
```bash
make creat_cloud COUNT=3
```

This will:
- Create a security group with rules for ports 22, 80, 8080
- Generate/retrieve an SSH key pair
- Launch EC2 instance(s)
- Update the inventory file with instance IPs
- Wait for SSH to become available

### 2. Cloud Instance Management

Start stopped instances:
```bash
make start_cloud
```

Stop running instances:
```bash
make stop_cloud
```

Reboot instances:
```bash
make reboot_cloud
```

Full reboot (stop + start):
```bash
make fullreboot_cloud
```

Terminate instances:
```bash
make terminate_cloud
```

### 3. Container Management

Start containers on remote instances:
```bash
make start
```

Stop containers:
```bash
make stop
```

Restart containers:
```bash
make restart
```

### 4. Cleanup Operations

Remove all containers:
```bash
make cleanup
```

Remove all volumes:
```bash
make clean-volumes
```

Complete cleanup (containers + volumes):
```bash
make clean
```

Nuclear option (remove everything):
```bash
make nuke
```

## 🔐 Security

- SSH access is restricted to your public IP address
- HTTP (80) and application (8080) ports are open to the internet
- SSH key (`cloud-key.pem`) is automatically generated and secured with 0400 permissions
- Security group: `wordpress-sg`

### Security Group Rules
- **Inbound**:
  - SSH (22): Your IP only
  - HTTP (80): 0.0.0.0/0
  - Custom (8080): 0.0.0.0/0
- **Outbound**: All traffic allowed

## 🌐 Accessing Services

After provisioning, access your services at:

- **WordPress**: `http://<instance-ip>:8080`
- **phpMyAdmin**: `http://<instance-ip>:80`

Instance IPs are stored in `ansible_inv/inv.ini` and displayed after provisioning.

## 🛠️ Makefile Commands Reference

### Infrastructure Commands
| Command | Description |
|---------|-------------|
| `make provision` | Provision a single EC2 instance |
| `make creat_cloud COUNT=N` | Create N EC2 instances |
| `make start_cloud` | Start stopped instances |
| `make stop_cloud` | Stop running instances |
| `make reboot_cloud` | Reboot instances |
| `make fullreboot_cloud` | Full reboot (stop then start) |
| `make terminate_cloud` | Terminate all instances |

### Container Commands
| Command | Description |
|---------|-------------|
| `make start` | Start containers |
| `make stop` | Stop containers |
| `make restart` | Restart containers |
| `make cleanup` | Remove containers |
| `make clean` | Remove containers and volumes |
| `make clean-volumes` | Remove only volumes |
| `make nuke` | Nuclear cleanup |

## 📝 Configuration Files

### ansible.cfg
- Disables host key checking for automated workflows
- Sets parallelism (forks: 20)
- Configures SSH arguments

### docker-compose.yml
Defines three services:
- **d-base**: MariaDB 10.6 database
- **wordpress**: WordPress with PHP 8.1
- **phpmyadmin**: Database management interface

## 🔧 Customization

### Change AWS Region
Edit `playbooks/playbook_aws_instance.yml`:
```yaml
vars:
  aws_region: "your-region"
```

### Change Instance Type
Edit `playbooks/playbook_aws_instance.yml`:
```yaml
instance_type: t3.small  # or t3.medium, etc.
```

### Modify Ports
Edit `containers/docker-compose.yml` to change port mappings.

## 🐛 Troubleshooting

### SSH Connection Issues
```bash
# Verify instance is running
aws ec2 describe-instances --region eu-north-1

# Check security group rules
aws ec2 describe-security-groups --group-names wordpress-sg --region eu-north-1

# Test SSH connection manually
ssh -i cloud-key.pem ubuntu@<instance-ip>
```

### Container Issues
```bash
# Check container logs on remote host
ssh -i cloud-key.pem ubuntu@<instance-ip>
docker logs wordpress
docker logs d-base
```

### Inventory Issues
- Check `ansible_inv/inv.ini` for correct IPs
- Verify SSH key path is correct
- Ensure key permissions: `chmod 400 cloud-key.pem`

## ⚠️ Important Notes

1. **AWS Costs**: EC2 instances incur costs. Remember to stop or terminate instances when not in use.
2. **Security**: The current setup opens ports 80 and 8080 to the internet. Consider additional security measures for production use.
3. **Backup**: Always backup your data before running cleanup commands.
4. **SSH Key**: The `cloud-key.pem` file is critical. Keep it secure and backed up.

## 📄 License

This project is open source and available for personal and educational use.

## 👤 Author

**ky05h1n**

## 🤝 Contributing

Feel free to submit issues and enhancement requests!

---

**Note**: This is an infrastructure automation project. Ensure you understand the AWS costs and security implications before deploying to production.
