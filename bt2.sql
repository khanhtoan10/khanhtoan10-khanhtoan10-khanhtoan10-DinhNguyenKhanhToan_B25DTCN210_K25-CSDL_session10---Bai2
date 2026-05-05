CREATE DATABASE ss10bt2;
USE ss10bt2;

CREATE TABLE Patients (
    id INT AUTO_INCREMENT PRIMARY KEY,
    Full_Name VARCHAR(255),
    Phone VARCHAR(20),
    Age INT,
    Address VARCHAR(255)
);

DELIMITER //
CREATE PROCEDURE SeedPatients()
BEGIN
    DECLARE i INT DEFAULT 1;
    SET autocommit = 0; 
    WHILE i <= 500000 DO
        INSERT INTO Patients (Full_Name, Phone, Age, Address)
        VALUES (CONCAT('Patient ', i), CONCAT('090', LPAD(i, 7, '0')), FLOOR(RAND()*100), 'Ha Noi');
        IF (i % 10000 = 0) THEN 
            COMMIT; 
        END IF;
        SET i = i + 1;
    END WHILE;
    COMMIT;
    SET autocommit = 1;
END //
DELIMITER ;

CALL SeedPatients();

SELECT * FROM Patients WHERE Phone = '09000450000';
EXPLAIN SELECT * FROM Patients WHERE Phone = '09000450000';

CREATE INDEX idx_phone ON Patients(Phone);

SELECT * FROM Patients WHERE Phone = '09000450000';
EXPLAIN SELECT * FROM Patients WHERE Phone = '09000450000';

DELIMITER //
CREATE PROCEDURE TestInsertSpeed()
BEGIN
    DECLARE i INT DEFAULT 1;
    WHILE i <= 1000 DO
        INSERT INTO Patients (Full_Name, Phone, Age, Address)
        VALUES ('New Patient', '0123456789', 30, 'Hanoi');
        SET i = i + 1;
    END WHILE;
END //
DELIMITER ;

CALL TestInsertSpeed();