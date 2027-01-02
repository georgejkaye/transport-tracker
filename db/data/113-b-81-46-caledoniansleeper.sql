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
47,,7,,47701,,1,1997-03-31,2003-06-01
47,,7,,47703,,1,1997-03-31,2000-05-01
47,,7,,47705,,1,1997-03-31,2003-06-01
47,,7,,47709,,1,1997-03-31,2000-05-01
47,,7,,47710,,1,1997-03-31,2003-06-01
47,,7,,47712,,1,1997-03-31,2000-05-01
47,,7,,47714,,1,1997-03-31,2000-05-01
47,,7,,47715,,1,1997-03-31,2003-06-01
47,,7,,47716,,1,1997-03-31,2003-06-01
67,,0,,67001,,1,2003-06-01,2015-03-30
67,,0,,67002,,1,2003-06-01,2015-03-30
67,,0,,67003,,1,2003-06-01,2015-03-30
67,,0,,67004,,1,2003-06-01,2015-03-30
67,,0,,67005,,1,2003-06-01,2015-03-30
67,,0,,67006,,1,2003-06-01,2015-03-30
67,,0,,67007,,1,2003-06-01,2015-03-30
67,,0,,67008,,1,2003-06-01,2015-03-30
67,,0,,67009,,1,2003-06-01,2015-03-30
67,,0,,67010,,1,2003-06-01,2010-12-13
67,,0,,67011,,1,2003-06-01,2015-03-30
67,,0,,67028,,1,2003-06-01,2015-03-30
86,,2,,86204,,1,1997-03-31,2001-05-01
86,,2,,86208,,1,1997-03-31,2001-05-01
86,,2,,86225,,1,1997-03-31,2001-05-01
86,,2,,86239,,1,1997-03-31,2001-05-01
86,,2,,86243,,1,1997-03-31,2001-05-01
86,,2,,86249,,1,1997-03-31,2001-05-01
86,,2,,86250,,1,1997-03-31,2001-05-01
86,,2,,86252,,1,1997-03-31,2001-05-01
86,,2,,86256,,1,1997-03-31,2001-05-01
86,,2,,86259,,1,1997-03-31,2001-05-01
86,,2,,86261,,1,1997-03-31,2001-05-01
87,,0,,87019,,1,2002-05-01,2005-06-10
87,,0,,87022,,1,2002-05-01,2005-06-10
87,,0,,87028,,1,2002-05-01,2005-06-10
90,,0,,90019,,1,2011-05-01,2013-05-01
90,,0,,90020,,1,1997-03-31,2015-03-30
90,,0,,90021,,1,1997-03-31,2015-03-30
90,,0,,90022,,1,1997-03-31,2015-03-30
90,,0,,90023,,1,1997-03-31,2015-03-30
90,,0,,90024,,1,1997-03-31,2013-05-01
90,,0,,90025,,1,1997-03-31,2015-03-30
90,,0,,90026,,1,1997-03-31,2015-03-30
90,,0,,90027,,1,1997-03-31,2015-03-30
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
WHERE train_operator_id = 46
  AND train_brand_id IS NOT DISTINCT FROM NULL;

INSERT INTO public.train_vehicle_operator (
    train_vehicle_id,
    train_operator_id,
    train_brand_id,
    dates)
SELECT
    train_vehicle.train_vehicle_id,
    46,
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
