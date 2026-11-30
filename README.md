
# 🌐 devops-terraform-modules-netlify

![Terraform](https://img.shields.io/badge/Terraform-%3E%3D%201.9-844FBA?logo=terraform&logoColor=white)
![Netlify](https://img.shields.io/badge/Netlify-Provider%200.4.x-00C7B7?logo=netlify&logoColor=white)
![IaC](https://img.shields.io/badge/Infrastructure-as%20Code-blue)
![Security](https://img.shields.io/badge/Security-DevSecOps-green)
![OPA](https://img.shields.io/badge/Policy-Open%20Policy%20Agent-blue?logo=openpolicyagent)

A reusable Terraform module for managing Netlify infrastructure through declarative Infrastructure as Code (IaC).

Designed to support repeatable, secure, scalable and auditable configuration across multiple websites and deployment environments.

---

## 📚 Table of Contents

- [✨ Features](#-features)
- [📋 Requirements](#-requirements)
- [📁 Repository Structure](#-repository-structure)
- [🔑 Authentication](#-authentication)
- [🚀 Usage](#-usage)
- [📥 Inputs](#-inputs)
- [📤 Outputs](#-outputs)
- [🔒 Security](#-security)
- [🛡️ Policy and Governance](#️-policy-and-governance)
- [🔄 Deployment Workflow](#-deployment-workflow)
- [🧪 Testing and Validation](#-testing-and-validation)
- [⚠️ Limitations](#️-limitations)
- [🗺️ Roadmap](#️-roadmap)
- [🤝 Contributing](#-contributing)
- [📖 References](#-references)

---

## ✨ Features

| Capability | Description |
|---|---|
| 🏢 Team Management | Discover existing Netlify teams |
| 🌍 Site Management | Manage multiple existing Netlify sites |
| ⚙️ Build Configuration | Configure build commands and publish directories |
| 🌿 Branch Management | Configure production and deployment branches |
| 🚀 Deployment Management | Configure branch deployments and deploy previews |
| 🔗 Custom Domains | Manage custom domains and domain aliases |
| 🔧 Environment Variables | Manage team-level and site-level variables |
| 🔐 Secret Management | Support sensitive environment variables |
| 🌐 DNS Zones | Create and manage Netlify DNS zones |
| 📡 DNS Records | Configure DNS records |
| 🛡️ Deployment Security | Restrict non-Git production deployments |
| 🔒 Resource Protection | Prevent accidental DNS zone destruction |
| ♻️ Reusability | Support multiple sites and environments |
| 📦 Modular Architecture | Separate Terraform files by resource type |

---

## 📋 Requirements

| Requirement | Version |
|---|---|
| Terraform | `>= 1.9.0` |
| Netlify Provider | `~> 0.4.4` |
| Provider Source | `netlify/netlify` |
| Netlify Account | Required |
| Netlify API Token | Required |
| Existing Netlify Sites | Required |

---

## 📁 Repository Structure

```text
terraform-netlify/
├── modules/
│   └── netlify/
│       ├── main.tf
│       ├── versions.tf
│       ├── variables.tf
│       ├── outputs.tf
│       ├── build_settings.tf
│       ├── domain_settings.tf
│       ├── environment_variables.tf
│       ├── dns_zones.tf
│       ├── dns_records.tf
│       └── README.md
├── examples/
│   └── complete/
│       ├── main.tf
│       └── providers.tf
└── README.md
```

### 📦 Module Components

| File | Responsibility |
|---|---|
| `main.tf` | Team and site discovery |
| `versions.tf` | Terraform and provider requirements |
| `variables.tf` | Input variables and validation |
| `outputs.tf` | Module outputs |
| `build_settings.tf` | Build and deployment configuration |
| `domain_settings.tf` | Custom domains and aliases |
| `environment_variables.tf` | Environment variables and secrets |
| `dns_zones.tf` | DNS zone management |
| `dns_records.tf` | DNS record management |

---

## 🔑 Authentication

The module uses the official Netlify Terraform provider.

```hcl
terraform {
  required_providers {
    netlify = {
      source  = "netlify/netlify"
      version = "~> 0.4.4"
    }
  }
}

provider "netlify" {}
```

### 🐧 Linux / macOS

```bash
export NETLIFY_API_TOKEN="<your-api-token>"
```

### 🪟 Windows PowerShell

```powershell
$env:NETLIFY_API_TOKEN = "<your-api-token>"
```

Confirm the authentication environment variable against the installed provider version.

### 🔐 CI/CD Authentication

Credentials should be retrieved securely from a secrets management platform, such as:

- HashiCorp Vault
- Azure Key Vault
- AWS Secrets Manager
- GitHub Actions Secrets
- Azure DevOps Variable Groups

> [!WARNING]
> Never hardcode API tokens or credentials in Terraform configuration files or commit them to source control.

---

## 🚀 Usage

### 📌 Minimal Example

```hcl
module "netlify" {
  source = "./modules/netlify"

  team_slug = "my-team"

  sites = {
    production = {
      name              = "my-production-site"
      build_command     = "npm run build"
      publish_directory = "dist"
      production_branch = "main"
    }
  }
}
```

### 🌍 Complete Example

```hcl
module "netlify" {
  source = "../../modules/netlify"

  team_slug = "my-team"

  sites = {
    production = {
      name              = "my-production-site"
      build_command     = "npm run build"
      publish_directory = "dist"
      production_branch = "main"

      custom_domain = "app.example.com"

      deploy_previews              = false
      prevent_non_git_prod_deploys = true
    }

    development = {
      name              = "my-development-site"
      build_command     = "npm run build"
      publish_directory = "dist"
      production_branch = "develop"

      custom_domain = "dev.example.com"

      deploy_previews        = true
      branch_deploy_branches = ["staging"]
    }
  }

  environment_variables = {
    production_api = {
      site_key = "production"
      key      = "API_URL"

      values = [{
        value   = "https://api.example.com"
        context = "production"
      }]
    }

    node_version = {
      key = "NODE_VERSION"

      values = [{
        value   = "24"
        context = "all"
      }]
    }
  }

  dns_zones = {
    primary = {
      name = "example.com"
    }
  }

  dns_records = {
    api = {
      zone_key = "primary"
      hostname = "api.example.com"
      type     = "A"
      value    = "192.0.2.10"
      ttl      = 300
    }

    verification = {
      zone_key = "primary"
      hostname = "example.com"
      type     = "TXT"
      value    = "example-verification-token"
    }
  }
}
```

> [!NOTE]
> The sites must already exist within Netlify. Replace the example domains, site names and documentation IP addresses before deployment.

---

## 📥 Inputs

| Name | Description | Type | Default | Required |
|---|---|---|---|---|
| `team_slug` | Netlify team slug | `string` | `null` | Yes |
| `sites` | Site configuration | `map(object)` | `{}` | No |
| `environment_variables` | Non-secret environment variables | `map(object)` | `{}` | No |
| `secret_environment_variables` | Secret variable metadata | `map(object)` | `{}` | No |
| `secret_values` | Sensitive environment variable values | `map(set(object))` | `{}` | No |
| `dns_zones` | DNS zone configuration | `map(object)` | `{}` | No |
| `dns_records` | DNS record configuration | `map(object)` | `{}` | No |

### ⚙️ Site Configuration

| Attribute | Description | Default |
|---|---|---|
| `name` | Existing Netlify site name | Required |
| `build_command` | Application build command | Required |
| `publish_directory` | Build output directory | Required |
| `production_branch` | Production Git branch | `main` |
| `base_directory` | Application base directory | `null` |
| `functions_directory` | Serverless functions directory | `null` |
| `functions_region` | Serverless functions region | `null` |
| `deploy_previews` | Enable deploy previews | `true` |
| `branch_deploy_branches` | Allowed deployment branches | `[]` |
| `branch_deploy_all_branches` | Deploy all branches | `false` |
| `prevent_non_git_prod_deploys` | Restrict production deployments to Git | `true` |
| `pretty_urls` | Enable pretty URLs | `true` |
| `stop_builds` | Disable builds | `false` |
| `custom_domain` | Primary custom domain | `null` |
| `domain_aliases` | Additional domain aliases | `[]` |
| `branch_deploy_custom_domain` | Branch deployment domain | `null` |
| `deploy_preview_custom_domain` | Deploy preview domain | `null` |

### 🔧 Environment Variable Configuration

| Attribute | Description |
|---|---|
| `key` | Environment variable name |
| `site_key` | Optional reference to a configured site |
| `scopes` | Environment variable scopes |
| `values` | Collection of contextual values |
| `context` | Deployment context |
| `context_parameter` | Optional context parameter |

Omitting `site_key` targets the Netlify team rather than an individual site.

Secret metadata keys must match the corresponding keys in `secret_values`.

### 📡 DNS Record Types

The module's configured DNS record allowlist includes:

| Type | Purpose |
|---|---|
| `A` | IPv4 address |
| `AAAA` | IPv6 address |
| `ALIAS` | Domain alias |
| `CAA` | Certificate authority authorisation |
| `CNAME` | Canonical name |
| `MX` | Mail exchange |
| `NS` | Nameserver |
| `SPF` | Sender policy framework |
| `TXT` | Text and verification records |

Actual record support depends on the provider and Netlify API.

---

## 📤 Outputs

| Name | Description |
|---|---|
| `team_id` | Netlify team identifier |
| `site_ids` | Map of Netlify site identifiers |
| `dns_zone_ids` | Map of DNS zone identifiers |
| `dns_nameservers` | Nameservers assigned to managed DNS zones |
| `dns_record_ids` | Map of DNS record identifiers |

---

## 🔒 Security

This module is designed around secure Infrastructure as Code practices.

### 🔐 Secrets Management

- Never store credentials in source control.
- Retrieve secrets from a centralised secrets management platform.
- Mark sensitive Terraform variables appropriately.
- Rotate Netlify API tokens regularly.
- Apply least-privilege access wherever possible.

### 💾 Terraform State

- Use encrypted remote state.
- Restrict access to Terraform state.
- Enable state locking where supported.
- Enable state versioning and recovery.
- Protect generated Terraform plan files.

> [!IMPORTANT]
> Terraform's `sensitive` attribute prevents values from being displayed in certain outputs but does not guarantee that secrets are excluded from Terraform state.

### 🚧 Resource Protection

DNS zones are configured with lifecycle protection:

```hcl
lifecycle {
  prevent_destroy = true
}
```

This helps prevent accidental DNS zone destruction during Terraform operations.

---

## 🛡️ Policy and Governance

The following DevSecOps tools are recommended for integration into the module's CI/CD pipeline.

| Tool | Responsibility |
|---|---|
| 🔍 TFLint | Terraform linting and configuration quality |
| 🛡️ Trivy | Infrastructure security scanning |
| 🔐 Gitleaks | Credential and secret detection |
| 📜 OPA | Policy as Code enforcement |
| ⚖️ Conftest | Terraform plan policy validation |
| 🔎 Mondoo | Runtime security and compliance assessment |
| 🧪 Terraform Test | Automated module testing |
| 📚 Terraform Docs | Automated module documentation |

### 📜 Recommended OPA Policies

| Policy | Severity |
|---|---|
| Production deployments must originate from Git | Critical |
| Production branches must be approved | High |
| Production deployment previews must be restricted | High |
| DNS zone destruction must be prevented | Critical |
| Sensitive environment variables must be classified | High |
| Unauthorised production changes must be rejected | Critical |
| DNS records must use approved record types | Medium |
| DNS TTL values must comply with organisational standards | Medium |
| Production sites must use approved custom domains | High |

### 🔎 Recommended Mondoo Checks

| Control | Description |
|---|---|
| Configuration Drift | Detect unauthorised configuration changes |
| DNS Security | Validate DNS configuration |
| TLS Security | Validate certificates and HTTPS endpoints |
| Secret Exposure | Identify publicly exposed credentials |
| Access Control | Review team and site access configuration |
| Deployment Security | Verify production deployment restrictions |
| Security Headers | Validate HTTP security headers |
| Domain Configuration | Verify approved domain configuration |

> [!NOTE]
> These are proposed governance controls, not bundled policy implementations. Some checks may require custom integrations or external endpoint scanning.

---

## 🔄 Deployment Workflow

```mermaid
flowchart TD
    A[Developer Commit] --> B[Pull Request]
    B --> C[Terraform Format]
    C --> D[Terraform Validate]
    D --> E[TFLint]
    E --> F[Security Scanning]
    F --> G[Terraform Plan]
    G --> H[OPA Policy Checks]
    H --> I{Policies Passed?}
    I -->|No| J[Reject Deployment]
    I -->|Yes| K[Manual Approval]
    K --> L[Terraform Apply]
    L --> M[Post Deployment Verification]
    M --> N[Runtime Compliance]
    N --> O[Drift Detection]
```

### 🚀 Deployment Commands

```bash
terraform init

terraform fmt -check -recursive

terraform validate

terraform plan -out=tfplan

terraform apply tfplan
```

Run these commands from the calling root module.

---

## 🧪 Testing and Validation

### 📝 Formatting

```bash
terraform fmt -check -recursive
```

### ✅ Configuration Validation

```bash
terraform init
terraform validate
```

### 🔍 Linting

```bash
tflint --init
tflint --recursive
```

### 🛡️ Security Scanning

```bash
trivy config .
```

### 🔐 Secret Scanning

```bash
gitleaks git .
```

### 📜 Policy Validation

```bash
terraform plan -out=tfplan

terraform show -json tfplan > tfplan.json

conftest test tfplan.json --policy policy/
```

### 🧪 Terraform Native Testing

```bash
terraform test
```

> [!NOTE]
> Terraform native tests and policy files must be implemented before these checks provide meaningful module-specific coverage.

---

## ⚠️ Limitations

- The module manages existing Netlify sites.
- Site creation and Git repository integration are not implemented.
- Advanced security resources are outside the current implementation.
- Certain capabilities may require a specific Netlify subscription.
- DNS zone creation does not automatically update nameservers at the domain registrar.
- Existing resources may require Terraform import before management.
- The starter implementation has not been executed through Terraform validation or tested against a live Netlify account.
- Provider schemas and authentication must be verified before production use.

---

## 🗺️ Roadmap

### 🏗️ Infrastructure

- [x] Netlify team discovery
- [x] Existing site discovery
- [x] Build configuration
- [x] Production branch configuration
- [x] Branch deployments
- [x] Deploy previews
- [x] Custom domains
- [x] Environment variables
- [x] Secret environment variable configuration
- [x] DNS zones
- [x] DNS records
- [ ] Automated site provisioning
- [ ] Git repository integration

### 🔒 Security

- [ ] Web Application Firewall configuration
- [ ] Firewall traffic rules
- [ ] Rate limiting
- [ ] Deployment access controls
- [ ] Team security configuration
- [ ] Advanced security policies

### 📊 Observability

- [ ] Site analytics
- [ ] Real user monitoring
- [ ] Deployment monitoring
- [ ] Configuration drift detection

### 🛠️ DevSecOps

- [ ] Terraform native test suite
- [ ] OPA policy library
- [ ] Mondoo compliance policies
- [ ] Automated security scanning
- [ ] GitHub Actions pipeline
- [ ] Automated documentation generation
- [ ] Automated dependency updates
- [ ] Semantic versioning
- [ ] Automated releases

Checked items represent functionality included in the starter implementation, not independently verified functionality.

Future capabilities are subject to provider and API support.

---

## 🤝 Contributing

Contributions are welcome.

1. Create a feature branch.
2. Implement the required changes.
3. Format and validate the Terraform configuration.
4. Add or update relevant tests.
5. Update the module documentation.
6. Submit a pull request.
7. Obtain approval before merging.

All changes should follow Infrastructure as Code, security and organisational governance standards.

---

## 📖 References

- [Netlify Documentation](https://docs.netlify.com/)
- [Netlify Terraform Provider](https://registry.terraform.io/providers/netlify/netlify/latest/docs)
- [Terraform Documentation](https://developer.hashicorp.com/terraform/docs)
- [HashiCorp Vault](https://developer.hashicorp.com/vault)
- [Open Policy Agent](https://www.openpolicyagent.org/)
- [Conftest](https://www.conftest.dev/)
- [Mondoo](https://mondoo.com/)
- [TFLint](https://github.com/terraform-linters/tflint)
- [Trivy](https://trivy.dev/)
- [Gitleaks](https://github.com/gitleaks/gitleaks)

---

<div align="center">

### 🌐 Terraform Netlify

**Automate · Secure · Govern · Scale**

🏗️ Infrastructure as Code | 🔒 Security by Design | ♻️ Reusable Architecture

</div>
