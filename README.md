# 🚒 SDIS Web – Application de gestion pour le Service Départemental d'Incendie et de Secours du Calvados

SDIS Web est une application complète développée en **Java EE** destinée à la gestion des ressources humaines, matérielles et des interventions du SDIS du Calvados.

## 🚀 Fonctionnalités principales

- 👨‍🚒 Gestion des pompiers : fiches individuelles, grades, fonctions, historique d’interventions  
- 🏢 Suivi des casernes et du personnel affecté  
- 🚒 Gestion du parc de véhicules : inventaire, maintenance, historique  
- 📋 Enregistrement et suivi des interventions avec détails temporels  
- 📊 Tableau de bord statistique pour les décideurs  
- 🔐 Système d’authentification avec gestion fine des droits d’accès

## 🛠️ Technologies utilisées

| Élément          | Technologie                |
|------------------|----------------------------|
| Frontend         | JSP, HTML, CSS, JavaScript |
| Backend          | Java EE 10 (Servlets, DAO) |
| Base de données  | MariaDB                    |

## 🧩 Architecture technique

- Architecture MVC rigoureuse pour une séparation claire des responsabilités  
- Système DAO (Data Access Object) pour une gestion optimisée des accès aux données  
- Optimisation des requêtes SQL pour maintenir de bonnes performances malgré les relations complexes entre entités  

## ⚙️ Installation

### Prérequis

- JDK 17 ou supérieur  
- Serveur d’application compatible Java EE (ex. Apache Tomcat)  
- MariaDB  

### Étapes d’installation

1. Cloner le dépôt : git clone https://github.com/BocquetMa/sdisweb.git
2. Configurer la base de données MariaDB et mettre à jour les paramètres de connexion dans le fichier de configuration.
3. Déployer l’application sur votre serveur Java EE.
4. Accéder à l’application via le navigateur.

📸 Aperçus du projet
- Liste des pompiers
- Gestion des véhicules
- Suivi des interventions
- Tableau de bord statistique

🎯 Défis rencontrés et solutions
Interface utilisateur : Concilier richesse fonctionnelle et ergonomie → architecture MVC et navigation claire

Gestion des relations complexes : Interventions impliquant plusieurs pompiers et véhicules → mise en place d’un système DAO performant

Optimisation des performances : Requêtes SQL optimisées pour ne pas dégrader la réactivité

Licence
Projet réalisé dans un cadre pédagogique.
Bocquet Mathéo

Pour toute question, n'hésitez pas :
matheo.bocquet@outlook.fr
https://bocquetma.github.io/portfolio/html/projet/sdisweb.html
