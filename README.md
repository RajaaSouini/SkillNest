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


docker run -d --name skillnest-pma --link ski
llnest-db:db -p 8080:80 phpmyadmin/phpmyadmin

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

## ERD CODE 
```
Enum niveau_cours {
  debutant
  intermediaire
  avance
}

Enum langue_liste {
  fr
  ar
  en
}

Enum statut_cours {
  brouillon
  publie
}

Table categories {
  id integer [pk, increment]
  nom varchar(100) [not null, unique]
  description text [null]
  date_creation date [not null, default: `(CURRENT_DATE)`]
}

Table courses {
  id integer [pk, increment]
  titre varchar(150) [not null]
  description varchar(255) [not null]
  formateur varchar(100) [not null]
  niveau niveau_cours [not null]
  langue langue_liste [not null, default: 'fr']
  duree integer [not null, check: `duree > 0`, note: 'En heures']
  categorie_id integer [not null]
  prix decimal(10,2) [not null, default: 0.00, check: `prix >= 0`, note: 'En DH']
  note decimal(2,1) [null, check: `note >= 0 AND note <= 5`]
  nombre_inscrits integer [not null, default: 0, check: `nombre_inscrits >= 0`]
  statut statut_cours [not null, default: 'brouillon']
  date_publication date [null]
}

Ref: courses.categorie_id > categories.id [delete: restrict, update: cascade]
```

### Commandes

Get-Content schema.sql -Encoding UTF8 | docker exec -i skillnest-db mysql -u root -proot123 --default-character-set=utf8mb4


Get-Content seed.sql -Encoding UTF8 | docker exec -i skillnest-db mysql -u root -proot123 --default-character-set=utf8mb4


docker exec -it skillnest-db mysql -u root -p --default-character-set=utf8mb4

