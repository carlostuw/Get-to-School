----SELECTS----
--Find all the students enrolled in the system by their school
SELECT * FROM "students"
WHERE "school_id"=(
    SELECT "id" FROM "schools"
    WHERE "name" = 'Colégio Santa Ana & Noesa'
);

--Find a student by their Id document number
SELECT * FROM "students"
WHERE "id_doc_number" = 'DOC001';

--Find a student by their guardian's first and last name
SELECT * FROM "students"
WHERE "guardian_id" IN (
    SELECT "id" FROM "guardians"
    WHERE "first_name" = 'Manuel'
    AND "last_name" = 'Kandanda'
);

--Find students with the payment overdue and their guardian's contact
SELECT
    "finance_view"."student_name",
    "finance_view"."amount",
    "finance_view"."payment_date",
    "finance_view"."due_date",
    "finance_view"."status",
    "guardians"."first_name",
    "guardians"."last_name",
    "guardians"."phone_number",
    "guardians"."email"
FROM "finance_view"
JOIN "students" ON "students"."full_name" = "finance_view"."student_name"
JOIN "guardians" ON "guardians"."id" = "students"."guardian_id"
WHERE "status" = 'overdue';

--Find all students of a certain route
SELECT
    "students"."id",
    "students"."full_name",
    "student_routes"."route_id"
FROM "students"
JOIN "student_routes" ON "student_routes"."student_id" = "students"."id"
WHERE "route_id" = 2;

--Find the last log entry of a student by their name
SELECT * FROM "ride_audit_log_view"
WHERE "student_name" = 'Nádia Domingos';

----INSERT----
--Insert data into the addresses table
INSERT INTO "addresses" ("id", "city", "street", "type") VALUES
(1, 'Luanda', 'Rua 12 de Julho, Ingombota', 'home'),
(2, 'Luanda', 'Rua da Samba, Bairro Azul', 'home'),
(3, 'Luanda', 'Rua Comandante Loy, Cazenga', 'home'),
(4, 'Luanda', 'Avenida Deolinda Rodrigues, Talatona', 'home'),
(5, 'Benguela', 'Rua 4 de Fevereiro, Bairro Calombotão', 'home'),
(6, 'Luanda', 'Avenida Hoji Ya Henda, Rangel', 'home'),
(7, 'Luanda', 'Avenida 21 de Janeiro, Viana', 'home'),
(8, 'Luanda', 'Avenida Pedro de Castro Van-Dúnem Loy', 'school'),
(9, 'Benguela', 'Avenida 17 de Setembro, Bairro Fronteira', 'school'),
(10, 'Luanda', 'Rua da Universidade Católica, Talatona', 'school');

--Insert data into the schools table
INSERT INTO "schools" ("id", "name", "address_id") VALUES
(1, 'Colégio Santa Ana & Noesa', 8),
(2, 'Escola Internacional de Luanda', 10),
(3, 'Complexo Escolar Dom Bosco', 9);

--Insert data into the guardians table
INSERT INTO "guardians" ("id", "first_name", "last_name", "phone_number", "email") VALUES
(1, 'Manuel', 'Kandanda', '+244923456781', 'manuel.kandanda@email.com'),
(2, 'Ana', 'Domingos', '+244922987654', 'ana.domingos@email.com'),
(3, 'Joaquim', 'Pedro', '+244921234567', 'joaquim.pedro@email.com'),
(4, 'Rosa', 'Chilombo', '+244923765432', 'rosa.chilombo@email.com');

--Insert data into the guardians table
INSERT INTO "guardians" ("id", "first_name", "last_name", "phone_number", "email") VALUES
(1, 'Manuel', 'Kandanda', '+244923456781', 'manuel.kandanda@email.com'),
(2, 'Ana', 'Domingos', '+244922987654', 'ana.domingos@email.com'),
(3, 'Joaquim', 'Pedro', '+244921234567', 'joaquim.pedro@email.com'),
(4, 'Rosa', 'Chilombo', '+244923765432', 'rosa.chilombo@email.com');

--Insert data into the students table
INSERT INTO "students" ("id", "full_name", "service", "id_doc_number", "school_id", "guardian_id", "home_address_id") VALUES
(1, 'Carlos Kandanda', 'both ways', 'DOC001', 1, 1, 1),
(2, 'Marta Kandanda', 'drop-off', 'DOC002', 1, 1, 1),
(3, 'José Domingos', 'pick-up', 'DOC003', 2, 2, 2),
(4, 'Maria Pedro', 'both ways', 'DOC004', 3, 3, 3),
(5, 'Inês Chilombo', 'drop-off', 'DOC005', 1, 4, 4),
(6, 'Paulo Chilombo', 'pick-up', 'DOC006', 1, 4, 4),
(7, 'Nádia Domingos', 'both ways', 'DOC007', 2, 2, 2);

--Inser data into the buses table
INSERT INTO "buses" ("id", "plate_number", "capacity") VALUES
(1, 'LD-23-45-AA', 30),
(2, 'LD-56-78-BB', 28),
(3, 'BG-12-34-CC', 25);

--Insert data into the drivers table
INSERT INTO "drivers" ("id", "first_name", "last_name", "license_number", "phone_number", "email", "address_id") VALUES
(1, 'António', 'Silva', 'DL12345', '+244923444111', 'antonio.silva@transcol.com', 6),
(2, 'Mateus', 'Ngola', 'DL67890', '+244923555222', 'mateus.ngola@transcol.com', 7),
(3, 'Fernando', 'Lopes', 'DL11122', '+244923666333', 'fernando.lopes@transcol.com', 5);

--Insert data into the routes table
INSERT INTO "routes" ("id", "school_id", "bus_id", "driver_id") VALUES
(1, 1, 1, 1),
(2, 2, 2, 2),
(3, 3, 3, 3);

--Insert data into the student-routes table
INSERT INTO "student_routes" ("student_id", "route_id") VALUES
(1, 1),
(2, 1),
(3, 2),
(4, 3),
(5, 1),
(6, 1),
(7, 2);

--Insert data into the payments table
INSERT INTO "payments" ("id", "student_id", "amount", "payment_date", "due_date", "status") VALUES
-- August cycle
(1, 1, 25000, '2025-08-02', '2025-08-01', 'paid'),
(2, 2, 25000, '2025-08-05', '2025-08-01', 'paid'),
(3, 3, 30000, '2025-08-10', '2025-08-05', 'paid'),
(4, 4, 20000, '2025-08-03', '2025-08-05', 'paid'),
(5, 5, 25000, '2025-08-01', '2025-08-01', 'paid'),
(6, 6, 25000, '2025-08-04', '2025-08-01', 'paid'),
(7, 7, 30000, '2025-08-06', '2025-08-05', 'paid'),

-- September cycle
(8, 1, 25000, '2025-09-03', '2025-09-01', 'paid'),
(9, 2, 25000, '2025-09-09', '2025-09-01', 'overdue'),
(10, 3, 30000, '2025-09-05', '2025-09-05', 'paid'),
(11, 4, 20000, '2025-09-06', '2025-09-05', 'paid'),
(12, 5, 25000, NULL, '2025-09-05', 'overdue'),
(13, 6, 25000, '2025-09-02', '2025-09-05', 'paid'),
(14, 7, 30000, '2025-09-04', '2025-09-05', 'paid'),

-- October cycle (current month)
(15, 1, 25000, '2025-10-03', '2025-10-01', 'paid'),
(16, 2, 25000, NULL, '2025-10-01', 'overdue'),
(17, 3, 30000, NULL, '2025-10-05', 'pending'),
(18, 4, 20000, '2025-10-02', '2025-10-02', 'paid'),
(19, 5, 25000, NULL, '2025-10-05', 'overdue'),
(20, 6, 25000, '2025-10-04', '2025-10-05', 'paid'),
(21, 7, 30000, '2025-10-25', '2025-10-25', 'paid');


--insert data into the ride_log table
INSERT INTO "ride_log" ("id", "student_id", "address_id", "route_id", "ride_type", "timestamp") VALUES
(1, 1, 1, 1, 'pick-up', '2025-10-24 06:45:00'),
(2, 2, 1, 1, 'drop-off', '2025-10-24 16:00:00'),
(3, 3, 2, 2, 'pick-up', '2025-10-24 07:00:00'),
(4, 4, 3, 3, 'drop-off', '2025-10-24 15:45:00'),
(5, 5, 4, 1, 'pick-up', '2025-10-24 06:30:00'),
(6, 6, 4, 1, 'drop-off', '2025-10-24 15:50:00'),
(7, 7, 2, 2, 'drop-off', '2025-10-24 16:10:00');

