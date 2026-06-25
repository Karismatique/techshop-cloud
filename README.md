# 🛒 TechShop

Bienvenue sur le dépôt officiel du projet **TechShop**. Ce projet, développé dans le cadre d'un cursus Master 2

## 🚀 Stack Technique

| Composant | Technologie |
| --- | --- |
| **Frontend** | Next.js, React, TypeScript |
| **Backend** | Node.js |
| **Orchestration** | Azure Kubernetes Service (AKS) |
| **Conteneurisation** | Docker |
| **Base de données / Cache** | Redis |
| **Infrastructure** |  Helm, Azure ACR |

## 🏗️ Architecture du Projet

```text
techshop-cloud/
├── backend/            # API Node.js
├── frontend/           # Application Next.js
├── kubernetes/         # Manifestes YAML (Deployments, Services, Ingress)
├── azure-function/     # Traitements asynchrones / Cloud Functions
├── data-factory/       # Pipelines de données
└── scripts/            # Scripts de déploiement et utilitaires

```

## 🛠️ Déploiement

Ce projet est conçu pour être déployé sur Azure. Voici les étapes clés :

1. **Build & Push :** Les images Docker sont construites localement et poussées vers l'Azure Container Registry (ACR).
2. **Configuration AKS :** Le cluster AKS est attaché à l'ACR pour l'extraction des images.
3. **Orchestration :** Les manifestes Kubernetes (`/kubernetes`) appliquent les configurations au cluster (Deployments, ConfigMaps, Secrets, Ingress).

### Lancer le déploiement

Depuis la racine du projet :

```bash
# Appliquer les configurations
kubectl apply -f ./kubernetes/

# Vérifier le statut des pods
kubectl get pods -n production

```

## 📈 Fonctionnalités principales

* **Microservices :** Séparation claire entre le frontend et le backend.
* **Scalabilité :** Utilisation de Kubernetes pour la gestion de la charge.
* **Performance :** Caching optimisé via Redis.
* **Sécurité :** Gestion des secrets via Kubernetes Secrets et accès réseau contrôlé.

---

*Ce projet démontre les compétences en architecture Cloud, en orchestration de conteneurs et en automatisation du cycle de vie logiciel (CI/CD).*

Accés au projet : http://68.221.217.53:3000

---
