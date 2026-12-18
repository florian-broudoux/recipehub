CREATE TABLE USER_(
   id INT,
   username VARCHAR(50) NOT NULL,
   email VARCHAR(255) NOT NULL,
   password_hash VARCHAR(255) NOT NULL,
   role ENUM(user,admin) NOT NULL,
   created_at DATETIME NOT NULL,
   PRIMARY KEY(id),
   UNIQUE(username),
   UNIQUE(email)
);

CREATE TABLE CATEGORY(
   id INT,
   name VARCHAR(50) NOT NULL,
   description VARCHAR(255),
   PRIMARY KEY(id),
   UNIQUE(name)
);

CREATE TABLE RECIPE(
   id INT,
   title VARCHAR(150) NOT NULL,
   description VARCHAR(500),
   instructions TEXT NOT NULL,
   prep_time INT NOT NULL,
   servings INT NOT NULL,
   difficulty ENUM('facile', 'moyen', 'difficile') NOT NULL,
   photo VARCHAR(255),
   created_at DATETIME NOT NULL,
   category_id INT NOT NULL,
   user_id INT NOT NULL,
   PRIMARY KEY(id),
   FOREIGN KEY(category_id) REFERENCES CATEGORY(id),
   FOREIGN KEY(user_id) REFERENCES USER_(id)
);

CREATE TABLE INGREDIENT(
   id INT,
   name VARCHAR(100) NOT NULL,
   PRIMARY KEY(id),
   UNIQUE(name)
);

CREATE TABLE contenir(
   recipe_id INT,
   ingredient_id INT,
   quantity DECIMAL(8,2),
   unit VARCHAR(20),
   PRIMARY KEY(recipe_id, ingredient_id),
   FOREIGN KEY(recipe_id) REFERENCES RECIPE(id),
   FOREIGN KEY(ingredient_id) REFERENCES INGREDIENT(id)
);

CREATE TABLE mettre_en_favori(
   user_id INT,
   recipe_id INT,
   created_at DATETIME NOT NULL,
   PRIMARY KEY(user_id, recipe_id),
   FOREIGN KEY(user_id) REFERENCES USER_(id),
   FOREIGN KEY(recipe_id) REFERENCES RECIPE(id)
);

CREATE TABLE noter(
   user_id INT,
   recipe_id INT,
   score TINYINT NOT NULL,
   comment VARCHAR(500),
   created_at DATETIME NOT NULL,
   PRIMARY KEY(user_id, recipe_id),
   FOREIGN KEY(user_id) REFERENCES USER_(id),
   FOREIGN KEY(recipe_id) REFERENCES RECIPE(id)
);

-- Liste des ajustements : changer le nom des tables, ajouter toutes les contraintes (AUTO-INCREMENT, CHECK), ajouter les valeurs par défaut --
