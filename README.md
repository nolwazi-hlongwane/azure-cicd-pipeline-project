# Azure Bicep CI/CD Pipeline with GitHub Actions
### Project 3 of 3 — Cloud Engineer Portfolio
**Author:** Nolwazi Hlongwane  
**Stack:** Azure Bicep · GitHub Actions · Azure CLI · Service Principal  
**Region:** South Africa North (southafricanorth)

---

## Project Overview

This project demonstrates a fully automated Infrastructure as Code CI/CD pipeline using GitHub Actions and Azure Bicep. Every push to the main branch automatically validates, previews, and deploys infrastructure to Azure — no manual steps required.

This is how infrastructure is shipped in modern cloud engineering teams.

---

## How It Works

Push code to GitHub → GitHub Actions triggers automatically → Bicep validated → What-If analysis runs → Infrastructure deployed to Azure

---

## Pipeline Stages

| Stage | What Happens |
|---|---|
| Checkout | Pipeline pulls latest code from GitHub |
| Azure Login | Authenticates using Service Principal stored as GitHub secret |
| Install Bicep | Installs Bicep CLI on the pipeline runner |
| Validate | Compiles Bicep template and catches errors before deploy |
| What-If | Shows exactly what will change in Azure before applying |
| Deploy | Creates or updates all resources in Azure |
| Show Outputs | Prints deployed resource details to pipeline logs |
| Logout | Revokes Azure session — security best practice |

---

## Architecture
---

## Security Implementation

| Control | Implementation |
|---|---|
| No credentials in code | Azure credentials stored as GitHub encrypted secrets |
| Service Principal | Dedicated pipeline identity with minimum required permissions |
| Scoped access | SP has Contributor access to resource group only, not full subscription |
| Session cleanup | Pipeline logs out of Azure after every run |
| Storage hardening | HTTPS only, TLS 1.2, no public access, Azure AD auth enforced |

---

## Project Structure
---

## Prerequisites

- Azure CLI 2.86.0+
- Bicep CLI 0.43.8+
- Azure subscription with Contributor access
- GitHub account with Actions enabled

---

## How to Use This Pipeline

### 1. Create Azure Service Principal
### 2. Add GitHub Secrets
Go to repo Settings → Secrets and variables → Actions and add:
- AZURE_CREDENTIALS — full JSON output from Service Principal creation
- AZURE_SUBSCRIPTION_ID — your Azure subscription ID

### 3. Push to main
Pipeline triggers automatically. Monitor it under the Actions tab.

---

## Skills Demonstrated

- CI/CD Pipeline Design: automated validate, preview, deploy stages
- GitHub Actions: workflow syntax, triggers, environment variables, secrets
- Azure Service Principal: secure pipeline authentication with scoped permissions
- Infrastructure as Code: parameterised reusable Bicep templates
- Security Best Practices: no credentials in code, session cleanup, least privilege
- What-If Analysis: safe infrastructure change previews before applying
- Cloud Automation: zero manual steps from code to deployed infrastructure

---

Deployed successfully via automated GitHub Actions pipeline — South Africa North region
