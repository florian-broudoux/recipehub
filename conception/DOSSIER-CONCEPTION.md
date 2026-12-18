# Dossier de conception — RecipeHub

> « Nous voulons créer RecipeHub, un site où chacun peut partager ses recettes de cuisine. Pour publier, il faut un compte : on choisit un pseudo, on donne son adresse email et un mot de passe. Deux personnes ne peuvent pas avoir le même pseudo, ni le même email. La plupart des inscrits sont de simples membres, mais quelques administrateurs modèrent le site. On veut savoir quand chaque compte a été créé.

> Chaque recette est publiée par un membre. Elle a un titre, une courte description, les instructions de préparation, un temps de préparation en minutes, un nombre de portions et une difficulté (facile, moyen ou difficile). On peut ajouter une photo, mais ce n'est pas obligatoire, pas plus que la description. On garde la date de publication.

> Les recettes sont rangées dans des catégories : entrées, plats, desserts, boissons… Une recette n'est que dans une seule catégorie. Chaque catégorie a un nom, différent des autres, et éventuellement une petite description.

> Une recette contient des ingrédients, au moins un. Pour chacun, on indique la quantité et l'unité : 200 g de farine, 3 œufs, 1 pincée de sel… Parfois, il n'y a pas de quantité (« sel, poivre »). Les ingrédients forment un catalogue commun : la farine est la même dans toutes les recettes, pour pouvoir chercher toutes les recettes au chocolat.

> Les membres peuvent mettre des recettes en favoris pour les retrouver facilement ; dans leur liste, les derniers favoris ajoutés apparaissent en premier. Ils peuvent aussi noter une recette de 1 à 5 étoiles, avec un commentaire s'ils le souhaitent. On ne note une recette qu'une seule fois (mais on peut changer sa note), et on veut savoir quand la note a été donnée. Enfin, on veut afficher la note moyenne de chaque recette et le nombre de recettes de chaque catégorie. »

## 1. Règles de gestion

- RG1: Un utilisateur a un pseudo, un email et un mot de passe. Deux utilisateurs ne peuvent avoir ni le même pseudo, ni le même email.
- RG2: Un utilisateur a un rôle : membre ou administrateur
- RG3: La date de création du compte d'un utilisateur est conservée
- RG4: Une recette est publiée par un membre. Un membre peut publier zéro, une ou plusieurs recettes.
- RG5: Une recette a un titre, des instructions, un temps de préparation en minutes, un nombre de portions et une difficulté (facile, moyen ou difficile). Sa description et sa photo sont facultatives. Sa date de publication est conservée.
- RG6: Une recette est rangée dans une et une seule catégorie. Une catégorie peut regrouper zéro, une ou plusieurs recettes.
- RG7: Une catégorie a un nom, unique, et une description facultative.
- RG8: Une recette contient un ou plusieurs ingrédients. Un ingrédient peut figurer dans zéro, une ou plusieurs recettes.
- RG9: Un ingrédient a un nom, unique (catalogue commun).
- RG10: Pour chaque ingrédient d'une recette, on peut indiquer une quantité et une unité (toutes deux facultatives).
- RG11: Un utilisateur peut mettre en favori zéro, une ou plusieurs recettes. Une recette peut être en favori chez zéro, un ou plusieurs utilisateurs. Une même recette ne figure qu'une fois dans les favoris d'un utilisateur, et la date d'ajout est conservée.
- RG12: Un utilisateur peut noter zéro, une ou plusieurs recettes, mais une même recette une seule fois. Une recette peut être notée par zéro, un ou plusieurs utilisateurs. Une note va de 1 à 5, peut être accompagnée d'un commentaire, et sa date est conservée.

## 2. Dictionnaire de données

| Code          | Libellé                                   | Type             | Taille | Remarque                                                                         |
| ------------- | ----------------------------------------- | ---------------- | ------ | -------------------------------------------------------------------------------- |
| username      | Pseudo de l'utilisateur                   | Texte            | 50     | Obligatoire, unique                                                              |
| email         | Email de l'utilisateur                    | Texte            | 255    | Obligatoire, unique                                                              |
| password_hash | Mot de passe de l'utilisateur (haché)     | Texte            | 255    | Obligatoire, jamais stocké en clair                                              |
| role          | Rôle de l'utilisateur                     | Liste de valeurs | —      | Obligatoire : user (membre, par défaut) ou admin (administrateur)                |
| created_at    | Date de création du compte                | Date et heure    | —      | Obligatoire, renseignée automatiquement                                          |
| title         | Titre de la recette                       | Texte            | 150    | Obligatoire                                                                      |
| description   | Description de la recette                 | Texte            | 500    | Facultative                                                                      |
| instructions  | Instructions de préparation               | Texte long       | —      | Obligatoire                                                                      |
| prep_time     | Temps de préparation                      | Entier           | —      | En minutes, obligatoire                                                          |
| servings      | Nombre de portions                        | Entier           | —      | Obligatoire                                                                      |
| difficulty    | Difficulté de la recette                  | Liste de valeurs | —      | Obligatoire : facile, moyen, difficile                                           |
| photo         | Photo de la recette                       | Texte            | 255    | Nom du fichier image, facultative                                                |
| created_at    | Date de publication de la recette         | Date et heure    | —      | Obligatoire, renseignée automatiquement                                          |
| name          | Nom de la catégorie                       | Texte            | 50     | Obligatoire, unique                                                              |
| description   | Description de la catégorie               | Texte            | 255    | Facultative                                                                      |
| name          | Nom de l'ingrédient                       | Texte            | 100    | Obligatoire, unique                                                              |
| quantity      | Quantité d'un ingrédient dans une recette | Décimal          | —      | Facultative · concerne une recette et un ingrédient                              |
| unit          | Unité de la quantité                      | Texte            | 20     | Facultative (g, ml, pincée…) · concerne une recette et un ingrédient             |
| created_at    | Date d'ajout en favori                    | Date et heure    | —      | Obligatoire, renseignée automatiquement · concerne un utilisateur et une recette |
| score         | Note donnée à une recette                 | Entier           | —      | Obligatoire, de 1 à 5 · concerne un utilisateur et une recette                   |
| comment       | Commentaire accompagnant la note          | Texte            | 500    | Facultatif · concerne un utilisateur et une recette                              |
| created_at    | Date de la note                           | Date et heure    | —      | Obligatoire, renseignée automatiquement · concerne un utilisateur et une recette |

### Données calculées :

- Nombre de notes d'une recette -> Compter les notes de la recette
- Note moyenne d'une recette -> Calculer la moyennes des notes de la recette
- Nombre de recettes d'une catégorie -> Compter les recettes de la catégorie

## 3. Modèle conceptuel (MCD)

![MCD de RecipeHub](./mcd-recipehub.png)

| Association      | Patte 1        | Patte 2          | Type | Données portées            |
| ---------------- | -------------- | ---------------- | ---- | -------------------------- | --- |
| publier          | USER (0,N)     | RECIPE (1,1)     | 1:N  | -                          |
| classer          | CATEGORY (0,N) | RECIPE (1,1)     | 1:N  | -                          |
| noter            | USER (0,N)     | RECIPE (0,N)     | N:M  | score, comment, created_at |
| mettre en favori | USER (0,N)     | RECIPE (0,N)     | N:M  | created_at                 |
| contenir         | RECIPE (1,N)   | INGREDIENT (0,N) | N:M  | quantity, unit             | ^   |

MLD de Looping :

USER\_ = (id VARCHAR(50), username VARCHAR(50), email VARCHAR(255), password_hash VARCHAR(255), role VARCHAR(50), created_at DATETIME);
CATEGORY = (id VARCHAR(50), name VARCHAR(50), description VARCHAR(255));
RECIPE = (id VARCHAR(50), title VARCHAR(150), description VARCHAR(500), instructions TEXT, prep_time INT, servings INT, difficulty VARCHAR(50), photo VARCHAR(255), created_at DATETIME, #id_1, #id_2);
INGREDIENT = (id VARCHAR(50), name VARCHAR(50));
contenir = (#id, #id_1, quantity DECIMAL(15,2), unit VARCHAR(20));
mettre_en_favori = (#id, #id_1, created_at DATETIME);
noter = (#id, #id_1, score INT, comment VARCHAR(500), created_at DATETIME);

Differences avec le MLD de Looping : Il faut renommer toutes les tables et les clés étrangères.

## 4. Modèle logique (MLD)

- users (id, username, email, password_hash, role, created_at)
- recipes (id, title, description, instructions, prep_time, servings, difficulty, photo, created_at, #user_id, #category_id)
- categories (id, name, description)
- ingredients (id, name)
- recipe_ingredients (#recipe_id, #ingredient_id, quantity, unit);
- favorites (#user_id, #recipe_id, created_at);
- ratings (#user_id, #recipe_id, score, comment, created_at);

### Users

| id  | username | email          | password_hash | role  | created_at       |
| --- | -------- | -------------- | ------------- | ----- | ---------------- |
| 1   | maxime   | maxime@mail.fr | …             | admin | 2026-08-12 09:30 |
| 2   | lea      | lea@mail.fr    | …             | user  | 2026-09-20 14:45 |
| 3   | nathan   | nathan@mail.fr | …             | user  | 2026-10-08 11:20 |

### Categories

| id  | name     | description                    |
| --- | -------- | ------------------------------ |
| 1   | Entrées  | Pour bien commencer le repas   |
| 2   | Plats    | Des recettes gourmandes        |
| 3   | Desserts | Pour finir le repas en douceur |

### Recipes

| id  | title                    | description | instructions | prep_time | servings | difficulty | photo      | created_at       | #category_id | #user_id |
| --- | ------------------------ | ----------- | ------------ | --------- | -------- | ---------- | ---------- | ---------------- | ------------ | -------- |
| 1   | Salade de chèvre chaud   | ...         | …            | 15        | 4        | facile     | salade.jpg | 2026-09-22 12:15 | 1            | 3        |
| 2   | Lasagnes à la bolognaise | ...         | …            | 45        | 6        | facile     | ...        | 2026-10-09 19:30 | 2            | 1        |
| 3   | Fondant au chocolat      | ...         | …            | 40        | 6        | moyen      | ...        | 2026-10-18 16:45 | 3            | 2        |

### Ingredients

| id  | name    |
| --- | ------- |
| 1   | Sucre   |
| 2   | Lait    |
| 3   | Farine  |
| 4   | Cacao   |
| 5   | Levure  |
| 6   | Vanille |

### Recipe_ingredients

| #recipe_id | #ingredient_id | quantity | unit |
| ---------- | -------------- | -------- | ---- |
| 1          | 1              | 150      | g    |
| 1          | 3              | 250      | g    |
| 2          | 2              | 200      | ml   |

### Favorites

| #user_id | #recipe_id | created_at       |
| -------- | ---------- | ---------------- |
| 1        | 3          | 2026-11-12 18:30 |
| 2        | 1          | 2026-11-13 12:15 |
| 3        | 4          | 2026-11-14 20:45 |

### Ratings

| #user_id | #recipe_id | score | comment                | created_at       |
| -------- | ---------- | ----- | ---------------------- | ---------------- |
| 1        | 2          | 5     | Délicieux, à refaire ! | 2026-11-12 19:00 |
| 2        | 3          | 4     | Très bonne recette     | 2026-11-13 13:20 |
| 3        | 1          | 2     | Un peu trop sucré      | 2026-11-14 21:00 |

## 5. Intégrité référentielle

| Clé étrangère                    | Table parente | À la suppression du parent | Justification                                                                                                         |
| -------------------------------- | ------------- | -------------------------- | --------------------------------------------------------------------------------------------------------------------- |
| recipes.category_id              | categories    | Refuser                    | Obligatoire (1:1), une recette doit toujours avoir une catégorie, et on ne veut pas supprimer les recettes en cascade |
| recipes.user_id                  | users         | Refuser ou cascade         | Obligatoire (1:1), refuser si on veut que les recettes restent publiées, cascade si on veut supprimer l'ensemble      |
| recipe_ingredients.recipe_id     | recipes       | Cascade                    | On peut supprimer les ingrédients si la recette est supprimée                                                         |
| recipe_ingredients.ingredient_id | ingredients   | Refuser                    | Il ne faut pas supprimer les ingredients à l'intérieur des recettes                                                   |
| favorites.user_id                | users         | Cascade                    | On peut supprimer les favoris si le compte est supprimé                                                               |
| favorites.recipe_id              | recipes       | Cascade                    | On peut supprimer des favoris si la recette est supprimé                                                              |
| ratings.user_id                  | users         | Cascade                    | On peut enlever les notes si le compte est supprimé                                                                   |
| ratings.recipe_id                | recipes       | Cascade                    | On peut enlever les notes si la recette est supprimé                                                                  |

## 6. Modèle physique (MPD)

### Users

| users         | Type MySQL        | NULL ? | Défaut            | Contraintes                 | Règle |
| ------------- | ----------------- | ------ | ----------------- | --------------------------- | ----- |
| id            | INT               | non    | automatique       | PRIMARY KEY, AUTO_INCREMENT | —     |
| username      | VARCHAR(50)       | non    |                   | UNIQUE                      | RG1   |
| email         | VARCHAR(255)      | non    |                   | UNIQUE                      | RG1   |
| password_hash | VARCHAR(255)      | non    |                   |                             | RG1   |
| role          | ENUM(user, admin) | non    | user              |                             | RG2   |
| created_at    | DATETIME          | non    | CURRENT_TIMESTAMP |                             | RG3   |

### Ingredients

| ingredients | Type MySQL   | NULL ? | Défaut      | Contraintes                 | Règle |
| ----------- | ------------ | ------ | ----------- | --------------------------- | ----- |
| id          | INT          | non    | automatique | PRIMARY KEY, AUTO_INCREMENT | —     |
| name        | VARCHAR(100) | non    |             | UNIQUE                      | RG9   |

### Categories

| categories  | Type MySQL   | NULL ? | Défaut      | Contraintes                 | Règle |
| ----------- | ------------ | ------ | ----------- | --------------------------- | ----- |
| id          | INT          | non    | automatique | PRIMARY KEY, AUTO_INCREMENT | —     |
| name        | VARCHAR(50)  | non    |             | UNIQUE                      | RG7   |
| description | VARCHAR(255) | oui    |             |                             | RG7   |

### Recipes

| recipes      | Type MySQL                           | NULL ? | Défaut            | Contraintes                   | Règle |
| ------------ | ------------------------------------ | ------ | ----------------- | ----------------------------- | ----- |
| id           | INT                                  | non    | automatique       | PRIMARY KEY, AUTO_INCREMENT   | —     |
| title        | VARCHAR(150)                         | non    |                   |                               | RG5   |
| description  | VARCHAR(500)                         | oui    |                   |                               | RG5   |
| instructions | TEXT                                 | non    |                   |                               | RG5   |
| prep_time    | INT                                  | non    |                   | en minutes                    | RG5   |
| servings     | INT                                  | non    | 4                 |                               | RG5   |
| difficulty   | ENUM('facile', 'moyen', 'difficile') | non    | 'facile'          |                               | RG5   |
| photo        | VARCHAR(255)                         | oui    |                   | nom du fichier de l'image     | RG5   |
| created_at   | DATETIME                             | non    | CURRENT_TIMESTAMP |                               | RG5   |
| user_id      | INT                                  | non    |                   | FOREIGN KEY -> users(id)      | RG4   |
| categoriy_id | INT                                  | non    |                   | FOREIGN KEY -> categories(id) | RG6   |

### Recipe_ingredients

| recipe_ingredients | Type MySQL   | NULL ? | Défaut | Contraintes                                 | Règle |
| ------------------ | ------------ | ------ | ------ | ------------------------------------------- | ----- |
| recipe_id          | INT          | non    |        | PRIMARY KEY, FOREIGN KEY -> recipes(id)     | RG8   |
| ingredient_id      | INT          | non    |        | PRIMARY KEY, FOREIGN KEY -> ingredients(id) | RG8   |
| quantity           | DECIMAL(8,2) | oui    |        |                                             | RG10  |
| unit               | VARCHAR(20)  | oui    |        |                                             | RG10  |

### Favorites

| favorites  | Type MySQL | NULL ? | Défaut            | Contraintes                             | Règle |
| ---------- | ---------- | ------ | ----------------- | --------------------------------------- | ----- |
| user_id    | INT        | non    |                   | PRIMARY KEY, FOREIGN KEY -> users(id)   | RG11  |
| recipe_id  | INT        | non    |                   | PRIMARY KEY, FOREIGN KEY -> recipes(id) | RG11  |
| created_at | DATETIME   | non    | CURRENT_TIMESTAMP |                                         | RG11  |

### Ratings

| ratings    | Type MySQL   | NULL ? | Défaut            | Contraintes                             | Règle |
| ---------- | ------------ | ------ | ----------------- | --------------------------------------- | ----- |
| user_id    | INT          | non    |                   | PRIMARY KEY, FOREIGN KEY -> users(id)   | RG12  |
| recipe_id  | INT          | non    |                   | PRIMARY KEY, FOREIGN KEY -> recipes(id) | RG12  |
| score      | TINYINT      | non    |                   | CHECK (score BETWEEN 1 AND 5)           | RG12  |
| comment    | VARCHAR(500) | oui    |                   |                                         | RG12  |
| created_at | DATETIME     | non    | CURRENT_TIMESTAMP |                                         | RG12  |

Règles non garanties par la base :

- Format de l'email
- Mot de passe haché
- Une recette contient au moins un ingrédient
- Un utilisateur ne modifie que ses propres recettes

## 7. Jeu d'essai

## 8. Script SQL annoté

## 9. Choix de conception
