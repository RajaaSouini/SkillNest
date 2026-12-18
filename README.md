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


• CHAR(n) — Longueur fixe : réserve toujours exactement n caractères 
• VARCHAR(n) — Longueur variable bornée : ne stocke que les caractères saisis 
• TEXT — Texte long / sans limite fixe : conçu pour de grands blocs de texte (descriptions longues, articles, commentaires).

En SQL, une contrainte (constraint) est une règle appliquée à une ou plusieurs colonnes d'une table pour garantir la fiabilité, la cohérence et l'intégrité des données. Si une requête (INSERT, UPDATE, DELETE) enfreint cette règle, la base de données bloque l'opération et renvoie une erreur.

Les principales contraintes SQL

• NOT NULL : interdit les valeurs vides (NULL) dans une colonne.
• UNIQUE : empêche les doublons dans une colonne ou un groupe de colonnes.
• PRIMARY KEY : identifie chaque ligne de façon unique ; elle combine automatiquement NOT NULL et UNIQUE (une seule par table).
• FOREIGN KEY : relie une colonne à la clé primaire d'une autre table pour garder l'intégrité référentielle (avec des comportements comme ON DELETE ou ON UPDATE).
• CHECK : impose une condition logique que les données doivent respecter (par exemple, un prix ou une durée supérieur à 0).
• DEFAULT : fixe une valeur par défaut quand aucune valeur n'est fournie lors de l'insertion.


• COUNT() : compte le nombre de lignes. COUNT(*) compte toutes les lignes (y compris NULL), tandis que COUNT(colonne) ignore les NULL.
• SUM() : additionne les valeurs d'une colonne numérique (ignore les NULL).
• AVG() : calcule la moyenne d'une colonne numérique (ignore les NULL).
• MIN() : retourne la plus petite valeur (nombres, dates ou chaînes) et ignore les NULL.
• MAX() : retourne la plus grande valeur et ignore les NULL.

Les commandes :
DDL : create , alter , drop
DML : Insert , update , delete
DQL : Select , where , order by , group by 
DCL : Permissions(privileges)
CRUD : create , read , update , delete

-- Supprime uniquement les cours en brouillon
DELETE FROM courses WHERE statut = 'brouillon';

-- Vide toute la table courses et remet l'ID à 1 (la table existe toujours)
TRUNCATE TABLE courses;

-- Supprime complètement la table courses de la base de données
DROP TABLE courses;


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

![alt text](images/img.png)

### Commandes

Get-Content schema.sql -Encoding UTF8 | docker exec -i skillnest-db mysql -u root -proot123 --default-character-set=utf8mb4


Get-Content seed.sql -Encoding UTF8 | docker exec -i skillnest-db mysql -u root -proot123 --default-character-set=utf8mb4

Get-Content crud.sql -Encoding UTF8 | docker exec -i skillnest-db mysql -u root -proot123 --default-character-set=utf8mb4

Get-Content queries.sql -Encoding UTF8 | docker exec -i skillnest-db mysql -u root -proot123 --default-character-set=utf8mb4


docker exec -it skillnest-db mysql -u root -p --default-character-set=utf8mb4

## using describe and show 
![alt text](/images/img6.png)
![alt text](/images/img7.png)
![alt text](/images/img8.png)
![alt text](/images/img9.png)    

## Bonus (Création d'une autre table apprenants)

Diagramme ERD 
![alt text](/images/bon.png)

Les jointures 

• INNER JOIN : seulement les correspondances.
• LEFT JOIN : tout à gauche + correspondances à droite.
• RIGHT JOIN : tout à droite + correspondances à gauche.
• FULL JOIN : tout des deux côtés.
• CROSS JOIN : toutes les combinaisons.
• SELF JOIN : la table avec elle-même.

![alt text](/images/toutes_les_jointures_sql_avec_code.png)
![alt text](/images/inner.png)
![alt text](/images/left.png)
![alt text](/images/right.png)
![alt text](/images/union.png)
![alt text](/images/exclusif.png)
![alt text](/images/fullExclusif.png)
![alt text](/images/cross.png)



1. Les jointures internes (classiques)
• INNER JOIN 

2. Les jointures externes (OUTER JOIN)

Elles conservent toutes les lignes d'au moins une table, même sans correspondance :
• LEFT (OUTER) JOIN 
• RIGHT (OUTER) JOIN 
• FULL (OUTER) JOIN

3. Les jointures spéciales (moins courantes)

• CROSS JOIN 
• SELF JOIN

![alt text](/images/img11.png)
![alt text](/images/img12.png)
![alt text](/images/img13.png)
![alt text](/images/img14.png)
![alt text](/images/img15.png)
![alt text](/images/img16.png)
![alt text](/images/img16.png)
![alt text](/images/img17.png)
![alt text](/images/img18.png)
![alt text](/images/img19.png)
![alt text](/images/img20.png)

commandes php 
docker run -d --name test-php -p 8000:80 -v "${PWD}/src:/var/www/html" php:8.4-apache

install mysqli 
une extension PHP qui sert de pont entre ton code PHP et une base de données MySQL
docker exec test-php docker-php-ext-install mysqli

redemarrer php 
docker restart test-php

### Explication des commandes de ce brief 

1. docker --version => affiche la version installe de docker 
2. docker ps => liste les conteneurs actuellement en cours d'execution
3. docker pull mysql:8.4 => docker pull sert à telecharger une image , mysql:8.4  le nom et la version de l'image 

4. docker run --name skillnest-db -e MYSQL_ROOT_PASSWORD=root -p 3306:3306 -v skillnest_data:/var/lib/mysql -d mysql:8.4 => 

docker run => cree un nouveau conteneur à partir de la dernnière image ecrite en commande et le démarre
 --name skillnest-db => donner un nom au conteneur pour l utiliser aux autre commandes
-e MYSQL_ROOT_PASSWORD=root => choisi le mot de passe de l utilisateur 
 -p 3306:3306 => relie le port 3306 du pc au port 3306 du conteneur 
-v skillnest_data:/var/lib/mysql => range les données de mysql dans le volume skillnest_data pour ne pas les perdres 
-d => lance le conteneur en arriere plan 
mysql:8.4 => l'image utilisé 

5. docker exec -it skillnest-db mysql -u root -p --default-character-set=utf8mb4 => on ouvre le client mysql qui se trouve dans le conteneur 
docker exec => lance une commande à l'intérieur du conteneur qui tourne 
-it => Mode interactif : vous pouvez taper et lire les réponses.
mysql -u root -p => Ouvre le client mysql avec l'utilisateur root et demande le mot de passe.
--default-character-set=utf8mb4 => Affiche correctement les accents (é, è, à…) et l'arabe.

6. exit 
sortir de mysql dans le terminal 

7. Get-Content demo.sql -Encoding UTF8 | docker exec -i skillnest-db mysql -u root -proot --default-character-set=utf8mb4 => Commande de powershell

Get-Content demo.sql -Encoding UTF8  => lire le fichier demo.sql et force l'encodage 
| =>  envoie le contenu lu à la commande suivante.
docker exec -i skillnest-db => exécute une action dans le conteneur en gardant l'entrée ouverte (-i)
mysql -u root -proot  => connecte le client MySQL en root
--default-character-set=utf8mb4 =>  assure la bonne gestion des caractères UTF-8 dans MySQL

8. docker exec -i skillnest-db mysql -u root -proot --default-character-set=utf8mb4 < schema.sql => Commande de gitbash 

< schema.sql => redirige le contenu de schema.sql comme entrée de la commande. (Attention : l'opérateur < ne fonctionne pas dans PowerShell, qui utilise Get-Content ... | vu précédemment).

9. docker ps -a => voir tout les conteneurs meme arreter
10. docker stop skillnest-db · docker start skillnest-db => arreter ou relancer le conteneur 

### Explication sql 

SELECT * FROM nomTable => affiché tout le tableau 
select titre, formateur from nomTable => afficher juste les deux colonnes titre et formateur 
select * from nomTable where id = 2 => chercher avec une condition 

insert into table() values() => pour faire l insertion des données 

create database nomDatabase => creer une database
create table nomTable() => pour creer une table

if not exists => on peut ajouter ça pour savoir s il n existe pas 
drop => supprimer table ou database 

alter table nomTable => faire une modification sur la table 

... add column nom column .. => ajouter une colonne 
... modify column => modifier colonne 
... rename column => rennomer une collone 
... drop column => supprimer column 
... add constraint => ajouter contraintes à une colonnes 

### php documentation 

1. mysqli et PDO sont deux façons de parler à une base de données MySQL depuis PHP

a. Les bases de données supportées

mysqli : MySQL et MariaDB uniquement.
PDO : MySQL, PostgreSQL, SQLite, SQL Server, Oracle, etc.

b. La syntaxe

mysqli : deux styles possibles, procédural (mysqli_query($conn, ...), celui que tu utilises) ou objet ($conn->query(...)).
PDO : style objet uniquement ($pdo->query(...)).

c. Les requêtes préparées

mysqli : uniquement avec ?, et il faut préciser le type de chaque valeur ("sii").
PDO : avec ? ou avec des noms (:nom), et pas de types à préciser.

2. constante en php : Deux méthodes
define("SITE", "SkillNest");
const TVA = 0.2; 


