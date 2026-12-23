# Supervision : Prometheus et Grafana (namespace monitoring)

| Fichier | Rôle |
|---|---|
| 00-namespace.yaml | Namespace `monitoring` |
| 10-prometheus-rbac.yaml | Droits de lecture de Prometheus (nœuds, pods, services) |
| 11-prometheus-config.yaml | Cibles : Prometheus, cAdvisor, node-exporter, microservices |
| 12-prometheus.yaml | Prometheus (rétention 12 h, sans volume) |
| 20-node-exporter.yaml | Un pod par machine (processeur, mémoire, disque) |
| 30-grafana-secret.yaml | Mot de passe administrateur (valeur de démonstration) |
| 31-grafana-config.yaml | Source de données et tableau de bord « AgriIrrigation - supervision » |
| 32-grafana.yaml | Grafana, volume `local-path` de 512 Mi |
| 40-grafana-ingress.yaml | Accès par Traefik : `grafana-semestre.local` |
| check-images.ps1 | Vérifie l'existence des versions d'images sur Docker Hub |
| annotate-deployments.ps1 | Annote les pods des microservices (`prometheus.io/scrape`) |

Déployé par ArgoCD (`argocd/monitoring-application.yaml`).
