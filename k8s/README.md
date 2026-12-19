# Manifests Kubernetes : AgriIrrigation (namespace agri-semestre)

Déploiement de l'application sur k3s : PostgreSQL, auth-service,
irrigation-service, reporting-service et frontend.

| Fichier | Rôle |
|---|---|
| 00-namespace.yaml | Namespace `agri-semestre` |
| 10-configmap.yaml | Configuration non sensible + script d'initialisation des bases |
| 11-secret.yaml | Mot de passe de la base et clé JWT (valeurs de démonstration) |
| 20-postgres.yaml | PostgreSQL en StatefulSet, volume `local-path` de 1 Gi |
| 30 à 32 | Services et Deployments des trois microservices (2 réplicas, sondes /health) |
| 33-frontend.yaml | Nginx (page web et redirection /api vers les services) |
| 40-ingress.yaml | Ingress Traefik, hôte `agri-semestre.local`, vers le frontend |
| kustomization.yaml | Assemble les fichiers et fixe les tags d'images |
| set-image-tags.ps1 | Met à jour les tags d'images avec les derniers commits de `develop` |

## Déploiement manuel

    kubectl apply -k k8s/
    kubectl -n agri-semestre get pods

## Accès

Ajouter au fichier hosts de Windows : `192.168.56.10  agri-semestre.local`
puis ouvrir http://agri-semestre.local
