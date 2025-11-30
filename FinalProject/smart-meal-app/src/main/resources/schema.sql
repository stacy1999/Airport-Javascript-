DROP TABLE IF EXISTS meal_plan_entry;
DROP TABLE IF EXISTS meal_plan;
DROP TABLE IF EXISTS recipe_ingredient;
DROP TABLE IF EXISTS ingredient;
DROP TABLE IF EXISTS recipe;

CREATE TABLE recipe (
                        id BIGINT PRIMARY KEY AUTO_INCREMENT,
                        name VARCHAR(255) NOT NULL,
                        description VARCHAR(1000),
                        cooking_time INT,
                        prep_time INT,
                        dietary_tag VARCHAR(100)
);

CREATE TABLE ingredient (
                            id BIGINT PRIMARY KEY AUTO_INCREMENT,
                            name VARCHAR(255) NOT NULL
);

CREATE TABLE recipe_ingredient (
                                   id BIGINT PRIMARY KEY AUTO_INCREMENT,
                                   recipe_id BIGINT NOT NULL,
                                   ingredient_id BIGINT NOT NULL,
                                   quantity VARCHAR(100),
                                   FOREIGN KEY (recipe_id) REFERENCES recipe(id),
                                   FOREIGN KEY (ingredient_id) REFERENCES ingredient(id)
);

CREATE TABLE meal_plan (
                           id BIGINT PRIMARY KEY AUTO_INCREMENT,
                           week_start DATE NOT NULL
);

CREATE TABLE meal_plan_entry (
                                 id BIGINT PRIMARY KEY AUTO_INCREMENT,
                                 meal_plan_id BIGINT NOT NULL,
                                 day_of_week VARCHAR(20) NOT NULL,
                                 meal_type VARCHAR(20) NOT NULL,
                                 recipe_id BIGINT,
                                 FOREIGN KEY (meal_plan_id) REFERENCES meal_plan(id),
                                 FOREIGN KEY (recipe_id) REFERENCES recipe(id)
);
