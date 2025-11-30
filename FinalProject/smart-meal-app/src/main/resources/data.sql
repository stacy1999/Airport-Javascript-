INSERT INTO recipe (name, description, cooking_time, prep_time, dietary_tag)
VALUES
('Chicken Curry', 'A simple chicken curry', 30, 15, 'omnivore'),
('Veggie Pasta', 'Vegetarian pasta with tomato sauce', 20, 10, 'vegetarian'),
('Vegan Stir Fry', 'Stir fry with tofu & vegetables', 15, 10, 'vegan');

INSERT INTO ingredient (name) VALUES
('Chicken Breast'),
('Curry Powder'),
('Pasta'),
('Tomato Sauce'),
('Tofu'),
('Mixed Vegetables');

INSERT INTO recipe_ingredient (recipe_id, ingredient_id, quantity)
VALUES
(1, 1, '300g'),
(1, 2, '2 tbsp'),
(2, 3, '200g'),
(2, 4, '150g'),
(3, 5, '200g'),
(3, 6, '150g');
