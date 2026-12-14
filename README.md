# Projet SkillNest
## Contexte du projet 

SkillNest souhaite lancer sa plateforme de cours en ligne, gratuits ou payants (Développement Web, Data, Design, Marketing, Langues…). 

Le Product Owner veut d'abord une base de données fiable pour ranger le catalogue : chaque cours appartient à une seule catégorie, et une catégorie regroupe plusieurs cours. Votre mission est de créer cette base dans un conteneur MySQL lancé avec Docker, de la remplir, puis d'écrire les requêtes SQL dont l'équipe a besoin. 

Que du Commande Line. 

## Workflow et Git/GitHub 

main : version finale à rendre 

develop : regroupes les branches terminés

feature/schema : Docker Readme.md et schema.sql

feature/data seed.sql , crud.sql

feature/queries : queries.sql (consultation et statistiques)

## Les acquis :

Image : Le modèle de
MySQL, téléchargé
une seule fois 8.4 

Conteneur : MySQL qui tourne,
créé à partir de
l’image.(ma-base)

Port : La porte entre votre
PC et le conteneur.

Volume : Le dossier où MySQL
garde vos tables et
vos lignes.

Avantage
Rien à installer pour MySQL : une seule commande le crée, une autre le supprime. Et tout le monde a
exactement la même version.

### 1.Vérification de la virtualisation :
![alt text](/images/image.png)

### 2.Installer WSL
![alt text](/images/image2.png)

### 3.4 Installer et lancer Docker desktop 
![alt text](/images/image3.png)

### 5-6.Création de mon conteneur Mysql et verifier que le conteneur tourne

docker run -d --name skillnest-db -p 3306:3306 -e MYSQL_ROOT_PASSWORD=root123 -e MYSQL_DATABASE=ecole -v ma-base-data:/var/lib/mysql mysql:8.4

La commande, expliquée
docker run -d lancer en arrière-plan--name ma-base-p 3306:3306
nom du conteneur
port PC : port MySQL-e MYSQL_ROOT_PASSWORD=root123-e MYSQL_DATABASE=ecole
mot de passe de root
base créée au démarrage-v ma-base-data:/var/lib/mysql
mysql:8.4
où garder les données
l’image à utiliser

docker ps

### 7.Entrer dans Mysql et taper du sql 
docker exec -it ma-base mysql -u root -p