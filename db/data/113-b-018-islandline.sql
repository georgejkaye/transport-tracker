BEGIN;

CREATE TEMP TABLE staging_fleet (
    class_no          integer,
    class_name        text,
    subclass_no       integer,
    subclass_name     text,
    vehicle_no        integer,
    vehicle_name      text,
    cars              integer,
    train_operator_id bigint,
    train_brand_id    bigint,
    start_date        date,
    end_date          date
) ON COMMIT DROP;

COPY staging_fleet (
    class_no,
    class_name,
    subclass_no,
    subclass_name,
    vehicle_no,
    vehicle_name,
    cars,
    start_date, end_date
) FROM STDIN WITH (FORMAT csv, NULL '');
483,,0,,483002,,2,2017-08-20,2019-10-01
483,,0,,483004,,2,2017-08-20,2021-01-03
483,,0,,483006,,2,2017-08-20,2021-01-03
483,,0,,483007,,2,2017-08-20,2021-01-03
483,,0,,483008,,2,2017-08-20,2021-01-03
483,,0,,483009,,2,2017-08-20,2020-05-01
484,D-Train,0,,484001,,2,2021-11-01,2025-05-29
484,D-Train,0,,484002,,2,2021-11-01,2025-05-29
484,D-Train,0,,484003,,2,2021-11-01,2025-05-29
484,D-Train,0,,484004,,2,2021-11-01,2025-05-29
484,D-Train,0,,484005,,2,2021-11-01,2025-05-29
\.

INSERT INTO train_class (class_no, name)
SELECT DISTINCT class_no, class_name
FROM staging_fleet
ON CONFLICT (class_no) DO NOTHING;

INSERT INTO train_subclass (
    subclass_no,
    name,
    train_class_id
)
SELECT DISTINCT
    staging_fleet.subclass_no,
    staging_fleet.subclass_name,
    train_class.train_class_id
FROM staging_fleet
INNER JOIN train_class
ON train_class.class_no = staging_fleet.class_no
WHERE staging_fleet.subclass_no IS NOT NULL
ON CONFLICT (train_class_id, subclass_no) DO NOTHING;

INSERT INTO train_vehicle (
    vehicle_no,
    name,
    cars,
    train_class_id,
    train_subclass_id
)
SELECT DISTINCT
    staging_fleet.vehicle_no,
    staging_fleet.vehicle_name,
    staging_fleet.cars,
    train_class.train_class_id,
    train_subclass.train_subclass_id
FROM staging_fleet
INNER JOIN train_class
ON train_class.class_no = staging_fleet.class_no
LEFT JOIN train_subclass
ON train_subclass.train_class_id = train_class.train_class_id
AND train_subclass.subclass_no = staging_fleet.subclass_no
ON CONFLICT (vehicle_no) DO NOTHING;

DELETE FROM public.train_vehicle_operator
WHERE train_operator_id = 19
  AND train_brand_id IS NOT DISTINCT FROM NULL;

INSERT INTO public.train_vehicle_operator (
    train_vehicle_id,
    train_operator_id,
    train_brand_id,
    dates)
SELECT
    train_vehicle.train_vehicle_id,
    19,
    NULL,
    daterange(
        staging_fleet.start_date,
        staging_fleet.end_date,
        '[)'
    )
FROM staging_fleet
INNER JOIN train_vehicle
ON train_vehicle.vehicle_no = staging_fleet.vehicle_no;

COMMIT;
