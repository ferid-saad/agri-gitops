# Usage (PowerShell) : .\check-images.ps1
# Vérifie que les versions d'images de ce dossier existent bien sur Docker Hub.
$images = @(
  @{ depot = "prom/prometheus";     tag = "v3.13.3" },
  @{ depot = "prom/node-exporter";  tag = "v1.10.2" },
  @{ depot = "grafana/grafana";     tag = "13.3.2"  }
)
foreach ($i in $images) {
  $url = "https://hub.docker.com/v2/repositories/$($i.depot)/tags/$($i.tag)"
  try {
    $r = Invoke-RestMethod -Uri $url -ErrorAction Stop
    Write-Host "OK      : $($i.depot):$($i.tag)" -ForegroundColor Green
  } catch {
    Write-Host "ABSENTE : $($i.depot):$($i.tag)  -> choisir une autre version sur Docker Hub" -ForegroundColor Red
  }
}
