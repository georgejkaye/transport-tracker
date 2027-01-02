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
332,,0,,332001,,4,1998-06-23,2020-12-28
332,,0,,332002,,4,1998-06-23,2020-12-28
332,,0,,332003,,4,1998-06-23,2020-12-28
332,,0,,332004,,4,1998-06-23,2020-12-28
332,,0,,332005,,4,1998-06-23,2020-12-28
332,,0,,332006,,4,1998-06-23,2020-12-28
332,,0,,332007,,4,1998-06-23,2020-12-28
332,,0,,332008,,4,1998-06-23,2020-12-28
332,,0,,332009,,4,1998-06-23,2020-12-28
332,,0,,332010,,5,1998-06-23,2020-12-28
332,,0,,332011,,5,1998-06-23,2020-12-28
332,,0,,332012,,5,1998-06-23,2020-12-28
332,,0,,332013,,5,1998-06-23,2020-12-28
332,,0,,332014,,5,1998-06-23,2020-12-28
387,Electrostar,1,,387130,,4,2020-12-29,2029-01-01
387,Electrostar,1,,387131,,4,2020-12-29,2029-01-01
387,Electrostar,1,,387132,,4,2020-12-29,2029-01-01
387,Electrostar,1,,387133,,4,2020-12-29,2029-01-01
387,Electrostar,1,,387134,,4,2020-12-29,2029-01-01
387,Electrostar,1,,387135,,4,2020-12-29,2029-01-01
387,Electrostar,1,,387136,,4,2020-12-29,2029-01-01
387,Electrostar,1,,387137,,4,2020-12-29,2029-01-01
387,Electrostar,1,,387138,,4,2020-12-29,2029-01-01
387,Electrostar,1,,387139,,4,2020-12-29,2029-01-01
387,Electrostar,1,,387140,,4,2020-12-29,2029-01-01
387,Electrostar,1,,387141,,4,2020-12-29,2029-01-01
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
WHERE train_operator_id = 17
  AND train_brand_id IS NOT DISTINCT FROM NULL;

INSERT INTO public.train_vehicle_operator (
    train_vehicle_id,
    train_operator_id,
    train_brand_id,
    dates)
SELECT
    train_vehicle.train_vehicle_id,
    17,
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
