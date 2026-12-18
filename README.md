# Delivery Service

## Présentation du projet

Delivery Service est un projet de gestion de livraisons développé avec MySQL.

L'objectif est de concevoir une base de données permettant de gérer les livreurs, d'enregistrer les livraisons, de rechercher des commandes et de consulter des statistiques sur l'activité du service.

## Technologies utilisées

- MySQL
- SQL
- dbdiagram.io (conception de l'ERD)
- Git & GitHub

## Structure de la base de données

La base de données delivery_service contient deux tables principales :

### 1. couriers

Cette table stocke les informations des livreurs :

- id : identifiant unique du livreur (Primary Key).
- name : nom complet du livreur.
- phone : numéro de téléphone.
- vehicle_type : type de véhicule (motorcycle ou car).
- description : informations complémentaires.

### 2. deliveries

Cette table stocke les informations des livraisons :

- id : identifiant unique de la livraison (Primary Key).
- 
order_reference : référence de la commande.
- description : description du contenu.
- amount : montant de la commande en DH.
- status : état de la livraison (pending ou delivered).
- delivery_date : date de livraison.
- courier_id : identifiant du livreur (Foreign Key).

### Relation entre les tables

Un livreur peut effectuer plusieurs livraisons, tandis qu'une livraison est associée à un seul livreur.

Relation : One-to-Many (1\:N).

## Fonctionnalités

- Gestion des livreurs.
- Enregistrement des livraisons.
- Modification et suppression des données.
- Recherche et filtrage des livraisons.
- Calcul des statistiques.
