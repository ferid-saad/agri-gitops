# Usage (PowerShell), depuis le dossier agri-gitops\k8s :
#   .\set-image-tags.ps1
# Lit le dernier commit de develop de chaque dépôt, vérifie que l'image
# correspondante existe dans GHCR, puis écrit le tag dans kustomization.yaml.
$projet = (Resolve-Path (Join-Path $PSScriptRoot "..\..")).Path
$depots = @("agri-auth-service", "agri-irrigation-service", "agri-reporting-service", "agri-frontend")
$fichier = Join-Path $PSScriptRoot "kustomization.yaml"
$contenu = [System.IO.File]::ReadAllText($fichier)

foreach ($depot in $depots) {
  git -C (Join-Path $projet $depot) fetch --quiet
  $sha = (git -C (Join-Path $projet $depot) rev-parse origin/develop).Trim()
  $image = "ghcr.io/ferid-saad/${depot}:${sha}"
  docker manifest inspect $image *> $null
  if ($LASTEXITCODE -ne 0) {
    Write-Host "ABSENTE : $image (CI non terminée ou image non publique ?)" -ForegroundColor Red
    continue
  }
  $motif = "(?s)(name: ghcr\.io/ferid-saad/$depot\s+newTag: )\S+"
  $contenu = [regex]::Replace($contenu, $motif, "`${1}$sha")
  Write-Host "OK : $image" -ForegroundColor Green
}

[System.IO.File]::WriteAllText($fichier, $contenu)
