#  Projet Validation - Cloud Computing

Polytech Dijon - 4A SQR

##  Objectif


*  création d’une infrastructure avec Terraform
*  définition de ressources Kubernetes en YAML


##  Partie 1 : Infrastructure avec Terraform

L’infrastructure est décrite en **Infrastructure as Code (IaC)** à l’aide de Terraform et du provider Scaleway.

###  Ressources déployées

* Registre de conteneurs
* Cluster Kubernetes avec 3 nœuds
* Base de données
* Bucket de stockage
* LoadBalancer
* Entrée DNS (`validation.kiowy.net`)



###  Commandes utilisées

```bash
terraform fmt
terraform validate
terraform plan
```

Le résultat de `terraform plan` est inclus dans le readme du dossier Foundation.

---

##  Partie 2 : Kubernetes

Les ressources Kubernetes sont définies en YAML.

###  Organisation

```
kubernetes/
├── namespace.yaml
├── configmap.yaml
├── deployment.yaml
├── service.yaml
```

---

##  Remarques 

Aucune image de conteneur personnalisée n’a été créée dans ce projet.
En effet, le sujet m'impose explicitement l’utilisation de l’image nginx:latest.

De plus, aucune fonctionnalité supplémentaire n’ayant été ajoutée, il n’était pas nécessaire de construire ou de reconditionner une image Docker spécifique.

## Commandes pour le Déploiement 

```bash
kubectl apply -f namespace.yaml
kubectl apply -f configmap.yaml
kubectl apply -f deployment.yaml
kubectl apply -f service.yaml
```


##  Auteur

* Prénom : `Anas OUADID`
* Formation : Polytech Dijon - 4A SQR

---
