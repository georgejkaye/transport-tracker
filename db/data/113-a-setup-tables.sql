CREATE TABLE IF NOT EXISTS train_class (
    train_class_id BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    class_no INTEGER NOT NULL UNIQUE,
    name TEXT
);

CREATE TABLE IF NOT EXISTS train_subclass (
    train_subclass_id BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    subclass_no INTEGER NOT NULL,
    name TEXT,
    train_class_id BIGINT NOT NULL,
    FOREIGN KEY (train_class_id) REFERENCES train_class (train_class_id),
    UNIQUE (train_class_id, subclass_no)
);

CREATE TABLE IF NOT EXISTS train_vehicle (
    train_vehicle_id BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    vehicle_no INTEGER NOT NULL UNIQUE,
    name TEXT,
    cars INT NOT NULL,
    train_class_id BIGINT NOT NULL,
    train_subclass_id BIGINT,
    FOREIGN KEY (train_class_id) REFERENCES train_class (train_class_id),
    FOREIGN KEY (train_subclass_id) REFERENCES train_subclass (train_subclass_id)
);

CREATE TABLE IF NOT EXISTS train_vehicle_operator (
    train_vehicle_operator_id BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    train_vehicle_id BIGINT NOT NULL,
    train_operator_id BIGINT NOT NULL,
    train_brand_id BIGINT,
    dates DATERANGE NOT NULL,
    FOREIGN KEY (train_vehicle_id) REFERENCES train_vehicle (train_vehicle_id),
    FOREIGN KEY (train_operator_id) REFERENCES train_operator (train_operator_id),
    FOREIGN KEY (train_brand_id) REFERENCES train_brand (train_brand_id)
);

CREATE EXTENSION IF NOT EXISTS btree_gist;

ALTER TABLE train_vehicle_operator
DROP CONSTRAINT IF EXISTS excl_vehicle_operator_dates;

ALTER TABLE train_vehicle_operator
ADD CONSTRAINT excl_vehicle_operator_dates
EXCLUDE USING gist (
    train_vehicle_id WITH =,
    dates WITH &&
);