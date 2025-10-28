# Design Document

By Carlos Nicodemos

Video overview: <https://youtu.be/MfrHCdaWJaM>

## Scope


This database is design to store, organize and manage the data regarding a school bus transportation system to help students get to and from school.
Included in the scope of this database there are: houses, schools, addresses, drivers, students, guardians, buses, the routes taken, the payments done enjoy the service and a record of every event regarding the service provided.
Out of the scope are information regarding the student's performance in school, information about their households, the guardian's financial status or activity and non-core attributes.

## Functional Requirements

The user should be able to:
    -CRUD operations for students, drivers, schools, guardians, addresses, routes, payments and buses;
    -Control daily operations;
    -Financial monitoring;
    -safety tracking.

The user will not be able to:
    -Manage documentation;
    -grade students or things regarding their education.

## Representation

Entities are captured in SQLite tables with the following schema.

### Entities

The database includes the following entities:

#### Students

The `students` table includes:

* `id`, which specifies the unique ID for the student as an `INTEGER`. This column thus has the `PRIMARY KEY` constraint applied to uniquely identify each student within the database and to serve as a reference for other tables. The `INTEGER` data type is used because primary keys in SQLite are typically integers that can auto-increment efficiently.
* `full_name`, which specifies the full name of the student as `TEXT`. Names contain letters and possibly spaces, so `TEXT` is the most appropriate type. The column has the `NOT NULL` constraint applied to ensure every student record includes a name.
* `service`, which specifies the type of transportation service the student uses — "pick-up", "drop-off", or "both ways". A `CHECK` constraint is used to enforce these specific options and maintain data consistency. The `TEXT` data type is used since the values are descriptive text strings.
* `id_doc_number`, which specifies the student’s identification document number as `TEXT`. Identification numbers may include both digits and letters, making `TEXT` appropriate. The column has a `UNIQUE` constraint to prevent multiple students from sharing the same document number.
* `school_id`, which specifies the school attended by the student as an `INTEGER`. This column has a `FOREIGN KEY` constraint referencing the `id` column in the `schools` table to ensure referential integrity between students and schools.
* `guardian_id`, which specifies the ID of the student’s guardian as an `INTEGER`. This column has a `FOREIGN KEY` constraint referencing the `id` column in the `guardians` table to link each student to their legal guardian.
* `home_address_id`, which specifies the home address of the student as an `INTEGER`. This column has a `FOREIGN KEY` constraint referencing the `id` column in the `addresses` table, ensuring that each student’s address corresponds to an existing entry in the `addresses` table.

#### Addresses

The `addresses` table includes:

* `id`, which specifies the unique ID for the address as an `INTEGER`. This column thus has the `PRIMARY KEY` constraint applied to uniquely identify each address record.
* `city`, which specifies the name of the city as `TEXT`. This information is purely textual, so `TEXT` is the correct type. The `NOT NULL` constraint ensures that every address has an associated city.
* `street`, which specifies the street name or other identifying location details as `TEXT`. Because this information is descriptive, `TEXT` is appropriate, and the `NOT NULL` constraint ensures completeness.
* `type`, which specifies the type of address as either "home" or "school". The `CHECK` constraint restricts values to these two valid options, ensuring consistency in how addresses are categorized. The `TEXT` type is appropriate because the values are descriptive.

#### Schools

The `schools` table includes:

* `id`, which specifies the unique ID for the school as an `INTEGER`. This column thus has the `PRIMARY KEY` constraint applied, allowing each school to be referenced uniquely.
* `name`, which specifies the school’s name as `TEXT`. The `NOT NULL` constraint ensures that no school record is created without a name.
* `address_id`, which specifies the school’s address as an `INTEGER`. This column has a `FOREIGN KEY` constraint referencing the `id` column in the `addresses` table, ensuring that each school’s address corresponds to a valid address record.

#### Drivers

The `drivers` table includes:

* `id`, which specifies the unique ID for each driver as an `INTEGER`. This column thus has the `PRIMARY KEY` constraint applied for unique identification and referencing from other tables.
* `first_name`, which specifies the driver’s first name as `TEXT`. The `NOT NULL` constraint ensures every driver has a recorded first name.
* `last_name`, which specifies the driver’s last name as `TEXT`. This is required for clear identification and is marked as `NOT NULL`.
* `license_number`, which specifies the driver’s license number as `TEXT`. This data may contain both numbers and letters. The `UNIQUE` constraint prevents duplicate license numbers, ensuring every driver’s credentials are distinct.
* `phone_number`, which specifies the driver’s contact phone number as `TEXT`. Phone numbers may include symbols like "+" or "-", so `TEXT` is appropriate.
* `email`, which specifies the driver’s email address as `TEXT`. The `NOT NULL` constraint ensures that every driver has an accessible form of communication.
* `address_id`, which specifies the driver’s address as an `INTEGER`. The `FOREIGN KEY` constraint references the `id` column in the `addresses` table, ensuring that each driver’s address exists in the database.

#### Ride Log

The `ride_log` table includes:

* `id`, which specifies the unique ID for each ride log entry as an `INTEGER`. This column thus has the `PRIMARY KEY` constraint applied.
* `student_id`, which specifies the ID of the student who participated in the ride as an `INTEGER`. This column has a `FOREIGN KEY` constraint referencing the `id` column in the `students` table, linking ride data to specific students.
* `address_id`, which specifies the address associated with the ride event as an `INTEGER`. This column has a `FOREIGN KEY` constraint referencing the `id` column in the `addresses` table.
* `route_id`, which specifies the ID of the route the ride followed as an `INTEGER`. This column has a `FOREIGN KEY` constraint referencing the `id` column in the `routes` table.
* `ride_type`, which specifies whether the ride was a "pick-up" or a "drop-off". A `CHECK` constraint enforces these options. The `TEXT` data type is used since the value is descriptive.
* `timestamp`, which records when the ride occurred as `NUMERIC`. This type allows date and time values, and `DEFAULT CURRENT_TIMESTAMP` ensures the database automatically records when each entry is created.

#### Buses

The `buses` table includes:

* `id`, which specifies the unique ID for each bus as an `INTEGER`. This column thus has the `PRIMARY KEY` constraint applied to ensure unique identification.
* `plate_number`, which specifies the bus’s registration number as `TEXT`. Because license plates include letters and digits, `TEXT` is appropriate. The `UNIQUE` constraint prevents duplicate entries.
* `capacity`, which specifies how many passengers the bus can carry as an `INTEGER`. This data type fits because capacity is a numeric quantity. The `NOT NULL` constraint ensures every bus has a defined capacity.

#### Guardians

The `guardians` table includes:

* `id`, which specifies the unique ID for each guardian as an `INTEGER`. This column thus has the `PRIMARY KEY` constraint applied.
* `full_name`, which specifies the full name of the guardian as `TEXT`. The `NOT NULL` constraint ensures that every guardian’s name is recorded.
* `phone_number`, which specifies the guardian’s contact number as `TEXT`. The `UNIQUE` constraint prevents duplicate numbers, ensuring each contact belongs to one guardian only.
* `email`, which specifies the guardian’s email as `TEXT`. This allows electronic communication and should always be present, so it is marked `NOT NULL`.

#### Payments

The `payments` table includes:

* `id`, which specifies the unique ID for each payment as an `INTEGER`. This column thus has the `PRIMARY KEY` constraint applied.
* `student_id`, which specifies the ID of the student making the payment as an `INTEGER`. This column thus has the `FOREIGN KEY` constraint applied, referencing the `id` column in the `students` table to maintain referential integrity.
* `amount`, which specifies how much was paid as a `REAL` value. `REAL` allows decimal precision for currency values.
* `payment_date`, which specifies the date the payment was made as `NUMERIC`. This allows date storage and validation of when payments occurred.
* `due_date`, which specifies when the payment was due as `NUMERIC`, allowing date comparisons to determine overdue payments.
* `status`, which specifies whether the payment is "paid", "overdue", or "pending". A `CHECK` constraint enforces these valid values. The `TEXT` data type is used because the status is a descriptive label.

#### Routes

The `routes` table includes:

* `id`, which specifies the unique ID for each route as an `INTEGER`. This column thus has the `PRIMARY KEY` constraint applied.
* `school_id`, which specifies the school associated with the route as an `INTEGER`. This column thus has the `FOREIGN KEY` constraint applied, referencing the `id` column in the `schools` table.
* `bus_id`, which specifies the bus assigned to the route as an `INTEGER`. This column thus has the `FOREIGN KEY` constraint applied, referencing the `id` column in the `buses` table.
* `driver_id`, which specifies the driver responsible for the route as an `INTEGER`. This column thus has the `FOREIGN KEY` constraint applied, referencing the `id` column in the `drivers` table.

All columns are required and ensure logical linkage between transportation entities.

#### Student Routes

The `student_routes` table includes:

* `student_id`, which specifies the ID of the student assigned to a route as an `INTEGER`. This column thus has the `FOREIGN KEY` constraint applied, referencing the `id` column in the `students` table.
* `route_id`, which specifies the ID of the route to which the student is assigned as an `INTEGER`. This column thus has the `FOREIGN KEY` constraint applied, referencing the `id` column in the `routes` table.

Together, `student_id` and `route_id` form a composite `PRIMARY KEY`, ensuring that each student can only appear once per route. Both columns are `INTEGER` because they store identifiers from other tables.


### Relationships
The below entity relationship diagram describes the relationships among the entities in the database.

![ER Diagram](Diagram.png)

* The database models the relationships between the main entities of the school bus transportation system to represent how students, guardians, schools, buses, routes, and payments interact in real life.

* Each student is associated with exactly one school, one guardian, and one home address, creating several many-to-one relationships. Many students can attend the same school, and multiple students can share a single guardian, but each student belongs to only one of each. The inclusion of the guardian link allows the system to track who is responsible for the student, while the `schools` table connects them to their educational institution. The relationship between students and addresses ensures that all home locations are validated through a centralized address table.

* Schools are also linked to addresses through a one-to-one relationship, ensuring that each school has a unique physical location. Similarly, drivers are connected to their residential addresses through a one-to-one link to the same table, maintaining consistency and reducing redundancy in storing address information.

* Routes serve as the central connection point for logistical operations. Each route is linked to a specific school, driver, and bus through many-to-one relationships. This means that multiple routes can be assigned to the same school, bus, or driver, allowing flexible scheduling and reusability of resources. The combination of these foreign keys in the routes table ensures that each trip can be traced back to the driver, bus, and school involved.

* The relationship between students and routes is modeled through an associative table named `student_routes`, which establishes a many-to-many relationship. This means that a single student can be assigned to several routes, such as different morning and afternoon trips, and each route can include multiple students. This design supports flexibility in scheduling and minimizes data duplication.

* The `ride_log` table records every transportation event and connects each ride to a specific student, address, and route. Each log entry refers to one student and one route, but a single student or route can have many log entries over time, forming many-to-one relationships. This structure enables detailed historical tracking of pick-up and drop-off activities.

* The payment system is directly linked to students through a one-to-many relationship. Each payment record belongs to one student, while each student can have multiple payments over time. This design allows monitoring of individual payment histories and the tracking of overdue or pending transactions.

* Overall, the relationships across the database ensure integrity, normalization, and flexibility. One-to-one links prevent redundant address data, many-to-one relationships capture real-world hierarchies like students within schools, and many-to-many relationships enable dynamic connections such as student participation across different routes. Together, they form a coherent model that reflects the operational and administrative structure of a school bus transportation system.

## Optimizations

To optimize performance and simplify access to essential operational data, a view named driver_logistics_view was created. This view consolidates key information from the drivers, routes, buses, and schools tables, allowing users to quickly see which driver operates which route, along with their contact details, bus information, and associated school. This helps reduce the complexity of queries that would otherwise require multiple joins.

In addition to the view, several indexes were created across frequently queried columns. For instance, the students table includes indexes on service, id_doc_number, and school_id to speed up searches and filtering related to enrollment or identification. The drivers table is indexed on first_name and license_number to improve lookup performance when assigning or verifying drivers. Similarly, the routes, ride_log, and payments tables include indexes on key foreign keys (e.g., school_id, bus_id, student_id) to enhance join efficiency and reduce query execution time.

Overall, these optimizations improve the responsiveness of common operations, making the database more efficient for daily logistics management and reporting.

## Limitations

The current database design manages core logistics efficiently but has some limitations. It assumes each route is handled by one driver and one bus, which may not reflect more complex scheduling. Historical changes, such as driver or bus reassignments, are not fully preserved, and there is limited support for details like route timing or maintenance tracking. Therefore, while effective for basic operations, the database may not represent dynamic or real-time transport scenarios very well.

