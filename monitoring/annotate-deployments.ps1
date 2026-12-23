# Usage (PowerShell), depuis la racine du dépôt agri-gitops :
#   .\monitoring\annotate-deployments.ps1
# Ajoute les annotations prometheus.io/* aux pods des trois microservices.
foreach ($f in "30-auth-service", "31-irrigation-service", "32-reporting-service") {
  $chemin = "k8s\$f.yaml"
  $texte = [System.IO.File]::ReadAllText((Resolve-Path $chemin))
  if ($texte -match "prometheus.io/scrape") { Write-Host "déjà fait : $f"; continue }
  $motif = "(?m)(^  template:\r?\n    metadata:\r?\n)"
  $ajout = "`$1      annotations:`n        prometheus.io/scrape: `"true`"`n        prometheus.io/path: /metrics`n"
  $nouveau = [regex]::Replace($texte, $motif, $ajout)
  if ($nouveau -eq $texte) { Write-Host "MOTIF INTROUVABLE : $f" -ForegroundColor Red; continue }
  [System.IO.File]::WriteAllText((Resolve-Path $chemin), $nouveau)
  Write-Host "annoté : $f" -ForegroundColor Green
}
