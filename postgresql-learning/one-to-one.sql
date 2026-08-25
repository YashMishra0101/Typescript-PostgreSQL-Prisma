CREATE TABLE users(
    user_id SERIAL PRIMARY KEY,
    userName VARCHAR(50) NOT NULL,
    email VARCHAR(50) UNIQUE NOT NULL
);

CREATE TABLE user_profiles(
    profile_id SERIAL PRIMARY KEY,
    user_id INTEGER UNIQUE NOT NULL, 
    bio TEXT,
    date_of_birth DATE,
    FOREIGN KEY(user_id) 
    REFERENCES users(user_id) 
    user_profiles.user_id
          ↓
          ↓ references
          ↓
    users.user_id
);

INSERT INTO users (username, email)
VALUES
('yashu', 'yashu@example.com'),
('rahul', 'rahul@example.com'),
('priya', 'priya@example.com');

INSERT INTO user_profiles
(user_id, bio, date_of_birth)
VALUES
(1, 'Full Stack Developer', '2000-05-15'),
(2, 'Software Engineer', '1999-08-20'),
(3, 'UI Designer', '2001-02-10');




-------------------------------------------

user_id INTEGER UNIQUE NOT NULL, ---This column is going to store the ID of the user whose profile this is.


FOREIGN KEY(user_id) ---This tells PostgreSQL user_id in this table is a foreign key, In other words, PostgreSQL should treat this column as a relationship/reference to another table.


REFERENCES users(user_id) 
 ---This tells PostgreSQL exactly where the foreign key points
    user_profiles.user_id
          ↓
          ↓ references
          ↓
    users.user_id