# demo-infra

Celowo zepsuta infrastruktura AWS, na której pokazuję [tf-audit-agent](https://github.com/Laguniarz/tf-audit-agent).

> **Nigdy nie uruchamiaj tu `terraform apply`.** To repo istnieje tylko po to, żeby agent je audytował
> przez `terraform plan`. Agent nie ma uprawnień do zmian w AWS, a poprawki proponuje jako szkic PR.

## Co jest zepsute (spoiler dla ludzi, agent tego nie widzi)

| plik | problem | rodzaj |
| --- | --- | --- |
| storage.tf | bucket z eksportem danych klientów bez blokady dostępu publicznego, bez szyfrowania | bezpieczeństwo |
| storage.tf | niepodpięty dysk io1 500 GB z 3000 IOPS | koszt |
| network.tf | SSH i Postgres otwarte na cały internet | bezpieczeństwo |
| compute.tf | m5.4xlarge dla środowiska dev używanego przez 2 osoby | koszt |
| compute.tf | gp2 zamiast tańszego gp3 | koszt |
| compute.tf | baza publiczna, nieszyfrowana, hasło w kodzie, za duża klasa instancji | bezpieczeństwo i koszt |
| iam.tf | użytkownik backupu z uprawnieniem `*:*` | bezpieczeństwo |

## Audyt w GitHub Actions

`.github/workflows/tfaudit.yml`: przy każdym PR zmieniającym Terraform agent zostawia komentarz-recenzję,
a w każdy poniedziałek o 7:00 otwiera szkic PR z poprawkami. Wymaga zmiennej `TFAUDIT_ROLE_ARN`
(rola OIDC tylko do odczytu, patrz `deploy/github-oidc` w tf-audit-agent) i sekretu `ANTHROPIC_API_KEY`.
