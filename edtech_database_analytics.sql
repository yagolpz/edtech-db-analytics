-- DATABASE STRUCTURE
CREATE TABLE users (
    user_id INT AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(100),
    country VARCHAR(50),
    registration_date DATE
);

CREATE TABLE courses (
    course_id INT AUTO_INCREMENT PRIMARY KEY,
    title VARCHAR(150),
    category VARCHAR(100),
    price DECIMAL(10,2),
    duration_hours INT
);

CREATE TABLE enrollments (
    enrollment_id INT AUTO_INCREMENT PRIMARY KEY,
    user_id INT,
    course_id INT,
    enrollment_date DATE,
    price_paid DECIMAL(10,2),
    payment_method VARCHAR(50),
    FOREIGN KEY (user_id) REFERENCES users(user_id),
    FOREIGN KEY (course_id) REFERENCES courses(course_id)
);

CREATE TABLE progress (
    progress_id INT AUTO_INCREMENT PRIMARY KEY,
    user_id INT,
    course_id INT,
    completion_percentage INT,
    last_activity_date DATE,
    FOREIGN KEY (user_id) REFERENCES users(user_id),
    FOREIGN KEY (course_id) REFERENCES courses(course_id)
);


-- DATA INSIGHTS & QUERIES

-- Query 1: Total Revenue
SELECT SUM(price_paid) AS total_revenue 
FROM enrollments;

-- Query 2: Transactions and Revenue by Payment Method
SELECT payment_method, COUNT(*) AS total_transactions, SUM(price_paid) AS revenue_by_method
FROM enrollments
GROUP BY payment_method
ORDER BY revenue_by_method DESC;

-- Query 3: Course Performance
SELECT 
    c.title, 
    c.category, 
    COUNT(e.enrollment_id) AS total_enrolled, 
    SUM(e.price_paid) AS total_revenue
FROM courses c
INNER JOIN enrollments e ON c.course_id = e.course_id
GROUP BY c.course_id, c.title, c.category
ORDER BY total_revenue DESC;

-- Query 4: Churn Risk Assessment
SELECT 
    u.name, 
    u.country, 
    p.completion_percentage, 
    p.last_activity_date
FROM users u
INNER JOIN progress p ON u.user_id = p.user_id
WHERE p.completion_percentage < 50 
  AND p.last_activity_date < '2026-02-01';