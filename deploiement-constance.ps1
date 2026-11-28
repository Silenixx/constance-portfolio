# Met Portfolio de Constance en ligne : envoie constance-portfolio/ vers /var/www/constance-portfolio, puis lance deploy.sh.
# Tout se fait dans sync-site.ps1 (à la racine du hub), d'après deploiement.json : adresses,
# dossiers jamais envoyés (data = les données du VPS), .env du premier envoi.
#
#   .\deploiement-constance.ps1            vérifie les DNS, envoie, construit et démarre
#   .\deploiement-constance.ps1 -CopyOnly  envoie seulement (rien ne démarre)
#   .\deploiement-constance.ps1 -Force     déploie même si l'adresse principale ne pointe pas encore sur le VPS
#   .\deploiement-constance.ps1 -Essai     montre ce qui serait fait, sans rien envoyer
param([switch]$CopyOnly, [switch]$Force, [switch]$Essai, [string]$SshHost = "vps")
& (Join-Path (Split-Path $PSScriptRoot -Parent) "sync-site.ps1") -Project constance-portfolio @PSBoundParameters
exit $LASTEXITCODE
