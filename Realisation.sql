DROP DATABASE IF EXISTS blog_solicode_db;
CREATE DATABASE blog_solicode_db;
USE blog_solicode_db;

-- Table users
CREATE TABLE users (
    user_id INT AUTO_INCREMENT PRIMARY KEY,
    username VARCHAR(50) NOT NULL,
    email VARCHAR(100) NOT NULL UNIQUE,
    birth_date DATE NOT NULL
);

-- Table categories
CREATE TABLE categories (
    category_id INT AUTO_INCREMENT PRIMARY KEY,
    category_name VARCHAR(50) NOT NULL
);

-- Table posts
CREATE TABLE posts (
    post_id INT AUTO_INCREMENT PRIMARY KEY,
    title VARCHAR(100) NOT NULL,
    content TEXT NOT NULL,
    post_date DATE NOT NULL,
    status ENUM('published','draft') NOT NULL DEFAULT 'draft',
    user_id INT,
    category_id INT,
    FOREIGN KEY (user_id) REFERENCES users(user_id),
    FOREIGN KEY (category_id) REFERENCES categories(category_id)
);

-- Table comments
CREATE TABLE comments (
    comment_id INT AUTO_INCREMENT PRIMARY KEY,
    comment_text TEXT NOT NULL,
    comment_date DATE NOT NULL,
    user_id INT,
    post_id INT,
    FOREIGN KEY (user_id) REFERENCES users(user_id),
    FOREIGN KEY (post_id) REFERENCES posts(post_id)
);


-- INDEXES POUR RAPIDITE

ALTER TABLE users ADD INDEX idx_user_email (email);
ALTER TABLE posts ADD INDEX idx_post_user (user_id);
ALTER TABLE posts ADD INDEX idx_post_category (category_id);
ALTER TABLE comments ADD INDEX idx_comment_user (user_id);
ALTER TABLE comments ADD INDEX idx_comment_post (post_id);
