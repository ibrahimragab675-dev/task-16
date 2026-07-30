GO
select * 
from [dbo].[doctors]

GO

SELECT * 
FROM patients 
ORDER BY age ASC

GO

SELECT * 
FROM patients
ORDER BY [UR_number]
OFFSET 4 ROWS
FETCH NEXT 10 ROWS ONLY

GO

SELECT TOP 5 * 
FROM doctors

GO

SELECT DISTINCT address 
FROM patients

GO

SELECT * 
FROM patients 
WHERE age = 25

GO

SELECT * 
FROM patients 
WHERE e_mail IS NULL

GO

SELECT * 
FROM doctors 
WHERE experience > 5 
  AND speciality = 'Cardiology'


  GO

SELECT * 
FROM doctors 
WHERE speciality IN ('Dermatology', 'Oncology');

GO

SELECT * 
FROM patients 
WHERE age BETWEEN 18 AND 30

GO

SELECT * 
FROM doctors 
WHERE Name LIKE 'Dr.%'

GO

SELECT d.name AS DoctorName, d.e_mail AS DoctorEmail
FROM doctors AS d

GO

SELECT pr.*, pa.Name
FROM preciptions AS pr
INNER JOIN patients AS pa ON pr.ID = pa.UR_number

GO

SELECT address, COUNT(UR_number) AS PatientCount
FROM patients
GROUP BY address

GO

SELECT ADDRESS, COUNT(UR_number) AS PatientCount
FROM patients
GROUP BY ADDRESS
HAVING COUNT(UR_number) > 3

GO

SELECT ADDRESS, age, COUNT(UR_number) AS PatientCount
FROM patients
GROUP BY GROUPING SETS (ADDRESS, age)

GO

SELECT ADDRESS, age, COUNT(UR_number) AS PatientCount
FROM patients
GROUP BY CUBE (ADDRESS, age)

GO

SELECT ADDRESS, COUNT(UR_number) AS PatientCount
FROM patients
GROUP BY ROLLUP (ADDRESS)

GO

SELECT * 
FROM patients AS pa
WHERE EXISTS 
(
    SELECT 1 
    FROM preciptions AS pr 
    WHERE pr.UR_number = pa.UR_number
)

GO

SELECT Name AS Name, 'Doctor' AS Role
FROM doctors
UNION
SELECT Name AS Name, 'Patient' AS Role
FROM patients

GO

WITH PatientDoctorCTE AS 
(
    SELECT 
        pa.UR_number,
        pa.Name,
        d.ID,
        d.Name
    FROM patients AS pa
    INNER JOIN preciptions AS pr ON pa.UR_number = pr.UR_number
    INNER JOIN doctors AS d ON pr.ID = d.ID
)
SELECT * 
FROM PatientDoctorCTE

GO

INSERT INTO doctors(Name, speciality, experience, e_mail)
VALUES ('Dr. John Doe', 'Cardiology', 8, 'john.doe@hospital.com')

GO

INSERT INTO patients(Name, age, e_mail, address)
VALUES 
    ('Alice Smith', 28, 'alice@email.com', '123 Main St'),
    ('Bob Jones', 34, 'bob@email.com', '456 Oak Ave'),
    ('Charlie Brown', 22, 'charlie@email.com', '789 Pine Rd')

    GO


 UPDATE doctors
SET phone = '+1-555-0199'
WHERE ID = 1

  GO

  UPDATE pa
SET pa.address = 'Boston'
FROM patients AS pa
INNER JOIN preciptions AS pr ON pa.UR_number = pr.UR_number
INNER JOIN doctors AS d ON pr.id_doc = d.ID
WHERE d.Name = 'Dr. John Doe'

GO

DELETE FROM patients
WHERE UR_number = 5

GO

BEGIN TRANSACTION;

BEGIN TRY
    -- Insert new doctor
    INSERT INTO doctors(Name, ID, phone, e_mail)
    VALUES ('Dr. Sarah Connor', 2, 1267899222, 'sarah.c@hospital.com')
    INSERT INTO patients(Name, age, e_mail, address)
    VALUES ('John Connor', 19, 'john.c@email.com', '742 Evergreen Terr')
    COMMIT TRANSACTION;
END TRY
BEGIN CATCH
    ROLLBACK TRANSACTION
    THROW
END CATCH

GO

CREATE VIEW PatientDoctorSummary AS
SELECT 
    pa.UR_number,
    pa.Name,
    pa.age AS PatientAge,
    pa.address AS PatientCity,
    d.ID,
    d.Name,
    d.e_mail AS DoctorSe_mail
FROM patients AS pa
INNER JOIN preciptions AS pr ON pa.UR_number = pr.UR_number
INNER JOIN doctors AS d ON pr.id_doc = d.ID


GO

CREATE INDEX IX_Patient_Phone
ON PatientS (phone)

GO


BACKUP DATABASE brawn
TO DISK = 'C:\Backups\brawn.bak'
WITH FORMAT,
     MEDIANAME = 'brawnDB_Backups',
     NAME = 'Full Backup of brawnDB'

     GO




