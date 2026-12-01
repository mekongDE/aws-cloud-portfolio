# AWS Portfolio – Schritt 1: LocalStack und S3

## Ziel
Ich habe LocalStack lokal gestartet und einen S3-Bucket erstellt.

## Was ich gemacht habe
- Docker geprüft
- LocalStack mit Docker gestartet
- AWS CLI auf LocalStack umgeleitet
- S3-Bucket erstellt
- Testdatei hochgeladen
- Upload überprüft

## Befehle
```powershell
docker run --rm -it -p 4566:4566 localstack/localstack
aws s3 mb s3://mein-erster-localstack-bucket
aws s3 ls
aws s3 cp testdatei.txt s3://mein-erster-localstack-bucket/
aws s3 ls s3://mein-erster-localstack-bucket
```

## Ergebnis
Der Bucket und die Testdatei sind in der lokalen LocalStack-Umgebung vorhanden.

## Screenshots
![Docker-Version](01-docker-version.png)
![LocalStack läuft](02-localstack-ready.png)
![S3-Bucket und Upload](03-s3-bucket-upload.png)

## Hinweis
LocalStack ist eine lokale AWS-Emulation, kein echter AWS-Produktionsbetrieb.
 Beim ersten Start brach LocalStack mit Exit-Code 55 („License activation failed“) ab. Ursache: Seit 2026 braucht LocalStack einen Auth-Token. Lösung: Ich habe einen kostenlosen Hobby-Account angelegt und den Token als Umgebungsvariable gesetzt. Er ist nicht im Repository gespeichert.
