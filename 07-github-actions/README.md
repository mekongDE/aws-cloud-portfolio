# 07 – GitHub Actions für Terraform

Ein Workflow prüft bei jedem Push auf `main` und bei jedem Pull Request, ob der Terraform-Code der Projekte 03 bis 05 sauber formatiert und gültig ist.

## Was geprüft wird

- `terraform fmt -check -recursive` über das gesamte Repo
- `terraform init -backend=false` und `terraform validate` für `03-terraform-basics`, `04-terraform-iam` und `05-terraform-vpc` (Matrix, parallel)

Der Workflow liegt unter [`.github/workflows/terraform.yml`](../.github/workflows/terraform.yml).

## Ergebnis

Erster Lauf, alles grün:

![Erfolgreicher Lauf](screenshots/01-actions-green.png)

## Fehlerfall

Eine falsch eingerückte Zeile in `05-terraform-vpc/variables.tf` lässt den `fmt`-Job fehlschlagen (Exit-Code 3 von `terraform fmt -check`). Die `validate`-Jobs bleiben grün, weil der Code gültig ist und nur die Formatierung nicht stimmt.

![fmt schlägt fehl](screenshots/02-actions-fmt-failed.png)

Nach `terraform fmt -recursive` und einem neuen Commit läuft die Pipeline wieder durch:

![Nach dem Fix](screenshots/03-actions-fixed.png)

## Sicherheit

- Keine Secrets und keine AWS-Zugangsdaten im Workflow
- `permissions: contents: read` (Minimalrechte)
- `.terraform.lock.hcl` im Repo, damit `terraform init` die Provider per Hash prüft
- `-backend=false`: es wird nichts deployt, nur geprüft

## Gelernt

- Aufbau eines Workflows (Trigger, Jobs, Steps)
- Matrix-Strategie für mehrere Verzeichnisse
- Pipeline als Qualitätsschranke vor `main`
- Direkt auf `main` zu committen umgeht diese Schranke. Besser sind Branch und Pull Request mit Statusprüfung.