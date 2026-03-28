-- PantryPilot Seed Data
-- 50 recipes across 8 cuisines with ingredients and nutrition

-- ============================================
-- INGREDIENTS (70+)
-- ============================================

INSERT INTO ingredients (name, category) VALUES
-- Proteins
('chicken breast', 'protein'),
('chicken thigh', 'protein'),
('ground beef', 'protein'),
('salmon fillet', 'protein'),
('shrimp', 'protein'),
('tofu', 'protein'),
('eggs', 'protein'),
('paneer', 'protein'),
('lamb', 'protein'),
('tuna', 'protein'),
-- Vegetables
('onion', 'vegetable'),
('garlic', 'vegetable'),
('tomato', 'vegetable'),
('spinach', 'vegetable'),
('bell pepper', 'vegetable'),
('broccoli', 'vegetable'),
('carrot', 'vegetable'),
('potato', 'vegetable'),
('mushroom', 'vegetable'),
('zucchini', 'vegetable'),
('eggplant', 'vegetable'),
('cucumber', 'vegetable'),
('ginger', 'vegetable'),
('green beans', 'vegetable'),
('corn', 'vegetable'),
('avocado', 'vegetable'),
('lettuce', 'vegetable'),
('cabbage', 'vegetable'),
('sweet potato', 'vegetable'),
('cauliflower', 'vegetable'),
-- Dairy
('butter', 'dairy'),
('milk', 'dairy'),
('heavy cream', 'dairy'),
('cheddar cheese', 'dairy'),
('mozzarella', 'dairy'),
('parmesan', 'dairy'),
('yogurt', 'dairy'),
('cream cheese', 'dairy'),
-- Grains
('rice', 'grain'),
('pasta', 'grain'),
('bread', 'grain'),
('flour', 'grain'),
('oats', 'grain'),
('noodles', 'grain'),
('tortilla', 'grain'),
('quinoa', 'grain'),
-- Spices
('salt', 'spice'),
('black pepper', 'spice'),
('cumin', 'spice'),
('turmeric', 'spice'),
('paprika', 'spice'),
('chili powder', 'spice'),
('cinnamon', 'spice'),
('oregano', 'spice'),
('basil', 'spice'),
('coriander', 'spice'),
('garam masala', 'spice'),
('thyme', 'spice'),
('rosemary', 'spice'),
-- Condiments
('soy sauce', 'condiment'),
('olive oil', 'oil'),
('vegetable oil', 'oil'),
('sesame oil', 'condiment'),
('lemon juice', 'condiment'),
('vinegar', 'condiment'),
('honey', 'condiment'),
('tomato paste', 'condiment'),
('coconut milk', 'condiment'),
('fish sauce', 'condiment'),
('sriracha', 'condiment'),
('mustard', 'condiment'),
-- Legumes
('chickpeas', 'legume'),
('black beans', 'legume'),
('lentils', 'legume'),
('kidney beans', 'legume'),
-- Fruits
('lemon', 'fruit'),
('lime', 'fruit'),
('banana', 'fruit'),
('mango', 'fruit'),
('coconut', 'fruit')
ON CONFLICT (name) DO NOTHING;

-- ============================================
-- RECIPES (50)
-- ============================================

-- INDIAN (7)
INSERT INTO recipes (recipe_id, name, cuisine, meal_type, diet_type, difficulty, cook_time_minutes, prep_time_minutes, servings, instructions) VALUES
(1,  'Butter Chicken', 'Indian', 'dinner', 'non-veg', 'medium', 35, 15, 4, 'Marinate chicken in yogurt and spices. Cook in a rich tomato-butter-cream sauce with garam masala. Serve with rice or naan.'),
(2,  'Palak Paneer', 'Indian', 'dinner', 'vegetarian', 'medium', 25, 15, 4, 'Blanch and puree spinach. Sauté paneer cubes, combine with spinach gravy, season with cumin and garam masala.'),
(3,  'Chana Masala', 'Indian', 'lunch', 'vegan', 'easy', 25, 10, 4, 'Cook chickpeas in spiced onion-tomato gravy with cumin, turmeric, and coriander. Garnish with cilantro.'),
(4,  'Egg Curry', 'Indian', 'dinner', 'vegetarian', 'easy', 20, 10, 4, 'Hard-boil eggs. Simmer in spiced onion-tomato curry with turmeric, chili powder, and garam masala.'),
(5,  'Dal Tadka', 'Indian', 'lunch', 'vegan', 'easy', 25, 10, 4, 'Cook lentils until soft. Temper with cumin, garlic, and dried chilies in hot oil. Mix and serve with rice.'),
(6,  'Aloo Gobi', 'Indian', 'lunch', 'vegan', 'easy', 25, 10, 4, 'Sauté potatoes and cauliflower with turmeric, cumin, and coriander until golden and tender.'),
(7,  'Chicken Biryani', 'Indian', 'dinner', 'non-veg', 'hard', 50, 30, 6, 'Layer marinated chicken with par-cooked basmati rice, saffron, and fried onions. Slow cook on dum.'),

-- ITALIAN (7)
(8,  'Spaghetti Carbonara', 'Italian', 'dinner', 'non-veg', 'medium', 20, 10, 4, 'Cook spaghetti. Toss with egg-parmesan mixture off heat. Add crispy pancetta and black pepper.'),
(9,  'Margherita Pizza', 'Italian', 'dinner', 'vegetarian', 'medium', 15, 20, 4, 'Stretch dough, top with tomato sauce, fresh mozzarella, and basil. Bake at high heat.'),
(10, 'Mushroom Risotto', 'Italian', 'dinner', 'vegetarian', 'hard', 35, 10, 4, 'Toast rice in butter, gradually add warm broth while stirring. Fold in sautéed mushrooms and parmesan.'),
(11, 'Caprese Salad', 'Italian', 'lunch', 'vegetarian', 'easy', 0, 10, 2, 'Layer fresh mozzarella, tomato slices, and basil. Drizzle with olive oil and balsamic.'),
(12, 'Pasta Primavera', 'Italian', 'lunch', 'vegetarian', 'easy', 15, 10, 4, 'Sauté seasonal vegetables, toss with pasta and light olive oil-garlic sauce with parmesan.'),
(13, 'Chicken Parmigiana', 'Italian', 'dinner', 'non-veg', 'medium', 30, 20, 4, 'Bread and fry chicken cutlets, top with marinara and mozzarella, bake until bubbly.'),
(14, 'Minestrone Soup', 'Italian', 'lunch', 'vegan', 'easy', 30, 15, 6, 'Simmer kidney beans, pasta, carrots, zucchini, and tomatoes in herb-seasoned vegetable broth.'),

-- MEXICAN (6)
(15, 'Chicken Tacos', 'Mexican', 'dinner', 'non-veg', 'easy', 15, 15, 4, 'Season and grill chicken, slice thin. Serve in warm tortillas with salsa, avocado, and lime.'),
(16, 'Black Bean Burrito Bowl', 'Mexican', 'lunch', 'vegan', 'easy', 15, 10, 2, 'Layer rice, seasoned black beans, corn, avocado, salsa, and lime crema in a bowl.'),
(17, 'Guacamole', 'Mexican', 'snack', 'vegan', 'easy', 0, 10, 4, 'Mash avocados with lime, salt, onion, tomato, and cilantro. Serve with tortilla chips.'),
(18, 'Beef Enchiladas', 'Mexican', 'dinner', 'non-veg', 'medium', 30, 20, 4, 'Fill tortillas with seasoned ground beef and cheese. Roll, top with enchilada sauce, bake.'),
(19, 'Elote (Street Corn)', 'Mexican', 'snack', 'vegetarian', 'easy', 10, 5, 4, 'Grill corn, coat with mayo-lime mixture, sprinkle with chili powder and cotija cheese.'),
(20, 'Vegetable Quesadilla', 'Mexican', 'lunch', 'vegetarian', 'easy', 10, 10, 2, 'Fill tortillas with sautéed bell peppers, onions, mushrooms, and melted cheddar. Grill until crisp.'),

-- THAI (6)
(21, 'Pad Thai', 'Thai', 'dinner', 'non-veg', 'medium', 15, 20, 4, 'Stir-fry rice noodles with shrimp, egg, bean sprouts, and tamarind-fish sauce. Top with crushed peanuts.'),
(22, 'Green Curry', 'Thai', 'dinner', 'non-veg', 'medium', 25, 15, 4, 'Simmer chicken in coconut milk with green curry paste, Thai basil, bell peppers, and bamboo shoots.'),
(23, 'Tom Yum Soup', 'Thai', 'lunch', 'pescatarian', 'medium', 20, 10, 4, 'Boil lemongrass broth with shrimp, mushrooms, lime juice, and fish sauce. Spicy and sour.'),
(24, 'Mango Sticky Rice', 'Thai', 'dessert', 'vegan', 'easy', 25, 10, 4, 'Steam sticky rice, serve with sliced fresh mango and warm coconut cream.'),
(25, 'Thai Basil Tofu Stir-Fry', 'Thai', 'dinner', 'vegan', 'easy', 15, 10, 2, 'Stir-fry crispy tofu with garlic, chilies, bell peppers, green beans, and Thai basil in soy sauce.'),
(26, 'Coconut Lemongrass Soup', 'Thai', 'lunch', 'vegetarian', 'easy', 20, 10, 4, 'Simmer coconut milk with lemongrass, mushrooms, tofu, lime, and ginger. Creamy and fragrant.'),

-- JAPANESE (6)
(27, 'Chicken Teriyaki', 'Japanese', 'dinner', 'non-veg', 'easy', 15, 10, 4, 'Pan-sear chicken thighs glazed with homemade teriyaki sauce (soy, mirin, sugar). Serve over rice.'),
(28, 'Miso Soup', 'Japanese', 'lunch', 'pescatarian', 'easy', 10, 5, 4, 'Dissolve miso paste in dashi broth. Add tofu cubes, wakame seaweed, and sliced green onion.'),
(29, 'Vegetable Tempura', 'Japanese', 'snack', 'vegan', 'medium', 15, 15, 4, 'Batter and deep-fry sweet potato, broccoli, and zucchini slices. Serve with tentsuyu dipping sauce.'),
(30, 'Salmon Teriyaki Bowl', 'Japanese', 'dinner', 'pescatarian', 'medium', 20, 10, 2, 'Glaze salmon with teriyaki, broil until caramelized. Serve over rice with pickled ginger and edamame.'),
(31, 'Egg Fried Rice', 'Japanese', 'lunch', 'vegetarian', 'easy', 10, 5, 2, 'Stir-fry cold rice with eggs, soy sauce, sesame oil, and diced vegetables on high heat.'),
(32, 'Tofu Katsu Curry', 'Japanese', 'dinner', 'vegan', 'medium', 30, 15, 4, 'Bread and fry tofu cutlets. Serve with Japanese curry sauce, rice, and pickled vegetables.'),

-- MEDITERRANEAN (6)
(33, 'Greek Salad', 'Mediterranean', 'lunch', 'vegetarian', 'easy', 0, 10, 2, 'Combine cucumber, tomato, red onion, olives, and feta. Dress with olive oil, lemon, and oregano.'),
(34, 'Falafel Wrap', 'Mediterranean', 'lunch', 'vegan', 'medium', 20, 20, 4, 'Blend chickpeas with herbs and spices, form patties, fry until golden. Wrap in pita with tahini.'),
(35, 'Shakshuka', 'Mediterranean', 'breakfast', 'vegetarian', 'easy', 20, 10, 4, 'Simmer eggs in spiced tomato-pepper sauce with cumin and paprika. Serve with crusty bread.'),
(36, 'Grilled Lemon Herb Salmon', 'Mediterranean', 'dinner', 'pescatarian', 'easy', 15, 10, 4, 'Marinate salmon in lemon, olive oil, garlic, and herbs. Grill until flaky. Serve with greens.'),
(37, 'Hummus', 'Mediterranean', 'snack', 'vegan', 'easy', 0, 10, 6, 'Blend chickpeas with tahini, lemon juice, garlic, and olive oil until smooth and creamy.'),
(38, 'Stuffed Bell Peppers', 'Mediterranean', 'dinner', 'vegetarian', 'medium', 35, 15, 4, 'Fill halved bell peppers with quinoa, black beans, corn, and spices. Bake with melted cheese on top.'),

-- AMERICAN (6)
(39, 'Classic Cheeseburger', 'American', 'dinner', 'non-veg', 'easy', 15, 10, 4, 'Season and grill beef patties, melt cheddar on top. Assemble with lettuce, tomato, onion on toasted bun.'),
(40, 'BBQ Pulled Chicken', 'American', 'dinner', 'non-veg', 'easy', 30, 10, 6, 'Slow-cook chicken thighs in BBQ sauce until shreddable. Pile on brioche buns with coleslaw.'),
(41, 'Caesar Salad', 'American', 'lunch', 'non-veg', 'easy', 0, 15, 2, 'Toss romaine with creamy Caesar dressing, croutons, and shaved parmesan.'),
(42, 'Pancakes', 'American', 'breakfast', 'vegetarian', 'easy', 15, 10, 4, 'Mix flour, eggs, milk, and butter into batter. Cook on griddle. Serve stacked with maple syrup.'),
(43, 'Mac and Cheese', 'American', 'lunch', 'vegetarian', 'easy', 20, 10, 4, 'Cook macaroni, stir into creamy cheddar-butter-milk sauce. Top with breadcrumbs and bake.'),
(44, 'Banana Oat Smoothie', 'American', 'breakfast', 'vegetarian', 'easy', 0, 5, 2, 'Blend banana, oats, yogurt, honey, and milk until smooth and creamy.'),

-- CHINESE (6)
(45, 'Kung Pao Chicken', 'Chinese', 'dinner', 'non-veg', 'medium', 15, 15, 4, 'Stir-fry diced chicken with peanuts, dried chilies, and Sichuan peppercorns in a savory-sweet sauce.'),
(46, 'Mapo Tofu', 'Chinese', 'dinner', 'vegan', 'medium', 15, 10, 4, 'Simmer silken tofu in spicy chili-bean paste sauce with ground mushroom and Sichuan pepper. Serve over rice.'),
(47, 'Egg Drop Soup', 'Chinese', 'lunch', 'vegetarian', 'easy', 10, 5, 4, 'Bring seasoned broth to boil, slowly drizzle beaten eggs while stirring. Garnish with green onion.'),
(48, 'Vegetable Stir-Fry', 'Chinese', 'dinner', 'vegan', 'easy', 10, 10, 2, 'Wok-fry broccoli, bell pepper, carrot, and mushroom in soy-garlic-ginger sauce on high heat.'),
(49, 'Sweet and Sour Tofu', 'Chinese', 'dinner', 'vegan', 'medium', 20, 15, 4, 'Crisp-fry tofu, toss in tangy pineapple-vinegar-ketchup sauce with bell peppers and onions.'),
(50, 'Fried Rice', 'Chinese', 'lunch', 'vegetarian', 'easy', 10, 10, 4, 'Stir-fry day-old rice with eggs, peas, carrots, soy sauce, and sesame oil on blazing hot wok.');

-- ============================================
-- RECIPE_INGREDIENTS (linking recipes to ingredients)
-- ============================================

-- Helper: Get ingredient_id by name
-- We'll use subqueries for clarity

-- 1. Butter Chicken
INSERT INTO recipe_ingredients (recipe_id, ingredient_id, quantity, unit) VALUES
(1, (SELECT ingredient_id FROM ingredients WHERE name='chicken breast'), '500', 'g'),
(1, (SELECT ingredient_id FROM ingredients WHERE name='yogurt'), '100', 'g'),
(1, (SELECT ingredient_id FROM ingredients WHERE name='butter'), '50', 'g'),
(1, (SELECT ingredient_id FROM ingredients WHERE name='heavy cream'), '100', 'ml'),
(1, (SELECT ingredient_id FROM ingredients WHERE name='tomato'), '3', 'whole'),
(1, (SELECT ingredient_id FROM ingredients WHERE name='onion'), '1', 'whole'),
(1, (SELECT ingredient_id FROM ingredients WHERE name='garlic'), '4', 'cloves'),
(1, (SELECT ingredient_id FROM ingredients WHERE name='garam masala'), '1', 'tbsp'),
(1, (SELECT ingredient_id FROM ingredients WHERE name='turmeric'), '0.5', 'tsp'),
(1, (SELECT ingredient_id FROM ingredients WHERE name='chili powder'), '1', 'tsp');

-- 2. Palak Paneer
INSERT INTO recipe_ingredients (recipe_id, ingredient_id, quantity, unit) VALUES
(2, (SELECT ingredient_id FROM ingredients WHERE name='paneer'), '250', 'g'),
(2, (SELECT ingredient_id FROM ingredients WHERE name='spinach'), '300', 'g'),
(2, (SELECT ingredient_id FROM ingredients WHERE name='onion'), '1', 'whole'),
(2, (SELECT ingredient_id FROM ingredients WHERE name='garlic'), '3', 'cloves'),
(2, (SELECT ingredient_id FROM ingredients WHERE name='ginger'), '1', 'inch'),
(2, (SELECT ingredient_id FROM ingredients WHERE name='cumin'), '1', 'tsp'),
(2, (SELECT ingredient_id FROM ingredients WHERE name='garam masala'), '0.5', 'tsp'),
(2, (SELECT ingredient_id FROM ingredients WHERE name='heavy cream'), '50', 'ml');

-- 3. Chana Masala
INSERT INTO recipe_ingredients (recipe_id, ingredient_id, quantity, unit) VALUES
(3, (SELECT ingredient_id FROM ingredients WHERE name='chickpeas'), '400', 'g'),
(3, (SELECT ingredient_id FROM ingredients WHERE name='onion'), '2', 'whole'),
(3, (SELECT ingredient_id FROM ingredients WHERE name='tomato'), '3', 'whole'),
(3, (SELECT ingredient_id FROM ingredients WHERE name='garlic'), '4', 'cloves'),
(3, (SELECT ingredient_id FROM ingredients WHERE name='cumin'), '1', 'tsp'),
(3, (SELECT ingredient_id FROM ingredients WHERE name='turmeric'), '0.5', 'tsp'),
(3, (SELECT ingredient_id FROM ingredients WHERE name='coriander'), '1', 'tsp'),
(3, (SELECT ingredient_id FROM ingredients WHERE name='chili powder'), '1', 'tsp');

-- 4. Egg Curry
INSERT INTO recipe_ingredients (recipe_id, ingredient_id, quantity, unit) VALUES
(4, (SELECT ingredient_id FROM ingredients WHERE name='eggs'), '6', 'whole'),
(4, (SELECT ingredient_id FROM ingredients WHERE name='onion'), '2', 'whole'),
(4, (SELECT ingredient_id FROM ingredients WHERE name='tomato'), '2', 'whole'),
(4, (SELECT ingredient_id FROM ingredients WHERE name='turmeric'), '0.5', 'tsp'),
(4, (SELECT ingredient_id FROM ingredients WHERE name='chili powder'), '1', 'tsp'),
(4, (SELECT ingredient_id FROM ingredients WHERE name='garam masala'), '0.5', 'tsp'),
(4, (SELECT ingredient_id FROM ingredients WHERE name='vegetable oil'), '2', 'tbsp');

-- 5. Dal Tadka
INSERT INTO recipe_ingredients (recipe_id, ingredient_id, quantity, unit) VALUES
(5, (SELECT ingredient_id FROM ingredients WHERE name='lentils'), '200', 'g'),
(5, (SELECT ingredient_id FROM ingredients WHERE name='onion'), '1', 'whole'),
(5, (SELECT ingredient_id FROM ingredients WHERE name='garlic'), '3', 'cloves'),
(5, (SELECT ingredient_id FROM ingredients WHERE name='cumin'), '1', 'tsp'),
(5, (SELECT ingredient_id FROM ingredients WHERE name='turmeric'), '0.5', 'tsp'),
(5, (SELECT ingredient_id FROM ingredients WHERE name='tomato'), '1', 'whole'),
(5, (SELECT ingredient_id FROM ingredients WHERE name='vegetable oil'), '2', 'tbsp');

-- 6. Aloo Gobi
INSERT INTO recipe_ingredients (recipe_id, ingredient_id, quantity, unit) VALUES
(6, (SELECT ingredient_id FROM ingredients WHERE name='potato'), '3', 'whole'),
(6, (SELECT ingredient_id FROM ingredients WHERE name='cauliflower'), '1', 'head'),
(6, (SELECT ingredient_id FROM ingredients WHERE name='onion'), '1', 'whole'),
(6, (SELECT ingredient_id FROM ingredients WHERE name='turmeric'), '0.5', 'tsp'),
(6, (SELECT ingredient_id FROM ingredients WHERE name='cumin'), '1', 'tsp'),
(6, (SELECT ingredient_id FROM ingredients WHERE name='coriander'), '1', 'tsp'),
(6, (SELECT ingredient_id FROM ingredients WHERE name='vegetable oil'), '3', 'tbsp');

-- 7. Chicken Biryani
INSERT INTO recipe_ingredients (recipe_id, ingredient_id, quantity, unit) VALUES
(7, (SELECT ingredient_id FROM ingredients WHERE name='chicken thigh'), '500', 'g'),
(7, (SELECT ingredient_id FROM ingredients WHERE name='rice'), '300', 'g'),
(7, (SELECT ingredient_id FROM ingredients WHERE name='yogurt'), '100', 'g'),
(7, (SELECT ingredient_id FROM ingredients WHERE name='onion'), '3', 'whole'),
(7, (SELECT ingredient_id FROM ingredients WHERE name='garam masala'), '1', 'tbsp'),
(7, (SELECT ingredient_id FROM ingredients WHERE name='turmeric'), '0.5', 'tsp'),
(7, (SELECT ingredient_id FROM ingredients WHERE name='ginger'), '2', 'inch'),
(7, (SELECT ingredient_id FROM ingredients WHERE name='garlic'), '6', 'cloves');

-- 8. Spaghetti Carbonara
INSERT INTO recipe_ingredients (recipe_id, ingredient_id, quantity, unit) VALUES
(8, (SELECT ingredient_id FROM ingredients WHERE name='pasta'), '400', 'g'),
(8, (SELECT ingredient_id FROM ingredients WHERE name='eggs'), '4', 'whole'),
(8, (SELECT ingredient_id FROM ingredients WHERE name='parmesan'), '100', 'g'),
(8, (SELECT ingredient_id FROM ingredients WHERE name='black pepper'), '1', 'tsp'),
(8, (SELECT ingredient_id FROM ingredients WHERE name='garlic'), '2', 'cloves'),
(8, (SELECT ingredient_id FROM ingredients WHERE name='olive oil'), '2', 'tbsp');

-- 9. Margherita Pizza
INSERT INTO recipe_ingredients (recipe_id, ingredient_id, quantity, unit) VALUES
(9, (SELECT ingredient_id FROM ingredients WHERE name='flour'), '300', 'g'),
(9, (SELECT ingredient_id FROM ingredients WHERE name='mozzarella'), '200', 'g'),
(9, (SELECT ingredient_id FROM ingredients WHERE name='tomato paste'), '100', 'g'),
(9, (SELECT ingredient_id FROM ingredients WHERE name='basil'), '10', 'leaves'),
(9, (SELECT ingredient_id FROM ingredients WHERE name='olive oil'), '2', 'tbsp');

-- 10. Mushroom Risotto
INSERT INTO recipe_ingredients (recipe_id, ingredient_id, quantity, unit) VALUES
(10, (SELECT ingredient_id FROM ingredients WHERE name='rice'), '300', 'g'),
(10, (SELECT ingredient_id FROM ingredients WHERE name='mushroom'), '250', 'g'),
(10, (SELECT ingredient_id FROM ingredients WHERE name='onion'), '1', 'whole'),
(10, (SELECT ingredient_id FROM ingredients WHERE name='butter'), '50', 'g'),
(10, (SELECT ingredient_id FROM ingredients WHERE name='parmesan'), '80', 'g'),
(10, (SELECT ingredient_id FROM ingredients WHERE name='garlic'), '2', 'cloves');

-- 11. Caprese Salad
INSERT INTO recipe_ingredients (recipe_id, ingredient_id, quantity, unit) VALUES
(11, (SELECT ingredient_id FROM ingredients WHERE name='mozzarella'), '200', 'g'),
(11, (SELECT ingredient_id FROM ingredients WHERE name='tomato'), '3', 'whole'),
(11, (SELECT ingredient_id FROM ingredients WHERE name='basil'), '10', 'leaves'),
(11, (SELECT ingredient_id FROM ingredients WHERE name='olive oil'), '2', 'tbsp');

-- 12. Pasta Primavera
INSERT INTO recipe_ingredients (recipe_id, ingredient_id, quantity, unit) VALUES
(12, (SELECT ingredient_id FROM ingredients WHERE name='pasta'), '300', 'g'),
(12, (SELECT ingredient_id FROM ingredients WHERE name='zucchini'), '1', 'whole'),
(12, (SELECT ingredient_id FROM ingredients WHERE name='bell pepper'), '1', 'whole'),
(12, (SELECT ingredient_id FROM ingredients WHERE name='carrot'), '1', 'whole'),
(12, (SELECT ingredient_id FROM ingredients WHERE name='garlic'), '3', 'cloves'),
(12, (SELECT ingredient_id FROM ingredients WHERE name='olive oil'), '3', 'tbsp'),
(12, (SELECT ingredient_id FROM ingredients WHERE name='parmesan'), '50', 'g');

-- 13. Chicken Parmigiana
INSERT INTO recipe_ingredients (recipe_id, ingredient_id, quantity, unit) VALUES
(13, (SELECT ingredient_id FROM ingredients WHERE name='chicken breast'), '4', 'pieces'),
(13, (SELECT ingredient_id FROM ingredients WHERE name='flour'), '100', 'g'),
(13, (SELECT ingredient_id FROM ingredients WHERE name='eggs'), '2', 'whole'),
(13, (SELECT ingredient_id FROM ingredients WHERE name='mozzarella'), '150', 'g'),
(13, (SELECT ingredient_id FROM ingredients WHERE name='tomato paste'), '200', 'g'),
(13, (SELECT ingredient_id FROM ingredients WHERE name='olive oil'), '4', 'tbsp');

-- 14. Minestrone Soup
INSERT INTO recipe_ingredients (recipe_id, ingredient_id, quantity, unit) VALUES
(14, (SELECT ingredient_id FROM ingredients WHERE name='kidney beans'), '200', 'g'),
(14, (SELECT ingredient_id FROM ingredients WHERE name='pasta'), '100', 'g'),
(14, (SELECT ingredient_id FROM ingredients WHERE name='carrot'), '2', 'whole'),
(14, (SELECT ingredient_id FROM ingredients WHERE name='zucchini'), '1', 'whole'),
(14, (SELECT ingredient_id FROM ingredients WHERE name='tomato'), '3', 'whole'),
(14, (SELECT ingredient_id FROM ingredients WHERE name='onion'), '1', 'whole'),
(14, (SELECT ingredient_id FROM ingredients WHERE name='garlic'), '3', 'cloves');

-- 15. Chicken Tacos
INSERT INTO recipe_ingredients (recipe_id, ingredient_id, quantity, unit) VALUES
(15, (SELECT ingredient_id FROM ingredients WHERE name='chicken breast'), '400', 'g'),
(15, (SELECT ingredient_id FROM ingredients WHERE name='tortilla'), '8', 'pieces'),
(15, (SELECT ingredient_id FROM ingredients WHERE name='avocado'), '1', 'whole'),
(15, (SELECT ingredient_id FROM ingredients WHERE name='lime'), '1', 'whole'),
(15, (SELECT ingredient_id FROM ingredients WHERE name='onion'), '1', 'whole'),
(15, (SELECT ingredient_id FROM ingredients WHERE name='cumin'), '1', 'tsp'),
(15, (SELECT ingredient_id FROM ingredients WHERE name='paprika'), '1', 'tsp');

-- 16. Black Bean Burrito Bowl
INSERT INTO recipe_ingredients (recipe_id, ingredient_id, quantity, unit) VALUES
(16, (SELECT ingredient_id FROM ingredients WHERE name='black beans'), '400', 'g'),
(16, (SELECT ingredient_id FROM ingredients WHERE name='rice'), '200', 'g'),
(16, (SELECT ingredient_id FROM ingredients WHERE name='corn'), '150', 'g'),
(16, (SELECT ingredient_id FROM ingredients WHERE name='avocado'), '1', 'whole'),
(16, (SELECT ingredient_id FROM ingredients WHERE name='lime'), '1', 'whole'),
(16, (SELECT ingredient_id FROM ingredients WHERE name='cumin'), '1', 'tsp');

-- 17. Guacamole
INSERT INTO recipe_ingredients (recipe_id, ingredient_id, quantity, unit) VALUES
(17, (SELECT ingredient_id FROM ingredients WHERE name='avocado'), '3', 'whole'),
(17, (SELECT ingredient_id FROM ingredients WHERE name='lime'), '1', 'whole'),
(17, (SELECT ingredient_id FROM ingredients WHERE name='onion'), '0.5', 'whole'),
(17, (SELECT ingredient_id FROM ingredients WHERE name='tomato'), '1', 'whole'),
(17, (SELECT ingredient_id FROM ingredients WHERE name='salt'), '0.5', 'tsp');

-- 18. Beef Enchiladas
INSERT INTO recipe_ingredients (recipe_id, ingredient_id, quantity, unit) VALUES
(18, (SELECT ingredient_id FROM ingredients WHERE name='ground beef'), '400', 'g'),
(18, (SELECT ingredient_id FROM ingredients WHERE name='tortilla'), '8', 'pieces'),
(18, (SELECT ingredient_id FROM ingredients WHERE name='cheddar cheese'), '200', 'g'),
(18, (SELECT ingredient_id FROM ingredients WHERE name='onion'), '1', 'whole'),
(18, (SELECT ingredient_id FROM ingredients WHERE name='tomato paste'), '100', 'g'),
(18, (SELECT ingredient_id FROM ingredients WHERE name='cumin'), '1', 'tsp'),
(18, (SELECT ingredient_id FROM ingredients WHERE name='chili powder'), '2', 'tsp');

-- 19. Elote
INSERT INTO recipe_ingredients (recipe_id, ingredient_id, quantity, unit) VALUES
(19, (SELECT ingredient_id FROM ingredients WHERE name='corn'), '4', 'ears'),
(19, (SELECT ingredient_id FROM ingredients WHERE name='lime'), '1', 'whole'),
(19, (SELECT ingredient_id FROM ingredients WHERE name='chili powder'), '1', 'tsp'),
(19, (SELECT ingredient_id FROM ingredients WHERE name='butter'), '30', 'g');

-- 20. Vegetable Quesadilla
INSERT INTO recipe_ingredients (recipe_id, ingredient_id, quantity, unit) VALUES
(20, (SELECT ingredient_id FROM ingredients WHERE name='tortilla'), '4', 'pieces'),
(20, (SELECT ingredient_id FROM ingredients WHERE name='bell pepper'), '1', 'whole'),
(20, (SELECT ingredient_id FROM ingredients WHERE name='onion'), '1', 'whole'),
(20, (SELECT ingredient_id FROM ingredients WHERE name='mushroom'), '100', 'g'),
(20, (SELECT ingredient_id FROM ingredients WHERE name='cheddar cheese'), '150', 'g');

-- 21. Pad Thai
INSERT INTO recipe_ingredients (recipe_id, ingredient_id, quantity, unit) VALUES
(21, (SELECT ingredient_id FROM ingredients WHERE name='noodles'), '300', 'g'),
(21, (SELECT ingredient_id FROM ingredients WHERE name='shrimp'), '200', 'g'),
(21, (SELECT ingredient_id FROM ingredients WHERE name='eggs'), '2', 'whole'),
(21, (SELECT ingredient_id FROM ingredients WHERE name='fish sauce'), '2', 'tbsp'),
(21, (SELECT ingredient_id FROM ingredients WHERE name='lime'), '1', 'whole'),
(21, (SELECT ingredient_id FROM ingredients WHERE name='garlic'), '3', 'cloves');

-- 22. Green Curry
INSERT INTO recipe_ingredients (recipe_id, ingredient_id, quantity, unit) VALUES
(22, (SELECT ingredient_id FROM ingredients WHERE name='chicken thigh'), '400', 'g'),
(22, (SELECT ingredient_id FROM ingredients WHERE name='coconut milk'), '400', 'ml'),
(22, (SELECT ingredient_id FROM ingredients WHERE name='bell pepper'), '1', 'whole'),
(22, (SELECT ingredient_id FROM ingredients WHERE name='basil'), '15', 'leaves'),
(22, (SELECT ingredient_id FROM ingredients WHERE name='fish sauce'), '1', 'tbsp'),
(22, (SELECT ingredient_id FROM ingredients WHERE name='garlic'), '3', 'cloves');

-- 23. Tom Yum Soup
INSERT INTO recipe_ingredients (recipe_id, ingredient_id, quantity, unit) VALUES
(23, (SELECT ingredient_id FROM ingredients WHERE name='shrimp'), '300', 'g'),
(23, (SELECT ingredient_id FROM ingredients WHERE name='mushroom'), '150', 'g'),
(23, (SELECT ingredient_id FROM ingredients WHERE name='lime'), '2', 'whole'),
(23, (SELECT ingredient_id FROM ingredients WHERE name='fish sauce'), '2', 'tbsp'),
(23, (SELECT ingredient_id FROM ingredients WHERE name='ginger'), '2', 'inch'),
(23, (SELECT ingredient_id FROM ingredients WHERE name='chili powder'), '1', 'tsp');

-- 24. Mango Sticky Rice
INSERT INTO recipe_ingredients (recipe_id, ingredient_id, quantity, unit) VALUES
(24, (SELECT ingredient_id FROM ingredients WHERE name='rice'), '200', 'g'),
(24, (SELECT ingredient_id FROM ingredients WHERE name='mango'), '2', 'whole'),
(24, (SELECT ingredient_id FROM ingredients WHERE name='coconut milk'), '200', 'ml');

-- 25. Thai Basil Tofu Stir-Fry
INSERT INTO recipe_ingredients (recipe_id, ingredient_id, quantity, unit) VALUES
(25, (SELECT ingredient_id FROM ingredients WHERE name='tofu'), '300', 'g'),
(25, (SELECT ingredient_id FROM ingredients WHERE name='basil'), '20', 'leaves'),
(25, (SELECT ingredient_id FROM ingredients WHERE name='bell pepper'), '1', 'whole'),
(25, (SELECT ingredient_id FROM ingredients WHERE name='green beans'), '100', 'g'),
(25, (SELECT ingredient_id FROM ingredients WHERE name='garlic'), '4', 'cloves'),
(25, (SELECT ingredient_id FROM ingredients WHERE name='soy sauce'), '2', 'tbsp');

-- 26. Coconut Lemongrass Soup
INSERT INTO recipe_ingredients (recipe_id, ingredient_id, quantity, unit) VALUES
(26, (SELECT ingredient_id FROM ingredients WHERE name='coconut milk'), '400', 'ml'),
(26, (SELECT ingredient_id FROM ingredients WHERE name='mushroom'), '150', 'g'),
(26, (SELECT ingredient_id FROM ingredients WHERE name='tofu'), '200', 'g'),
(26, (SELECT ingredient_id FROM ingredients WHERE name='lime'), '1', 'whole'),
(26, (SELECT ingredient_id FROM ingredients WHERE name='ginger'), '2', 'inch');

-- 27. Chicken Teriyaki
INSERT INTO recipe_ingredients (recipe_id, ingredient_id, quantity, unit) VALUES
(27, (SELECT ingredient_id FROM ingredients WHERE name='chicken thigh'), '500', 'g'),
(27, (SELECT ingredient_id FROM ingredients WHERE name='soy sauce'), '3', 'tbsp'),
(27, (SELECT ingredient_id FROM ingredients WHERE name='honey'), '2', 'tbsp'),
(27, (SELECT ingredient_id FROM ingredients WHERE name='garlic'), '2', 'cloves'),
(27, (SELECT ingredient_id FROM ingredients WHERE name='ginger'), '1', 'inch'),
(27, (SELECT ingredient_id FROM ingredients WHERE name='rice'), '200', 'g');

-- 28. Miso Soup
INSERT INTO recipe_ingredients (recipe_id, ingredient_id, quantity, unit) VALUES
(28, (SELECT ingredient_id FROM ingredients WHERE name='tofu'), '150', 'g'),
(28, (SELECT ingredient_id FROM ingredients WHERE name='soy sauce'), '1', 'tsp');

-- 29. Vegetable Tempura
INSERT INTO recipe_ingredients (recipe_id, ingredient_id, quantity, unit) VALUES
(29, (SELECT ingredient_id FROM ingredients WHERE name='sweet potato'), '1', 'whole'),
(29, (SELECT ingredient_id FROM ingredients WHERE name='broccoli'), '150', 'g'),
(29, (SELECT ingredient_id FROM ingredients WHERE name='zucchini'), '1', 'whole'),
(29, (SELECT ingredient_id FROM ingredients WHERE name='flour'), '150', 'g'),
(29, (SELECT ingredient_id FROM ingredients WHERE name='eggs'), '1', 'whole'),
(29, (SELECT ingredient_id FROM ingredients WHERE name='vegetable oil'), '500', 'ml');

-- 30. Salmon Teriyaki Bowl
INSERT INTO recipe_ingredients (recipe_id, ingredient_id, quantity, unit) VALUES
(30, (SELECT ingredient_id FROM ingredients WHERE name='salmon fillet'), '2', 'pieces'),
(30, (SELECT ingredient_id FROM ingredients WHERE name='soy sauce'), '3', 'tbsp'),
(30, (SELECT ingredient_id FROM ingredients WHERE name='honey'), '2', 'tbsp'),
(30, (SELECT ingredient_id FROM ingredients WHERE name='rice'), '200', 'g'),
(30, (SELECT ingredient_id FROM ingredients WHERE name='ginger'), '1', 'inch');

-- 31. Egg Fried Rice
INSERT INTO recipe_ingredients (recipe_id, ingredient_id, quantity, unit) VALUES
(31, (SELECT ingredient_id FROM ingredients WHERE name='rice'), '300', 'g'),
(31, (SELECT ingredient_id FROM ingredients WHERE name='eggs'), '3', 'whole'),
(31, (SELECT ingredient_id FROM ingredients WHERE name='soy sauce'), '2', 'tbsp'),
(31, (SELECT ingredient_id FROM ingredients WHERE name='sesame oil'), '1', 'tsp'),
(31, (SELECT ingredient_id FROM ingredients WHERE name='carrot'), '1', 'whole'),
(31, (SELECT ingredient_id FROM ingredients WHERE name='garlic'), '2', 'cloves');

-- 32. Tofu Katsu Curry
INSERT INTO recipe_ingredients (recipe_id, ingredient_id, quantity, unit) VALUES
(32, (SELECT ingredient_id FROM ingredients WHERE name='tofu'), '400', 'g'),
(32, (SELECT ingredient_id FROM ingredients WHERE name='flour'), '100', 'g'),
(32, (SELECT ingredient_id FROM ingredients WHERE name='onion'), '1', 'whole'),
(32, (SELECT ingredient_id FROM ingredients WHERE name='carrot'), '1', 'whole'),
(32, (SELECT ingredient_id FROM ingredients WHERE name='potato'), '1', 'whole'),
(32, (SELECT ingredient_id FROM ingredients WHERE name='rice'), '200', 'g'),
(32, (SELECT ingredient_id FROM ingredients WHERE name='soy sauce'), '1', 'tbsp');

-- 33. Greek Salad
INSERT INTO recipe_ingredients (recipe_id, ingredient_id, quantity, unit) VALUES
(33, (SELECT ingredient_id FROM ingredients WHERE name='cucumber'), '1', 'whole'),
(33, (SELECT ingredient_id FROM ingredients WHERE name='tomato'), '3', 'whole'),
(33, (SELECT ingredient_id FROM ingredients WHERE name='onion'), '0.5', 'whole'),
(33, (SELECT ingredient_id FROM ingredients WHERE name='olive oil'), '3', 'tbsp'),
(33, (SELECT ingredient_id FROM ingredients WHERE name='lemon juice'), '1', 'tbsp'),
(33, (SELECT ingredient_id FROM ingredients WHERE name='oregano'), '1', 'tsp');

-- 34. Falafel Wrap
INSERT INTO recipe_ingredients (recipe_id, ingredient_id, quantity, unit) VALUES
(34, (SELECT ingredient_id FROM ingredients WHERE name='chickpeas'), '400', 'g'),
(34, (SELECT ingredient_id FROM ingredients WHERE name='onion'), '1', 'whole'),
(34, (SELECT ingredient_id FROM ingredients WHERE name='garlic'), '3', 'cloves'),
(34, (SELECT ingredient_id FROM ingredients WHERE name='cumin'), '1', 'tsp'),
(34, (SELECT ingredient_id FROM ingredients WHERE name='coriander'), '1', 'tsp'),
(34, (SELECT ingredient_id FROM ingredients WHERE name='flour'), '50', 'g'),
(34, (SELECT ingredient_id FROM ingredients WHERE name='tortilla'), '4', 'pieces');

-- 35. Shakshuka
INSERT INTO recipe_ingredients (recipe_id, ingredient_id, quantity, unit) VALUES
(35, (SELECT ingredient_id FROM ingredients WHERE name='eggs'), '6', 'whole'),
(35, (SELECT ingredient_id FROM ingredients WHERE name='tomato'), '4', 'whole'),
(35, (SELECT ingredient_id FROM ingredients WHERE name='bell pepper'), '1', 'whole'),
(35, (SELECT ingredient_id FROM ingredients WHERE name='onion'), '1', 'whole'),
(35, (SELECT ingredient_id FROM ingredients WHERE name='garlic'), '3', 'cloves'),
(35, (SELECT ingredient_id FROM ingredients WHERE name='cumin'), '1', 'tsp'),
(35, (SELECT ingredient_id FROM ingredients WHERE name='paprika'), '1', 'tsp');

-- 36. Grilled Lemon Herb Salmon
INSERT INTO recipe_ingredients (recipe_id, ingredient_id, quantity, unit) VALUES
(36, (SELECT ingredient_id FROM ingredients WHERE name='salmon fillet'), '4', 'pieces'),
(36, (SELECT ingredient_id FROM ingredients WHERE name='lemon'), '1', 'whole'),
(36, (SELECT ingredient_id FROM ingredients WHERE name='olive oil'), '2', 'tbsp'),
(36, (SELECT ingredient_id FROM ingredients WHERE name='garlic'), '3', 'cloves'),
(36, (SELECT ingredient_id FROM ingredients WHERE name='thyme'), '1', 'tsp'),
(36, (SELECT ingredient_id FROM ingredients WHERE name='rosemary'), '1', 'tsp');

-- 37. Hummus
INSERT INTO recipe_ingredients (recipe_id, ingredient_id, quantity, unit) VALUES
(37, (SELECT ingredient_id FROM ingredients WHERE name='chickpeas'), '400', 'g'),
(37, (SELECT ingredient_id FROM ingredients WHERE name='lemon juice'), '3', 'tbsp'),
(37, (SELECT ingredient_id FROM ingredients WHERE name='garlic'), '2', 'cloves'),
(37, (SELECT ingredient_id FROM ingredients WHERE name='olive oil'), '3', 'tbsp'),
(37, (SELECT ingredient_id FROM ingredients WHERE name='cumin'), '0.5', 'tsp');

-- 38. Stuffed Bell Peppers
INSERT INTO recipe_ingredients (recipe_id, ingredient_id, quantity, unit) VALUES
(38, (SELECT ingredient_id FROM ingredients WHERE name='bell pepper'), '4', 'whole'),
(38, (SELECT ingredient_id FROM ingredients WHERE name='quinoa'), '200', 'g'),
(38, (SELECT ingredient_id FROM ingredients WHERE name='black beans'), '200', 'g'),
(38, (SELECT ingredient_id FROM ingredients WHERE name='corn'), '150', 'g'),
(38, (SELECT ingredient_id FROM ingredients WHERE name='cheddar cheese'), '100', 'g'),
(38, (SELECT ingredient_id FROM ingredients WHERE name='cumin'), '1', 'tsp');

-- 39. Classic Cheeseburger
INSERT INTO recipe_ingredients (recipe_id, ingredient_id, quantity, unit) VALUES
(39, (SELECT ingredient_id FROM ingredients WHERE name='ground beef'), '500', 'g'),
(39, (SELECT ingredient_id FROM ingredients WHERE name='cheddar cheese'), '4', 'slices'),
(39, (SELECT ingredient_id FROM ingredients WHERE name='lettuce'), '4', 'leaves'),
(39, (SELECT ingredient_id FROM ingredients WHERE name='tomato'), '1', 'whole'),
(39, (SELECT ingredient_id FROM ingredients WHERE name='onion'), '1', 'whole'),
(39, (SELECT ingredient_id FROM ingredients WHERE name='bread'), '4', 'buns');

-- 40. BBQ Pulled Chicken
INSERT INTO recipe_ingredients (recipe_id, ingredient_id, quantity, unit) VALUES
(40, (SELECT ingredient_id FROM ingredients WHERE name='chicken thigh'), '600', 'g'),
(40, (SELECT ingredient_id FROM ingredients WHERE name='onion'), '1', 'whole'),
(40, (SELECT ingredient_id FROM ingredients WHERE name='garlic'), '3', 'cloves'),
(40, (SELECT ingredient_id FROM ingredients WHERE name='tomato paste'), '100', 'g'),
(40, (SELECT ingredient_id FROM ingredients WHERE name='honey'), '2', 'tbsp'),
(40, (SELECT ingredient_id FROM ingredients WHERE name='vinegar'), '1', 'tbsp'),
(40, (SELECT ingredient_id FROM ingredients WHERE name='bread'), '6', 'buns');

-- 41. Caesar Salad
INSERT INTO recipe_ingredients (recipe_id, ingredient_id, quantity, unit) VALUES
(41, (SELECT ingredient_id FROM ingredients WHERE name='lettuce'), '1', 'head'),
(41, (SELECT ingredient_id FROM ingredients WHERE name='parmesan'), '50', 'g'),
(41, (SELECT ingredient_id FROM ingredients WHERE name='bread'), '2', 'slices'),
(41, (SELECT ingredient_id FROM ingredients WHERE name='garlic'), '2', 'cloves'),
(41, (SELECT ingredient_id FROM ingredients WHERE name='lemon juice'), '2', 'tbsp'),
(41, (SELECT ingredient_id FROM ingredients WHERE name='olive oil'), '3', 'tbsp');

-- 42. Pancakes
INSERT INTO recipe_ingredients (recipe_id, ingredient_id, quantity, unit) VALUES
(42, (SELECT ingredient_id FROM ingredients WHERE name='flour'), '200', 'g'),
(42, (SELECT ingredient_id FROM ingredients WHERE name='eggs'), '2', 'whole'),
(42, (SELECT ingredient_id FROM ingredients WHERE name='milk'), '250', 'ml'),
(42, (SELECT ingredient_id FROM ingredients WHERE name='butter'), '30', 'g'),
(42, (SELECT ingredient_id FROM ingredients WHERE name='honey'), '2', 'tbsp');

-- 43. Mac and Cheese
INSERT INTO recipe_ingredients (recipe_id, ingredient_id, quantity, unit) VALUES
(43, (SELECT ingredient_id FROM ingredients WHERE name='pasta'), '400', 'g'),
(43, (SELECT ingredient_id FROM ingredients WHERE name='cheddar cheese'), '250', 'g'),
(43, (SELECT ingredient_id FROM ingredients WHERE name='butter'), '50', 'g'),
(43, (SELECT ingredient_id FROM ingredients WHERE name='milk'), '200', 'ml'),
(43, (SELECT ingredient_id FROM ingredients WHERE name='flour'), '30', 'g');

-- 44. Banana Oat Smoothie
INSERT INTO recipe_ingredients (recipe_id, ingredient_id, quantity, unit) VALUES
(44, (SELECT ingredient_id FROM ingredients WHERE name='banana'), '2', 'whole'),
(44, (SELECT ingredient_id FROM ingredients WHERE name='oats'), '50', 'g'),
(44, (SELECT ingredient_id FROM ingredients WHERE name='yogurt'), '150', 'g'),
(44, (SELECT ingredient_id FROM ingredients WHERE name='honey'), '1', 'tbsp'),
(44, (SELECT ingredient_id FROM ingredients WHERE name='milk'), '200', 'ml');

-- 45. Kung Pao Chicken
INSERT INTO recipe_ingredients (recipe_id, ingredient_id, quantity, unit) VALUES
(45, (SELECT ingredient_id FROM ingredients WHERE name='chicken breast'), '400', 'g'),
(45, (SELECT ingredient_id FROM ingredients WHERE name='bell pepper'), '1', 'whole'),
(45, (SELECT ingredient_id FROM ingredients WHERE name='garlic'), '3', 'cloves'),
(45, (SELECT ingredient_id FROM ingredients WHERE name='ginger'), '1', 'inch'),
(45, (SELECT ingredient_id FROM ingredients WHERE name='soy sauce'), '2', 'tbsp'),
(45, (SELECT ingredient_id FROM ingredients WHERE name='vinegar'), '1', 'tbsp'),
(45, (SELECT ingredient_id FROM ingredients WHERE name='chili powder'), '1', 'tsp');

-- 46. Mapo Tofu
INSERT INTO recipe_ingredients (recipe_id, ingredient_id, quantity, unit) VALUES
(46, (SELECT ingredient_id FROM ingredients WHERE name='tofu'), '400', 'g'),
(46, (SELECT ingredient_id FROM ingredients WHERE name='mushroom'), '100', 'g'),
(46, (SELECT ingredient_id FROM ingredients WHERE name='garlic'), '3', 'cloves'),
(46, (SELECT ingredient_id FROM ingredients WHERE name='ginger'), '1', 'inch'),
(46, (SELECT ingredient_id FROM ingredients WHERE name='soy sauce'), '2', 'tbsp'),
(46, (SELECT ingredient_id FROM ingredients WHERE name='chili powder'), '2', 'tsp'),
(46, (SELECT ingredient_id FROM ingredients WHERE name='sesame oil'), '1', 'tsp');

-- 47. Egg Drop Soup
INSERT INTO recipe_ingredients (recipe_id, ingredient_id, quantity, unit) VALUES
(47, (SELECT ingredient_id FROM ingredients WHERE name='eggs'), '3', 'whole'),
(47, (SELECT ingredient_id FROM ingredients WHERE name='soy sauce'), '1', 'tbsp'),
(47, (SELECT ingredient_id FROM ingredients WHERE name='sesame oil'), '0.5', 'tsp'),
(47, (SELECT ingredient_id FROM ingredients WHERE name='ginger'), '1', 'inch');

-- 48. Vegetable Stir-Fry
INSERT INTO recipe_ingredients (recipe_id, ingredient_id, quantity, unit) VALUES
(48, (SELECT ingredient_id FROM ingredients WHERE name='broccoli'), '150', 'g'),
(48, (SELECT ingredient_id FROM ingredients WHERE name='bell pepper'), '1', 'whole'),
(48, (SELECT ingredient_id FROM ingredients WHERE name='carrot'), '1', 'whole'),
(48, (SELECT ingredient_id FROM ingredients WHERE name='mushroom'), '100', 'g'),
(48, (SELECT ingredient_id FROM ingredients WHERE name='soy sauce'), '2', 'tbsp'),
(48, (SELECT ingredient_id FROM ingredients WHERE name='garlic'), '3', 'cloves'),
(48, (SELECT ingredient_id FROM ingredients WHERE name='ginger'), '1', 'inch'),
(48, (SELECT ingredient_id FROM ingredients WHERE name='sesame oil'), '1', 'tsp');

-- 49. Sweet and Sour Tofu
INSERT INTO recipe_ingredients (recipe_id, ingredient_id, quantity, unit) VALUES
(49, (SELECT ingredient_id FROM ingredients WHERE name='tofu'), '400', 'g'),
(49, (SELECT ingredient_id FROM ingredients WHERE name='bell pepper'), '1', 'whole'),
(49, (SELECT ingredient_id FROM ingredients WHERE name='onion'), '1', 'whole'),
(49, (SELECT ingredient_id FROM ingredients WHERE name='vinegar'), '2', 'tbsp'),
(49, (SELECT ingredient_id FROM ingredients WHERE name='soy sauce'), '1', 'tbsp'),
(49, (SELECT ingredient_id FROM ingredients WHERE name='tomato paste'), '2', 'tbsp'),
(49, (SELECT ingredient_id FROM ingredients WHERE name='flour'), '50', 'g');

-- 50. Fried Rice
INSERT INTO recipe_ingredients (recipe_id, ingredient_id, quantity, unit) VALUES
(50, (SELECT ingredient_id FROM ingredients WHERE name='rice'), '400', 'g'),
(50, (SELECT ingredient_id FROM ingredients WHERE name='eggs'), '2', 'whole'),
(50, (SELECT ingredient_id FROM ingredients WHERE name='carrot'), '1', 'whole'),
(50, (SELECT ingredient_id FROM ingredients WHERE name='corn'), '100', 'g'),
(50, (SELECT ingredient_id FROM ingredients WHERE name='soy sauce'), '2', 'tbsp'),
(50, (SELECT ingredient_id FROM ingredients WHERE name='sesame oil'), '1', 'tsp'),
(50, (SELECT ingredient_id FROM ingredients WHERE name='garlic'), '2', 'cloves');

-- ============================================
-- NUTRITION (per serving, for all 50 recipes)
-- ============================================

INSERT INTO nutrition (recipe_id, calories, protein_g, carbs_g, fat_g, fiber_g) VALUES
(1,  450, 35.0, 12.0, 28.0, 2.0),   -- Butter Chicken
(2,  320, 18.0, 10.0, 22.0, 4.0),   -- Palak Paneer
(3,  260, 12.0, 40.0, 6.0,  10.0),  -- Chana Masala
(4,  280, 18.0, 10.0, 18.0, 2.0),   -- Egg Curry
(5,  220, 14.0, 32.0, 5.0,  8.0),   -- Dal Tadka
(6,  180, 5.0,  28.0, 7.0,  5.0),   -- Aloo Gobi
(7,  520, 30.0, 55.0, 18.0, 2.0),   -- Chicken Biryani
(8,  480, 22.0, 52.0, 20.0, 2.0),   -- Spaghetti Carbonara
(9,  350, 15.0, 42.0, 14.0, 2.0),   -- Margherita Pizza
(10, 380, 10.0, 50.0, 15.0, 2.0),   -- Mushroom Risotto
(11, 220, 12.0, 6.0,  17.0, 1.5),   -- Caprese Salad
(12, 340, 12.0, 48.0, 12.0, 4.0),   -- Pasta Primavera
(13, 520, 38.0, 25.0, 28.0, 2.0),   -- Chicken Parmigiana
(14, 200, 10.0, 30.0, 4.0,  7.0),   -- Minestrone Soup
(15, 380, 30.0, 32.0, 14.0, 5.0),   -- Chicken Tacos
(16, 360, 14.0, 55.0, 10.0, 12.0),  -- Black Bean Burrito Bowl
(17, 160, 2.0,  8.0,  14.0, 6.0),   -- Guacamole
(18, 480, 28.0, 35.0, 24.0, 4.0),   -- Beef Enchiladas
(19, 180, 4.0,  22.0, 9.0,  3.0),   -- Elote
(20, 350, 14.0, 30.0, 20.0, 3.0),   -- Vegetable Quesadilla
(21, 420, 22.0, 50.0, 14.0, 2.0),   -- Pad Thai
(22, 400, 28.0, 12.0, 28.0, 2.0),   -- Green Curry
(23, 150, 18.0, 6.0,  6.0,  1.0),   -- Tom Yum Soup
(24, 320, 5.0,  62.0, 8.0,  2.0),   -- Mango Sticky Rice
(25, 220, 16.0, 12.0, 14.0, 4.0),   -- Thai Basil Tofu Stir-Fry
(26, 200, 8.0,  10.0, 16.0, 2.0),   -- Coconut Lemongrass Soup
(27, 380, 32.0, 30.0, 14.0, 1.0),   -- Chicken Teriyaki
(28, 60,  5.0,  4.0,  2.0,  0.5),   -- Miso Soup
(29, 280, 6.0,  32.0, 15.0, 3.0),   -- Vegetable Tempura
(30, 420, 30.0, 35.0, 16.0, 1.0),   -- Salmon Teriyaki Bowl
(31, 350, 12.0, 48.0, 12.0, 1.5),   -- Egg Fried Rice
(32, 400, 18.0, 45.0, 16.0, 3.0),   -- Tofu Katsu Curry
(33, 180, 6.0,  8.0,  14.0, 2.5),   -- Greek Salad
(34, 380, 15.0, 48.0, 14.0, 8.0),   -- Falafel Wrap
(35, 250, 16.0, 14.0, 15.0, 3.0),   -- Shakshuka
(36, 300, 34.0, 2.0,  18.0, 0.5),   -- Grilled Lemon Herb Salmon
(37, 180, 8.0,  18.0, 10.0, 5.0),   -- Hummus
(38, 320, 14.0, 42.0, 12.0, 8.0),   -- Stuffed Bell Peppers
(39, 550, 32.0, 30.0, 34.0, 2.0),   -- Classic Cheeseburger
(40, 420, 30.0, 35.0, 16.0, 1.5),   -- BBQ Pulled Chicken
(41, 220, 8.0,  12.0, 16.0, 2.0),   -- Caesar Salad
(42, 320, 8.0,  45.0, 12.0, 1.5),   -- Pancakes
(43, 480, 18.0, 50.0, 22.0, 2.0),   -- Mac and Cheese
(44, 210, 8.0,  35.0, 5.0,  4.0),   -- Banana Oat Smoothie
(45, 350, 28.0, 15.0, 18.0, 2.0),   -- Kung Pao Chicken
(46, 220, 14.0, 10.0, 14.0, 2.0),   -- Mapo Tofu
(47, 80,  6.0,  4.0,  4.0,  0.0),   -- Egg Drop Soup
(48, 120, 4.0,  12.0, 6.0,  4.0),   -- Vegetable Stir-Fry
(49, 280, 14.0, 22.0, 14.0, 3.0),   -- Sweet and Sour Tofu
(50, 320, 10.0, 48.0, 10.0, 2.0);   -- Fried Rice
