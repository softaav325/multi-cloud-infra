# Terraform modules reference: 
- [Azure Verified Modules](https://azure.github.io/Azure-Verified-Modules/indexes/terraform/)
- [AWS Terraform Modules](https://github.com/terraform-aws-modules/)

## Additional Requirements

### GitLab Runner Configuration
To enable DinD containers, the runner must have privileged mode enabled in `/etc/gitlab-runner/config.toml`:
```toml
[runners.docker]
  privileged = true
```

### SSH Configuration
To allow the initial playbook run, SSH fingerprint verification is disabled in `/home/gitlab-runner/.ssh/config`:
`StrictHostKeyChecking` set to `no`.

### Runner Instance Prerequisites
The instance running the GitLab Runner must have the following installed:
- Docker
- Python 3
- Ansible
- SSH
- GitLab Runner (with appropriate tags)
