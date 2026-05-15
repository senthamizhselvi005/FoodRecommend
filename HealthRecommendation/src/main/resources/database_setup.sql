-- =============================================
-- HealthCare+ ENHANCED Database Setup Script
-- Run this in MySQL Workbench
-- =============================================

CREATE DATABASE IF NOT EXISTS health_recommendation;
USE health_recommendation;

-- =============================================
-- TABLE: admins
-- =============================================
CREATE TABLE IF NOT EXISTS admins (
    admin_id INT AUTO_INCREMENT PRIMARY KEY,
    username VARCHAR(100) NOT NULL UNIQUE,
    email VARCHAR(150) NOT NULL UNIQUE,
    password VARCHAR(255) NOT NULL,
    full_name VARCHAR(100),
    otp VARCHAR(10)
);

-- =============================================
-- TABLE: users
-- =============================================
CREATE TABLE IF NOT EXISTS users (
    user_id INT AUTO_INCREMENT PRIMARY KEY,
    full_name VARCHAR(100) NOT NULL,
    email VARCHAR(150) NOT NULL UNIQUE,
    password VARCHAR(255) NOT NULL,
    age INT,
    gender VARCHAR(10),
    height DOUBLE,
    weight DOUBLE,
    profession VARCHAR(100),
    food_preference VARCHAR(20),
    health_condition VARCHAR(100),
    bmi DOUBLE,
    bmi_category VARCHAR(30),
    otp VARCHAR(10),
    is_active BOOLEAN DEFAULT TRUE,
    profile_image VARCHAR(255)
);

-- =============================================
-- TABLE: food_items
-- =============================================
CREATE TABLE IF NOT EXISTS food_items (
    food_id INT AUTO_INCREMENT PRIMARY KEY,
    food_name VARCHAR(100) NOT NULL,
    category VARCHAR(20),
    calories DOUBLE,
    protein DOUBLE,
    carbohydrates DOUBLE,
    fat DOUBLE,
    suitable_for VARCHAR(100),
    suitable_profession VARCHAR(150),
    meal_type VARCHAR(30),
    description TEXT,
    image_name VARCHAR(255),
    image_type VARCHAR(100),
    image_data MEDIUMBLOB
);

-- =============================================
-- TABLE: doctors
-- =============================================
CREATE TABLE IF NOT EXISTS doctors (
    doctor_id INT AUTO_INCREMENT PRIMARY KEY,
    doctor_name VARCHAR(100) NOT NULL,
    specialization VARCHAR(100),
    hospital VARCHAR(150),
    location VARCHAR(150),
    contact VARCHAR(20),
    email VARCHAR(150),
    suitable_for VARCHAR(100),
    experience INT,
    rating DOUBLE,
    available_days VARCHAR(100),
    hospital_link VARCHAR(255),
    image_name VARCHAR(255),
    image_type VARCHAR(100),
    image_data MEDIUMBLOB
);

-- =============================================
-- TABLE: restaurants
-- =============================================
CREATE TABLE IF NOT EXISTS restaurants (
    restaurant_id INT AUTO_INCREMENT PRIMARY KEY,
    restaurant_name VARCHAR(150) NOT NULL,
    location VARCHAR(200),
    food_type VARCHAR(50),
    health_category VARCHAR(100),
    contact VARCHAR(20),
    email VARCHAR(150),
    rating DOUBLE,
    opening_hours VARCHAR(100),
    suitable_for VARCHAR(100),
    website_link VARCHAR(255),
    description TEXT,
    image_name VARCHAR(255),
    image_type VARCHAR(100),
    image_data MEDIUMBLOB
);

-- =============================================
-- TABLE: health_profiles
-- =============================================
CREATE TABLE IF NOT EXISTS health_profiles (
    profile_id INT AUTO_INCREMENT PRIMARY KEY,
    user_id INT,
    bmi DOUBLE,
    bmi_category VARCHAR(30),
    health_condition VARCHAR(100),
    recommended_calories DOUBLE,
    activity_level VARCHAR(50),
    notes TEXT
);

-- =============================================
-- TABLE: health_tips
-- =============================================
CREATE TABLE IF NOT EXISTS health_tips (
    tip_id INT AUTO_INCREMENT PRIMARY KEY,
    condition_tag VARCHAR(50),
    tip_text TEXT,
    icon VARCHAR(10),
    category VARCHAR(50)
);

-- =============================================
-- TABLE: chatbot_queries
-- =============================================
CREATE TABLE IF NOT EXISTS chatbot_queries (
    query_id INT AUTO_INCREMENT PRIMARY KEY,
    keyword VARCHAR(100) NOT NULL,
    response TEXT NOT NULL,
    category VARCHAR(50)
);

-- =============================================
-- NEW TABLE: bmi_history (BMI Tracker)
-- =============================================
CREATE TABLE IF NOT EXISTS bmi_history (
    id INT AUTO_INCREMENT PRIMARY KEY,
    user_id INT NOT NULL,
    bmi DOUBLE NOT NULL,
    weight DOUBLE,
    height DOUBLE,
    bmi_category VARCHAR(30),
    recorded_date DATETIME DEFAULT NOW(),
    INDEX idx_user_date (user_id, recorded_date)
);

-- =============================================
-- NEW TABLE: calorie_log (Calorie Tracker)
-- =============================================
CREATE TABLE IF NOT EXISTS calorie_log (
    log_id INT AUTO_INCREMENT PRIMARY KEY,
    user_id INT NOT NULL,
    food_name VARCHAR(100),
    calories DOUBLE DEFAULT 0,
    protein DOUBLE DEFAULT 0,
    carbohydrates DOUBLE DEFAULT 0,
    fat DOUBLE DEFAULT 0,
    meal_type VARCHAR(30),
    log_date DATE DEFAULT (CURRENT_DATE),
    logged_at DATETIME DEFAULT NOW(),
    INDEX idx_user_date (user_id, log_date)
);

-- =============================================
-- ADMIN ACCOUNT (password = admin123)
-- =============================================
INSERT INTO admins (username, email, password, full_name) VALUES
('admin', 'admin@healthcare.com', '$2a$12$LQv3c1yqBWVHxkd0LHAkCOYz6TtxMQJqhN8/LewdBPj6hsxq7jqC2', 'System Administrator');

-- =============================================
-- FOOD ITEMS (35 items — profession + condition aware)
-- suitable_for: Diabetes | Hypertension | Obesity | Thyroid | All
-- suitable_profession: All | Software Engineer | Athlete | Construction Worker | Teacher | Doctor | Nurse | Farmer | Accountant | Officer
-- =============================================
INSERT INTO food_items (food_name, category, calories, protein, carbohydrates, fat, suitable_for, suitable_profession, meal_type, description) VALUES

-- BREAKFAST (10)
('Oatmeal with Mixed Berries','Veg',320,12,54,6,'Diabetes','All','Breakfast','Low-GI steel-cut oats with antioxidant-rich berries. Soluble fiber slows glucose absorption — ideal first meal for diabetics. Keeps blood sugar stable for 3-4 hours.'),
('Idli with Sambar and Chutney','Veg',200,8,38,2,'Hypertension','All','Breakfast','Fermented, steamed South Indian breakfast. Zero added salt, rich in probiotics. Potassium from sambar vegetables supports blood pressure management.'),
('Boiled Eggs with Whole Wheat Toast','Non-Veg',280,18,28,10,'All','All','Breakfast','Complete protein breakfast with complex carbohydrates. Choline in eggs supports brain health. Suitable for all health conditions.'),
('Avocado Toast on Multigrain Bread','Veg',310,9,32,18,'All','Software Engineer','Breakfast','Healthy monounsaturated fats with complex carbs. Keeps desk workers energized without afternoon crash. Rich in potassium and B vitamins.'),
('Vegetable Upma with Peanuts','Veg',250,9,40,7,'Obesity','All','Breakfast','Light semolina dish loaded with fiber-rich vegetables and protein from peanuts. Low fat, highly filling — excellent for calorie-controlled weight loss.'),
('Poha with Vegetables and Lemon','Veg',240,6,46,5,'Diabetes','All','Breakfast','Flattened rice with low glycemic index. Adding lemon further reduces GI. Cumin and curry leaves aid digestion and insulin sensitivity.'),
('Egg White Omelette with Spinach','Non-Veg',150,22,4,3,'Obesity','Athlete','Breakfast','Ultra-high protein, very low calorie. Zero cholesterol with iron-rich spinach. Perfect for athletes and aggressive weight loss programs.'),
('Banana Oat Smoothie with Flaxseed','Veg',260,8,48,5,'Thyroid','All','Breakfast','Selenium-boosting smoothie with flaxseed. Banana provides iodine. The combination supports thyroid hormone production effectively.'),
('Moong Dal Chilla (Lentil Pancake)','Veg',210,14,28,5,'Diabetes','All','Breakfast','Protein-rich green lentil pancake with very low glycemic index. Controls blood sugar far better than regular wheat dosa.'),
('Ragi Porridge with Jaggery','Veg',290,7,56,3,'Hypertension','Construction Worker','Breakfast','Finger millet is rich in calcium and iron. Provides sustained energy for physically demanding work. Jaggery is a mineral-rich alternative to sugar.'),

-- LUNCH (13)
('Brown Rice with Moong Dal','Veg',380,16,68,4,'Hypertension','All','Lunch','High-fiber whole grain rice with light lentils. Brown rice provides magnesium which relaxes blood vessels. Very low sodium combination.'),
('Grilled Chicken Breast with Quinoa','Non-Veg',420,42,32,10,'Obesity','Athlete','Lunch','Complete protein meal with all 9 essential amino acids from quinoa. Grilled chicken is the leanest protein. Perfect post-workout recovery meal.'),
('Dal Tadka with Jowar Roti','Veg',340,15,50,8,'Diabetes','All','Lunch','Yellow lentil curry with sorghum flatbread — both have very low glycemic index. High protein + fiber keeps blood sugar stable 4-5 hours.'),
('Grilled Salmon with Steamed Broccoli','Non-Veg',390,40,12,16,'Thyroid','All','Lunch','Salmon provides selenium (45mcg per serving) + omega-3 critical for thyroid hormone conversion. Broccoli cooked to reduce goitrogens.'),
('Palak Paneer with Multigrain Roti','Veg',360,20,28,18,'All','All','Lunch','Iron from spinach + calcium and protein from paneer. Vitamin C in spinach enhances iron absorption. Excellent balanced vegetarian lunch.'),
('Rajma with Brown Rice','Veg',420,18,72,5,'Hypertension','All','Lunch','Kidney beans are highest potassium legumes (600mg per cup). Potassium directly counteracts sodium and lowers blood pressure.'),
('Tuna Salad Whole Wheat Wrap','Non-Veg',320,30,28,8,'Thyroid','All','Lunch','Tuna is among richest selenium sources (92mcg per 85g). Combined with whole wheat wrap for iodine. Excellent complete meal for thyroid patients.'),
('Chicken and Vegetable Stir Fry','Non-Veg',280,35,14,8,'Obesity','All','Lunch','High protein, very low carb meal. Only 280 calories but extremely filling. Ideal for aggressive calorie restriction in obesity management.'),
('Chole with Whole Wheat Roti','Veg',410,17,60,9,'All','Teacher','Lunch','Chickpeas provide long-lasting energy — perfect for teachers on their feet all day. Rich in iron and B vitamins for cognitive function.'),
('Sambar with Mixed Vegetables and Rice','Veg',350,12,62,4,'Hypertension','All','Lunch','Tamarind-based sambar with 8-10 vegetables provides potassium, magnesium and fiber. Ensures wide micronutrient coverage for heart health.'),
('Egg Curry with Brown Rice','Non-Veg',400,22,54,12,'All','Doctor','Lunch','Complete protein from eggs with complex carbohydrates. Balanced for busy healthcare professionals needing sustained mental and physical energy.'),
('Lobia (Black-Eyed Peas) Curry','Veg',300,14,48,5,'Obesity','All','Lunch','Black-eyed peas are extremely high in fiber (8g per cup) keeping you full for hours. One of the best legumes for satiety-based weight management.'),
('Mackerel Fish Curry with Brown Rice','Non-Veg',440,35,52,12,'Thyroid','Construction Worker','Lunch','Mackerel is exceptionally rich in iodine and selenium — both critical for thyroid hormone production. High protein for demanding professions.'),

-- DINNER (8)
('Steamed Fish with Stir-Fried Vegetables','Non-Veg',260,32,14,7,'All','All','Dinner','Light evening protein with micronutrient-dense vegetables. Easy to digest before sleep. Low sodium, low fat — suitable for all conditions.'),
('Methi Dal (Fenugreek Lentils)','Veg',220,13,32,4,'Diabetes','All','Dinner','Fenugreek seeds contain galactomannan fiber which significantly reduces post-meal blood glucose. Studies show 30% blood sugar reduction.'),
('Paneer Bhurji with Whole Wheat Roti','Veg',340,24,26,16,'All','All','Dinner','Scrambled cottage cheese — high protein vegetarian dinner. Calcium and protein support bone health. Low-GI wheat roti for slow carb release.'),
('Chicken Clear Soup','Non-Veg',120,18,5,3,'All','All','Dinner','Ultra-light protein-rich soup with anti-inflammatory properties. Collagen supports joint health. Ideal for minimal calories at dinner.'),
('Baked Salmon with Asparagus','Non-Veg',320,38,10,14,'Thyroid','All','Dinner','Selenium-rich dinner. Asparagus adds folate and prebiotic fiber. Baking preserves all omega-3 content critical for thyroid T4 to T3 conversion.'),
('Vegetable Khichdi with Ghee','Veg',300,10,52,7,'All','All','Dinner','One-pot rice and lentil dish — naturally balanced protein and carbs. Small amount of ghee aids fat-soluble vitamin absorption. Easy to digest.'),
('Mushroom and Spinach Stir Fry with Tofu','Veg',220,18,14,10,'Obesity','All','Dinner','Extremely low calorie, high protein dinner. Mushrooms are the only plant-based source of vitamin D. Tofu provides complete soy protein.'),
('Oats Upma with Mixed Vegetables','Veg',240,9,38,6,'Diabetes','Software Engineer','Dinner','Light oat-based savory dinner with very low GI. Perfect for sedentary lifestyles. Beta-glucan in oats stabilizes overnight blood sugar.'),

-- SNACKS (9)
('Mixed Unsalted Nuts and Seeds','Veg',180,6,8,16,'Hypertension','All','Snack','Almonds, walnuts, pumpkin seeds. Magnesium relaxes arterial walls. Walnuts reduce blood pressure by 3-5 mmHg.'),
('Brazil Nuts (4-5 pieces)','Veg',130,3,2,13,'Thyroid','All','Snack','World best selenium source. Just 2-3 Brazil nuts provide 100% of daily selenium requirement for thyroid hormone production.'),
('Apple with Almond Butter','Veg',200,6,25,10,'Diabetes','All','Snack','Apple quercetin slows glucose absorption. Almond butter adds healthy fat reducing glycemic response. Very low glycemic load — ideal diabetic snack.'),
('Boiled Moong Sprouts with Lemon','Veg',80,8,12,0.5,'Obesity','All','Snack','Only 80 calories but provides 8g protein. Sprouting increases nutrient availability by 30%. Most nutrient-dense lowest-calorie snack.'),
('Banana with Peanut Butter','Veg',220,7,28,9,'All','Athlete','Snack','Classic pre/post workout snack. Banana fast carbs replenish glycogen. Peanut butter adds protein. Potassium prevents muscle cramps.'),
('Cucumber and Carrot with Hummus','Veg',100,5,14,3,'All','All','Snack','Light refreshing snack with fiber and protein from chickpea hummus. Very low calorie and filling. Suitable for all health conditions.'),
('Greek Yogurt with Walnuts and Honey','Veg',200,17,18,7,'All','Software Engineer','Snack','Probiotic-rich yogurt with brain-boosting walnuts. DHA in walnuts improves cognitive function for desk workers. 17g protein per serving.'),
('Roasted Chickpeas (Chana)','Veg',160,9,24,3,'Obesity','All','Snack','Crunchy satisfying snack. Only 160 calories, keeps you full 2+ hours. Perfect healthy replacement for chips or cookies.'),
('Dates with Almonds (3+5)','Veg',170,4,32,6,'All','Nurse','Snack','Quick natural energy for shift workers. Dates provide instant glucose. Almonds slow absorption preventing sugar crash. Perfect for night shift.');

-- =============================================
-- DOCTORS (12)
-- =============================================
INSERT INTO doctors (doctor_name, specialization, hospital, location, contact, email, suitable_for, experience, rating, available_days) VALUES
('Dr. Priya Sharma','Endocrinologist','Apollo Hospitals','Chennai','9876543210','priya@apollo.com','Diabetes',15,4.8,'Mon-Fri'),
('Dr. Ramesh Kumar','Cardiologist','Fortis Healthcare','Bangalore','9876543211','ramesh@fortis.com','Hypertension',20,4.9,'Mon-Sat'),
('Dr. Meera Nair','Nutritionist','Narayana Health','Hyderabad','9876543212','meera@narayana.com','Obesity',10,4.7,'Tue-Sat'),
('Dr. Arjun Singh','Endocrinologist','AIIMS Delhi','New Delhi','9876543213','arjun@aiims.com','Thyroid',18,4.9,'Mon-Fri'),
('Dr. Kavitha Reddy','Diabetologist','Rainbow Hospitals','Hyderabad','9876543214','kavitha@rainbow.com','Diabetes',12,4.6,'Mon-Fri'),
('Dr. Sundar Raj','Cardiologist','SRM Medical College','Chennai','9876543215','sundar@srm.com','Hypertension',14,4.7,'Mon-Sat'),
('Dr. Anitha Bose','Bariatric Surgeon','Manipal Hospitals','Mumbai','9876543216','anitha@manipal.com','Obesity',16,4.8,'Wed-Sun'),
('Dr. Venkat Raman','Endocrinologist','Kauvery Hospital','Chennai','9876543217','venkat@kauvery.com','Thyroid',22,4.9,'Mon-Fri'),
('Dr. Supriya Iyer','Diabetologist','Max Healthcare','Delhi','9876543218','supriya@max.com','Diabetes',11,4.5,'Mon-Fri'),
('Dr. Aravind Pillai','Cardiologist','Amrita Institute','Kochi','9876543219','aravind@amrita.com','Hypertension',19,4.8,'Mon-Sat'),
('Dr. Lakshmi Devi','Nutritionist','Cloudnine Hospitals','Bangalore','9876543220','lakshmi@cloudnine.com','Obesity',8,4.6,'Mon-Fri'),
('Dr. Kartik Menon','Endocrinologist','Aster CMI','Bangalore','9876543221','kartik@aster.com','Thyroid',13,4.7,'Tue-Sat');

-- =============================================
-- RESTAURANTS (10)
-- =============================================
INSERT INTO restaurants (restaurant_name, location, food_type, health_category, contact, email, rating, opening_hours, suitable_for, description) VALUES
('Green Bowl Kitchen','Anna Nagar, Chennai','Veg','Organic, Low-Calorie','9944001122','info@greenbowl.com',4.7,'8 AM - 10 PM','All','Farm-to-table organic restaurant with diabetic-friendly, low-GI menu options curated by nutritionists.'),
('Fit Bites Cafe','Koramangala, Bangalore','Both','Diabetic-Friendly, Low-GI','9944001123','info@fitbites.com',4.6,'7 AM - 9 PM','Diabetes','Calorie-counted meals designed by certified diabetologists. All items have glycemic index listed.'),
('Heart Healthy Foods','Banjara Hills, Hyderabad','Veg','Low-Sodium, DASH Diet','9944001124','info@hearthealthy.com',4.8,'9 AM - 9 PM','Hypertension','Zero added salt cooking. Every dish follows heart-healthy DASH diet guidelines.'),
('NutriMax Restaurant','Andheri, Mumbai','Both','High-Protein, Low-Calorie','9944001125','info@nutrimax.com',4.5,'8 AM - 11 PM','Obesity','Portion-controlled, macro-balanced meals for effective weight management. Calorie counts on every item.'),
('Thyroid Wellness Cafe','Vadapalani, Chennai','Veg','Thyroid-Friendly, Selenium-Rich','9944001126','info@thyroidcafe.com',4.4,'8 AM - 8 PM','Thyroid','Selenium and iodine-rich meals specifically formulated for thyroid health support.'),
('Wellness Garden','JP Nagar, Bangalore','Both','Organic, Gluten-Free','9944001127','info@wellnessgarden.com',4.9,'7 AM - 10 PM','All','Award-winning healthy restaurant. Customized menus with full nutrition information.'),
('Pure Greens','T. Nagar, Chennai','Veg','Diabetic-Friendly, Vegan','9944001128','info@puregreens.com',4.5,'8 AM - 9 PM','Diabetes','100% plant-based diabetic-friendly restaurant. Low-GI ingredients in every dish.'),
('The Healthy Bowl','Jubilee Hills, Hyderabad','Both','High-Protein, Keto-Friendly','9944001129','info@healthybowl.com',4.6,'9 AM - 10 PM','Obesity','Macro-focused meals for fitness enthusiasts. High protein, controlled carbs.'),
('Cardiac Care Kitchen','Velachery, Chennai','Veg','Low-Sodium, Heart-Healthy','9944001130','info@cardiackitchen.com',4.7,'8 AM - 9 PM','Hypertension','Cardiology-approved menu with no added salt and omega-3 rich heart-protective ingredients.'),
('Nature''s Plate','Indiranagar, Bangalore','Veg','Organic, Thyroid-Friendly','9944001131','info@naturesplate.com',4.8,'7:30 AM - 9:30 PM','Thyroid','Certified organic restaurant with iodine and selenium-rich menu for thyroid management.');

-- =============================================
-- CHATBOT DATA (20 Q&A)
-- =============================================
INSERT INTO chatbot_queries (keyword, response, category) VALUES
('diabetes food','For diabetes, focus on low-GI foods: oats, vegetables, legumes, whole grains. Avoid white rice, sugary drinks, and processed foods. Eat small, frequent meals every 3-4 hours.','health'),
('hypertension diet','For hypertension, follow the DASH diet: reduce salt below 1500mg/day, eat potassium-rich foods (bananas, spinach, avocados). Limit alcohol and avoid processed food.','health'),
('thyroid foods','For thyroid health, eat selenium-rich foods (Brazil nuts, eggs, tuna), iodine sources (seafood, dairy, iodized salt), and zinc-rich foods. Limit raw cruciferous vegetables.','health'),
('obesity weight loss','For weight loss: create a 500 calorie deficit daily, eat high-fiber vegetables, lean protein, and avoid sugary drinks. Drink 3 litres water daily. Exercise 45 min/day.','health'),
('exercise routine','Recommended: 150 min moderate cardio/week (brisk walk, cycling), plus 2-3 strength training sessions. Start with 20 min/day and gradually increase.','exercise'),
('protein vegetarian','Top vegetarian protein sources: lentils (9g/100g), chickpeas, tofu, paneer, Greek yogurt (17g/cup), quinoa, edamame, hemp seeds. Aim for 0.8-1g per kg body weight.','food'),
('blood sugar control','To control blood sugar: eat every 3-4 hours, choose low-GI foods, avoid skipping meals, exercise after eating. Monitor levels regularly and stay hydrated.','diabetes'),
('heart healthy diet','Heart-healthy tips: reduce saturated fat, eat omega-3 rich fish twice a week, increase fiber, choose olive oil, eat 5 servings of fruits and vegetables daily.','hypertension'),
('bmi normal range','BMI categories: Below 18.5 Underweight, 18.5-24.9 Normal, 25-29.9 Overweight, 30+ Obese. Calculate: Weight(kg) / Height(m)².','general'),
('calorie tracker','Use our Calorie Tracker feature to log your daily meals! Click on Calorie Tracker in the sidebar. You can add foods from presets or enter custom items and track macros.','general'),
('bmi history','Your BMI history is available in the BMI Calculator page. Every time you update your profile, your BMI is automatically saved. You can view a chart of your BMI trend!','general'),
('stress management','Manage stress through: 10 min daily meditation, deep breathing (4-7-8 technique), regular exercise, adequate sleep, journaling, and limiting news/social media.','wellness'),
('daily water intake','Drink 2-3 litres (8-12 glasses) of water daily. Increase if exercising or in hot weather. Proper hydration boosts metabolism by 24-30%.','wellness'),
('foods avoid diabetes','Avoid for diabetes: white rice, white bread, sugary drinks, fruit juices, candy, pastries, fried foods, full-fat dairy, and processed meats. These spike blood glucose rapidly.','diabetes'),
('potassium foods','High potassium foods for hypertension: bananas (422mg), sweet potatoes (694mg), spinach (558mg), avocado (975mg), beans (600mg). These help lower blood pressure naturally.','hypertension'),
('selenium thyroid','Brazil nuts are richest selenium source — 2-3 nuts provide entire daily requirement. Other sources: tuna (92mcg/85g), eggs, sunflower seeds, shiitake mushrooms.','thyroid'),
('meal plan obesity','Obesity meal plan: Breakfast: Oatmeal + eggs. Lunch: Grilled chicken salad. Dinner: Baked fish + steamed vegetables. Snacks: Cucumber hummus, mixed nuts (small portion).','obesity'),
('calorie count','Daily calorie needs: Sedentary adult 1800-2000 kcal. Active adult 2200-2500 kcal. Athletes 2800-3500 kcal. For weight loss subtract 500 kcal. For gain add 500 kcal.','general'),
('post workout food','Post-workout: eat within 30-45 minutes. Combine protein (chicken, eggs) + carbs (banana, rice, sweet potato) to replenish glycogen and repair muscles.','exercise'),
('inflammation foods','Anti-inflammatory foods: turmeric, ginger, berries, fatty fish, leafy greens, olive oil, nuts, tomatoes. Reduce: processed foods, refined sugar, trans fats, and alcohol.','wellness');

-- =============================================
-- Verify
-- =============================================
SELECT 'Food items' as type, COUNT(*) as count FROM food_items
UNION SELECT 'Doctors', COUNT(*) FROM doctors
UNION SELECT 'Restaurants', COUNT(*) FROM restaurants
UNION SELECT 'Chatbot QA', COUNT(*) FROM chatbot_queries;
