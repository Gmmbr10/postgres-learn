CREATE TABLE person (
	id BIGSERIAL NOT NULL PRIMARY KEY,
	name VARCHAR(50) NOT NULL,
	email VARCHAR(50),
	gender CHAR(1) NOT NULL,
	date_of_birth DATE NOT NULL,
	country_of_birth VARCHAR(50) NOT NULL
);

CREATE TABLE car (
	id BIGSERIAL NOT NULL PRIMARY KEY,
	make VARCHAR(50) NOT NULL,
	model VARCHAR(50) NOT NULL,
	price NUMERIC(19,2) NOT NULL
);

ALTER TABLE person ADD COLUMN car_id BIGINT REFERENCES car (id);
ALTER TABLE person ADD CONSTRAINT check_gender CHECK (gender = 'F' or gender = 'M');
ALTER TABLE person ADD CONSTRAINT unique_email UNIQUE (email);
ALTER TABLE person ADD CONSTRAINT unique_car_id UNIQUE (car_id);

INSERT INTO person (name, email, gender, date_of_birth, country_of_birth) values ('Coretta Blaksland', 'cblaksland0@altervista.org', 'F', '1996-06-08', 'Mozambique');
INSERT INTO person (name, email, gender, date_of_birth, country_of_birth) values ('Shelden Slatcher', 'sslatcher1@disqus.com', 'M', '2009-05-08', 'Brazil');
INSERT INTO person (name, email, gender, date_of_birth, country_of_birth) values ('Jedediah Storrock', 'jstorrock2@sohu.com', 'M', '2012-03-06', 'Venezuela');

INSERT INTO car (make, model, price) VALUES ('Toyota', 'Sienna', '741918.92');
INSERT INTO car (make, model, price) VALUES ('Chevrolet', 'Monte Carlo', '968723.34');

UPDATE person SET car_id = 1 WHERE id = 2;
UPDATE person SET car_id = 2 WHERE id = 3;