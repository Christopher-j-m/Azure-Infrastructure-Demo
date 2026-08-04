# Azure Infrastructure Demo

![Zielarchitektur](docs/topology.png)

### Modul-Aufteilung

Ein Modul je Resourcenart (z.B Netzwerkresourcen in `/modules/network`). Eine weitere Umgebung (z.B Prod) kann durch ein neues Verzeichnis neben `dev` erstellt werden mit eigenen `tfvars` und State-Key.

#### Setup — lokal

```bash
# Anmelden
az login
az account set --subscription "<SUBSCRIPTION_ID>"

# TF Remote Backend einmalig anlegen (Storage Account + Container für State)
./bootstrap/create-sa.sh

# Deploy
cd terraform/dev
terraform init -backend-config=backend.hcl
terraform validate
terraform plan -var="subscription_id=$(az account show --query id -o tsv)" -out=tfplan
terraform apply tfplan
```
...oder alternativ via GH Actions Pipeline.

---

### 1. Webserver als Deployment + Service über IaC

* nginx als Helm-Chart (Deployment + Service + Ingress) im Repo, Environment nur über values-staging.yaml / values-prod.yaml (Replicas, Resources, Ingress-Host, Image-Tag) => Workload kommt via helm release.

### 2. Secret aus dem Key Vault in den Cluster synchronisieren

* External Secrets Operator ODER eigene CRD & Controller
* Zugriff auf KV bei beidem via UAMI + Workload Identity