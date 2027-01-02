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
43,HST,0,,43065,,1,2007-12-18,2010-05-01
43,HST,0,,43080,,1,2007-12-18,2010-05-01
43,HST,0,,43084,,1,2007-12-18,2010-05-01
43,HST,0,,43123,,1,2007-12-18,2010-05-01
43,HST,4,,43423,,1,2007-12-18,2017-12-16
43,HST,4,,43465,,1,2007-12-18,2017-12-16
43,HST,4,,43467,,1,2007-12-18,2017-12-16
43,HST,4,,43468,,1,2007-12-18,2017-12-16
43,HST,4,,43480,,1,2007-12-18,2017-12-16
43,HST,4,,43484,,1,2007-12-18,2017-12-16
180,Adelante,1,,180101,,5,2009-09-01,
180,Adelante,1,,180102,,5,2017-09-01,
180,Adelante,1,,180103,,5,2017-09-01,
180,Adelante,1,,180104,,5,2017-09-01,
180,Adelante,1,,180105,,5,2009-09-01,
180,Adelante,1,,180106,,5,2017-09-01,
180,Adelante,1,,180107,,5,2009-09-01,
180,Adelante,1,,180108,,5,2017-09-01,
180,Adelante,1,,180112,,5,2009-09-01,
180,Adelante,1,,180114,,5,2009-09-01,
221,Super Voyager,1,,221114,,5,2021-12-13,2022-05-14
221,Super Voyager,1,,221115,,5,2021-12-13,2022-05-14
221,Super Voyager,1,,221116,,5,2021-12-13,2022-05-14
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
WHERE train_operator_id = 13
  AND train_brand_id IS NOT DISTINCT FROM NULL;

INSERT INTO public.train_vehicle_operator (
    train_vehicle_id,
    train_operator_id,
    train_brand_id,
    dates)
SELECT
    train_vehicle.train_vehicle_id,
    13,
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
