--Represents all the the addresses from everyone involved in the school bus transportation system
CREATE TABLE "addresses"(
    "id" INTEGER,
    "city" TEXT NOT NULL,
    "street" TEXT NOT NULL,
    "type" TEXT NOT NULL CHECK("type" IN ("home","school")),
    PRIMARY KEY ("id")
);

--Represents all the buses in the school bus transportation system
CREATE TABLE "buses"(
    "id" INTEGER,
    "plate_number" TEXT NOT NULL UNIQUE,
    "capacity" INTEGER NOT NULL,
    PRIMARY KEY ("id")
);

--Represents all the drivers working in the school bus transportation system
CREATE TABLE "drivers"(
    "id" INTEGER,
    "first_name" TEXT NOT NULL,
    "last_name" TEXT NOT NULL,
    "license_number" TEXT NOT NULL UNIQUE,
    "phone_number" TEXT NOT NULL,
    "email" TEXT NOT NULL,
    "address_id" INTEGER,
    PRIMARY KEY ("id"),
    FOREIGN KEY ("address_id") REFERENCES "addresses"("id")
);

--Represents all the schools involved in the school bus transportation system
CREATE TABLE "schools"(
    "id" INTEGER,
    "name" TEXT NOT NULL,
    "address_id" INTEGER,
    PRIMARY KEY ("id"),
    FOREIGN KEY ("address_id") REFERENCES "addresses"("id")
);

--Represents the guardians of all the students enrolled in the school bus transportation system
CREATE TABLE "guardians"(
    "id" INTEGER,
    "first_name" TEXT NOT NULL,
    "last_name" TEXT NOT NULL,
    "phone_number" TEXT NOT NULL UNIQUE,
    "email" TEXT NOT NULL,
    PRIMARY KEY ("id")
);

--Represents the students enrolled in the school bus transportation system
CREATE TABLE "students"(
    "id" INTEGER,
    "full_name" TEXT NOT NULL,
    "service" TEXT NOT NULL CHECK("service" IN ("pick-up", "drop-off", "both ways")),
    "id_doc_number" TEXT NOT NULL UNIQUE,
    "school_id" INTEGER,
    "guardian_id" INTEGER,
    "home_address_id" INTEGER,
    PRIMARY KEY("id"),
    FOREIGN KEY ("home_address_id") REFERENCES "addresses"("id"),
    FOREIGN KEY ("school_id") REFERENCES "schools"("id"),
    FOREIGN KEY ("guardian_id") REFERENCES "guardians"("id")
);

--Represents the logistics within the school bus transportation system
CREATE TABLE "routes"(
    "id" INTEGER,
    "school_id" INTEGER,
    "bus_id" INTEGER,
    "driver_id" INTEGER,
    PRIMARY KEY ("id"),
    FOREIGN KEY ("school_id") REFERENCES "schools"("id"),
    FOREIGN KEY ("bus_id") REFERENCES "buses"("id"),
    FOREIGN KEY ("driver_id") REFERENCES "drivers"("id")
);

--Represents the link between route and students
CREATE TABLE "student_routes"(
    "student_id" INTEGER,
    "route_id" INTEGER,
    PRIMARY KEY ("student_id", "route_id"),
    FOREIGN KEY ("student_id") REFERENCES "students"("id"),
    FOREIGN KEY ("route_id") REFERENCES "routes"("id")
);

--Represents the financial activities by students of the school bus transportation system
CREATE TABLE "payments"(
    "id" INTEGER,
    "student_id" INTEGER,
    "amount" REAL NOT NULL,
    "payment_date" NUMERIC NOT NULL,
    "due_date" NUMERIC NOT NULL,
    "status" TEXT NOT NULL CHECK("status" IN ("paid", "overdue", "pending")),
    PRIMARY KEY ("id"),
    FOREIGN KEY ("student_id") REFERENCES "students"("id")
);

--Keep a record of every ride event executed
CREATE TABLE "ride_log"(
    "id" INTEGER,
    "student_id" INTEGER,
    "address_id" INTEGER,
    "route_id" INTEGER,
    "bus_id" INTEGER,
    "ride_type" TEXT NOT NULL CHECK("ride_type" IN ("pick-up", "drop-off")),
    "timestamp" NUMERIC DEFAULT CURRENT_TIMESTAMP,
    PRIMARY KEY ("id"),
    FOREIGN KEY ("student_id") REFERENCES "students"("id"),
    FOREIGN KEY ("address_id") REFERENCES "addresses"("id"),
    FOREIGN KEY ("route_id") REFERENCES "routes"("id"),
    FOREIGN KEY ("bus_id") REFERENCES "buses"("id")
);

--Creates a view with all information regarding the students
CREATE VIEW "students_documentation_view" AS
SELECT
    "students"."id" AS "id",
    "students"."full_name" AS "name",
    "students"."id_doc_number" AS "identification_number",
    "addresses"."city" AS "city",
    "addresses"."street" AS "street",
    "guardians"."first_name" AS "guardian_first_name",
    "guardians"."last_name" AS "guardian_last_name",
    "guardians"."phone_number" AS "guardian_phone_number",
    "guardians"."email" AS "guardian_email",
    "schools"."name" AS "school"
FROM
    "students"
JOIN
    "schools" ON "schools"."id" = "students"."school_id"
JOIN
    "guardians" ON "guardians"."id" = "students"."guardian_id"
JOIN
    "addresses" ON "addresses"."id" = "students"."home_address_id";

--Creates a view to visualize the route assignment and transport logics
CREATE VIEW "student_routes_logistics_view" AS
SELECT
    "students"."full_name" AS "student_name",
    "students"."id_doc_number" AS "student_identification",
    "students"."service" AS "service",
    "routes"."id" AS "route_id",
    "schools"."name" AS "school",
    "drivers"."first_name" AS "drivers_first_name",
    "drivers"."last_name" AS "drivers_last_name",
    "drivers"."license_number" AS "license_number",
    "drivers"."phone_number" AS "drivers_contact",
    "buses"."plate_number" AS "bus_plate_number"
FROM
    "students"
JOIN
    "student_routes" ON "students"."id" = "student_routes"."student_id"
JOIN
    "routes" ON "student_routes"."route_id" = "routes"."id"
JOIN
    "schools" ON "routes"."school_id" = "schools"."id"
JOIN
    "drivers" ON "routes"."driver_id" = "drivers"."id"
JOIN
    "buses" ON "routes"."bus_id" = "buses"."id";

--Creates a view for the financial activity status of each student
CREATE VIEW "finance_view" AS
SELECT
    "students"."full_name" AS "student_name",
    "payments"."amount" AS "amount",
    "payments"."payment_date" AS "payment_date",
    "payments"."due_date" AS "due_date",
    "payments"."status" AS "status"
FROM
    "payments"
JOIN
    "students" ON "students"."id" = "payments"."student_id";

--Creates a view for real-time event logs regarding the rides
CREATE VIEW "ride_audit_log_view" AS
SELECT
    "ride_log"."timestamp" AS "time",
    "students"."full_name" AS "student_name",
    "ride_log"."ride_type" AS "event",
    "addresses"."city" AS "city",
    "addresses"."street" AS "street",
    "buses"."plate_number" AS "bus_plate_number",
    "ride_log"."route_id" AS "route_id"
FROM
    "ride_log"
JOIN
    "students" ON "students"."id" = "ride_log"."student_id"
JOIN
    "routes" ON "routes"."id" = "ride_log"."route_id"
JOIN
    "buses" ON "buses"."id" = "routes"."bus_id"
JOIN
    "addresses" ON "addresses"."id" = "ride_log"."address_id";

--Creates a view for driver's logistic and their assigned routes
CREATE VIEW "driver_logistics_view" AS
SELECT
    "routes"."id" AS "route_id",
    "drivers"."first_name" AS "first_name",
    "drivers"."last_name" AS "last_name",
    "drivers"."phone_number" AS "phone_number",
    "drivers"."email" AS "email",
    "buses"."plate_number" AS "bus_plate_number",
    "buses"."capacity" AS "capacity",
    "schools"."name" AS "school"
FROM
    "routes"
JOIN
    "schools" ON "schools"."id" = "routes"."school_id"
JOIN
    "buses" ON "buses"."id" = "routes"."bus_id"
JOIN
    "drivers" ON "drivers"."id" = "routes"."driver_id";

-- Indexes to speed up common searches
CREATE INDEX "student_service_index" ON "students"("service");
CREATE INDEX "student_doc_number_index" ON "students"("id_doc_number");
CREATE INDEX "school_id_index_in_students" ON "students"("school_id");
CREATE INDEX "address_city_index" ON "addresses"("city");
CREATE INDEX "driver_name_index" ON "drivers"("first_name");
CREATE INDEX "license_number_index" ON "drivers"("license_number");
CREATE INDEX "student_id_index_in_ride_log" ON "ride_log"("student_id");
CREATE INDEX "bus_id_index_in_ride_log" ON "ride_log"("bus_id");
CREATE INDEX "address_id_index" ON "ride_log"("address_id");
CREATE INDEX "guardian_phone_number_index" ON "guardians"("phone_number");
CREATE INDEX "student_id_index_in_payments" ON "payments"("student_id");
CREATE INDEX "school_id_index_in_routes" ON "routes"("school_id");
CREATE INDEX "driver_id_index" ON "routes"("driver_id");
CREATE INDEX "bus_id_index_in_routes" ON "routes"("bus_id");
CREATE INDEX "route_id_index" ON "student_routes"("route_id");
CREATE INDEX "student_id_index_in_student_routes" ON "student_routes"("student_id");
