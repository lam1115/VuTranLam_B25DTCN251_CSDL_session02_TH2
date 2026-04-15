CREATE DATABASE user_management1;
USE user_management1;

CREATE TABLE persons (
	personId INT PRIMARY KEY,
    lastName VARCHAR(255) NOT NULL,
    firstName VARCHAR(255) NOT NULL,
    email VARCHAR(100) UNIQUE,
    address VARCHAR(255),
    city VARCHAR(255)
);

ALTER TABLE persons
ADD phone CHAR(10),
DROP COLUMN city;

CREATE TABLE hobbies (
	id INT PRIMARY KEY,
    nameHobbies VARCHAR(100) CHECK(nameHobbies > 4),
    personId INT NOT NULL UNIQUE,
    FOREIGN KEY (personId) references persons(personId)
);