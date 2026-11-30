-- Ensure the 'patient' table exists
CREATE TABLE IF NOT EXISTS patient
(
    id              UUID PRIMARY KEY,
    name            VARCHAR(255)        NOT NULL,
    email           VARCHAR(255) UNIQUE NOT NULL,
    address         VARCHAR(255)        NOT NULL,
    date_of_birth   DATE                NOT NULL,
    registered_date DATE                NOT NULL
);

INSERT INTO patient (id, name, email, address, date_of_birth, registered_date)
SELECT '123e4567-e89b-12d3-a456-426614174001',
       'Ahmet Yılmaz',
       'ahmet.yilmaz@example.com',
       'Kadıköy, İstanbul',
       '1985-03-12',
       '2024-01-10'
WHERE NOT EXISTS (SELECT 1
                  FROM patient
                  WHERE id = '123e4567-e89b-12d3-a456-426614174001');

INSERT INTO patient (id, name, email, address, date_of_birth, registered_date)
SELECT '123e4567-e89b-12d3-a456-426614174002',
       'Ayşe Demir',
       'ayse.demir@example.com',
       'Çankaya, Ankara',
       '1990-07-25',
       '2024-02-14'
WHERE NOT EXISTS (SELECT 1
                  FROM patient
                  WHERE id = '123e4567-e89b-12d3-a456-426614174002');

INSERT INTO patient (id, name, email, address, date_of_birth, registered_date)
SELECT '123e4567-e89b-12d3-a456-426614174003',
       'Mehmet Kaya',
       'mehmet.kaya@example.com',
       'Konak, İzmir',
       '1978-11-03',
       '2024-03-05'
WHERE NOT EXISTS (SELECT 1
                  FROM patient
                  WHERE id = '123e4567-e89b-12d3-a456-426614174003');

INSERT INTO patient (id, name, email, address, date_of_birth, registered_date)
SELECT '123e4567-e89b-12d3-a456-426614174004',
       'Fatma Şahin',
       'fatma.sahin@example.com',
       'Nilüfer, Bursa',
       '1995-01-19',
       '2024-03-22'
WHERE NOT EXISTS (SELECT 1
                  FROM patient
                  WHERE id = '123e4567-e89b-12d3-a456-426614174004');

INSERT INTO patient (id, name, email, address, date_of_birth, registered_date)
SELECT '123e4567-e89b-12d3-a456-426614174005',
       'Mustafa Çelik',
       'mustafa.celik@example.com',
       'Muratpaşa, Antalya',
       '1982-09-08',
       '2024-04-11'
WHERE NOT EXISTS (SELECT 1
                  FROM patient
                  WHERE id = '123e4567-e89b-12d3-a456-426614174005');

INSERT INTO patient (id, name, email, address, date_of_birth, registered_date)
SELECT '123e4567-e89b-12d3-a456-426614174006',
       'Zeynep Arslan',
       'zeynep.arslan@example.com',
       'Seyhan, Adana',
       '2000-05-30',
       '2024-05-02'
WHERE NOT EXISTS (SELECT 1
                  FROM patient
                  WHERE id = '123e4567-e89b-12d3-a456-426614174006');

INSERT INTO patient (id, name, email, address, date_of_birth, registered_date)
SELECT '123e4567-e89b-12d3-a456-426614174007',
       'Emre Koç',
       'emre.koc@example.com',
       'Tepebaşı, Eskişehir',
       '1988-12-15',
       '2024-06-18'
WHERE NOT EXISTS (SELECT 1
                  FROM patient
                  WHERE id = '123e4567-e89b-12d3-a456-426614174007');

INSERT INTO patient (id, name, email, address, date_of_birth, registered_date)
SELECT '123e4567-e89b-12d3-a456-426614174008',
       'Elif Aydın',
       'elif.aydin@example.com',
       'Selçuklu, Konya',
       '1993-04-07',
       '2024-07-09'
WHERE NOT EXISTS (SELECT 1
                  FROM patient
                  WHERE id = '123e4567-e89b-12d3-a456-426614174008');

INSERT INTO patient (id, name, email, address, date_of_birth, registered_date)
SELECT '123e4567-e89b-12d3-a456-426614174009',
       'Burak Öztürk',
       'burak.ozturk@example.com',
       'Ortahisar, Trabzon',
       '1975-08-21',
       '2024-08-27'
WHERE NOT EXISTS (SELECT 1
                  FROM patient
                  WHERE id = '123e4567-e89b-12d3-a456-426614174009');

INSERT INTO patient (id, name, email, address, date_of_birth, registered_date)
SELECT '123e4567-e89b-12d3-a456-426614174010',
       'Selin Yıldız',
       'selin.yildiz@example.com',
       'Atakum, Samsun',
       '1998-02-11',
       '2024-09-15'
WHERE NOT EXISTS (SELECT 1
                  FROM patient
                  WHERE id = '123e4567-e89b-12d3-a456-426614174010');
