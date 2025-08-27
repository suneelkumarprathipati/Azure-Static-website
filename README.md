# Static Website on Azure Storage (Terraform)

Deploy a simple static website to **Azure Storage Static Website** using **Terraform**.  
Great starter project to showcase **Cloud + IaC + Git** skills.

## 📦 What you’ll build
- An Azure Resource Group
- An Azure Storage Account with **Static Website** hosting enabled
- An `index.html` uploaded to the `$web` container
- (Optional) Output the live website URL

---

## 🗂 Repo Structure
```
azure-static-website/
├─ index.html
├─ main.tf
├─ README.md
└─ .gitignore          # optional
```

---

## ✅ Prerequisites
- **Azure account** (free tier works)
- **Azure CLI**: https://learn.microsoft.com/cli/azure/install-azure-cli
- **Terraform**: https://developer.hashicorp.com/terraform/install
- **Git**: https://git-scm.com/downloads
- Logged in to Azure:
  ```bash
  az login
  ```

---

## ⚙️ Setup

1. **Create project folder**
   ```bash
   mkdir azure-static-website && cd azure-static-website
   ```

2. **Files included**
   - `index.html` — sample website
   - `main.tf` — Terraform IaC to deploy Azure Storage static site
   - `.gitignore` — keeps Terraform state out of Git
   - `README.md` — you are here ✅

---

## 🚀 Deploy

```bash
# Initialize Terraform
terraform init

# See the execution plan (optional)
terraform plan

# Create resources
terraform apply -auto-approve
```

After apply completes, Terraform prints something like:
```
Outputs:

static_website_url = "https://<youraccount>.z13.web.core.windows.net/"
```
Open that URL in a browser 🎉

> **Note**: Update `variable "storage_account_name"` in `main.tf` to a unique lowercase value before applying.

---

## ⬆️ Push to GitHub

```bash
git init
git add .
git commit -m "Initial commit: Azure static website via Terraform"

# Create a new empty repo on GitHub first (e.g., azure-static-website)
git branch -M main
git remote add origin https://github.com/<YOUR-USERNAME>/azure-static-website.git
git push -u origin main
```

---

## 🧹 Cleanup (to avoid charges)
```bash
terraform destroy -auto-approve
```

---

## 🧭 Architecture (at a glance)
```
[ Terraform ]  ──creates──>  [ Resource Group ]
                               └── [ Storage Account ] ──(Static Website)──>  $web container
                                                                └── index.html (served over HTTPS)
```

---

## 🔧 Troubleshooting

- **Error: Storage account name already taken**
  - Change `var.storage_account_name` to a unique, all-lowercase value (e.g., `clouddev<randomdigits>`).

- **Not logged into Azure**
  - Run `az login` and select the correct subscription: `az account set --subscription "<SUBSCRIPTION_NAME_OR_ID>"`

- **Website URL returns 404**
  - Confirm `index.html` exists and was uploaded.
  - Re-run `terraform apply` and check the `$web` container in the portal.

---

## 🌱 Next Steps (Portfolio Boosters)
- Add **custom domain + HTTPS** via Azure CDN (Front Door/Static Web Apps).
- Use **Terraform variables** and `*.tfvars` to parameterize location/name.
- Add **GitHub Actions** to run `terraform fmt/validate/plan` on PRs.
- Create a **contact form** with Azure Functions or Logic Apps + Storage.
- Add a **404.html** and enable it in `static_website`.
