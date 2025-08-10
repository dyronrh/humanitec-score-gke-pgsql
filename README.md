# End-to-end: Humanitec orchestrating official Google Cloud Terraform modules + Score app

## What’s inside
- `infra-modules/` wrappers using official Terraform Google modules:
  - network: terraform-google-modules/network/google
  - gke: terraform-google-modules/kubernetes-engine/google//modules/private-cluster
  - sql: terraform-google-modules/sql-db/google//modules/postgresql
- `humanitec/resource-defs/*.yaml` Resource Definitions wiring those modules
- `app/api` Node.js service with Score spec binding to `postgres`

## Prereqs
- Humanitec org & CLI (`humanitec login`)
- A Git repo hosting `infra-modules` (update `url:` fields in RD YAML)
- GCP project + creds for the Terraform driver
- score-humanitec CLI

## Org/env vars (in Humanitec)
- `org.vars.gcp_project = YOUR_PROJECT`
- `env.vars.gcp_region = us-central1` (example)

## Create app/envs
```bash
humanitec apps create --id acme-api --name "ACME API"
humanitec envs create --app acme-api --id dev --name Dev --type development
humanitec envs create --app acme-api --id prod --name Prod --type production
```

## Register Resource Definitions
Upload the 3 YAMLs from `humanitec/resource-defs/` (UI or API). Update `url:` to your Git repo.

## Build & push image
```bash
cd app/api
docker build -t us-docker.pkg.dev/PROJECT/apps/api:1.0.0 .
docker push us-docker.pkg.dev/PROJECT/apps/api:1.0.0
```

## Deploy (Humanitec creates infra on-demand via Terraform modules)
```bash
score-humanitec delta apply   --app acme-api --env dev   --image api=us-docker.pkg.dev/PROJECT/apps/api:1.0.0   -f score.yaml
```

This will:
1) Provision `network` (VPC/Subnet) via official module
2) Provision `gke-cluster` bound to that network
3) Provision `postgres` in the same VPC (private IP)
4) Deploy the API into the newly created cluster
5) Inject DB creds via the resource binding

## Test
- `/health`, `/db-ping`
- `POST /migrate`
- `POST /notes` `{ "title": "hello" }`
- `GET /notes`

## Notes
- For production, use a separate env and optionally different module vars (tiers, node sizes).
- Consider enabling SSL to DB (`DB_SSL=true`) and set up workload identity for drivers.
