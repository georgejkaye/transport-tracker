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
66,,7,,66733,,1,2016-05-01,2023-06-25
66,,7,,66734,,1,2016-05-01,2023-06-25
66,,7,,66737,,1,2016-05-01,2023-06-25
66,,7,,66738,,1,2016-05-01,2023-06-25
66,,7,,66740,,1,2016-05-01,2023-06-25
66,,7,,66743,,1,2016-05-01,2023-06-25
66,,7,,66746,,1,2016-05-01,2023-06-25
66,,7,,66789,,1,2016-05-01,2023-06-25
67,,0,,67001,,1,2015-03-30,2016-06-01
67,,0,,67002,,1,2015-03-30,2016-06-01
67,,0,,67003,,1,2015-03-30,2016-06-01
67,,0,,67004,,1,2015-03-30,2016-06-01
67,,0,,67005,,1,2015-03-30,2016-06-01
67,,0,,67006,,1,2015-03-30,2016-06-01
67,,0,,67007,,1,2015-03-30,2016-06-01
67,,0,,67008,,1,2015-03-30,2016-06-01
73,,9,,73966,,1,2016-02-01,2023-06-25
73,,9,,73967,,1,2016-02-01,2023-06-25
73,,9,,73968,,1,2016-02-01,2023-06-25
73,,9,,73969,,1,2016-02-01,2023-06-25
73,,9,,73970,,1,2016-02-01,2023-06-25
73,,9,,73971,,1,2016-02-01,2023-06-25
86,,1,,86101,,1,2015-03-30,2019-10-08
86,,4,,86401,,1,2015-03-30,2019-10-08
87,,0,,87002,,1,2015-03-30,2019-10-08
90,,0,,90018,,1,2015-03-30,2019-10-08
90,,0,,90021,,1,2015-03-30,2019-10-08
90,,0,,90026,,1,2015-03-30,2019-10-08
90,,0,,90029,,1,2015-03-30,2019-10-08
92,,0,,92006,,1,2015-03-30,2023-06-25
92,,0,,92010,,1,2015-03-30,2023-06-25
92,,0,,92014,,1,2015-03-30,2023-06-25
92,,0,,92018,,1,2015-03-30,2023-06-25
92,,0,,92020,,1,2015-03-30,2023-06-25
92,,0,,92023,,1,2015-03-30,2023-06-25
92,,0,,92028,,1,2015-03-30,2023-06-25
92,,0,,92032,,1,2015-03-30,2023-06-25
92,,0,,92033,,1,2015-03-30,2023-06-25
92,,0,,92038,,1,2015-03-30,2023-06-25
92,,0,,92043,,1,2015-03-30,2023-06-25
92,,0,,92044,,1,2015-03-30,2023-06-25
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
WHERE train_operator_id = 47
  AND train_brand_id IS NOT DISTINCT FROM NULL;

INSERT INTO public.train_vehicle_operator (
    train_vehicle_id,
    train_operator_id,
    train_brand_id,
    dates)
SELECT
    train_vehicle.train_vehicle_id,
    47,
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
