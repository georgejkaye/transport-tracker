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
507,,0,,507001,,3,1997-01-19,2001-04-27
507,,0,,507002,,3,1997-01-19,2001-04-27
507,,0,,507003,,3,1997-01-19,2001-04-27
507,,0,,507004,Bob Paisley,3,1997-01-19,2001-04-27
507,,0,,507005,,3,1997-01-19,2001-04-27
507,,0,,507006,,3,1997-01-19,2001-04-27
507,,0,,507007,,3,1997-01-19,2001-04-27
507,,0,,507008,Harold Wilson,3,1997-01-19,2001-04-27
507,,0,,507009,Dixie Dean,3,1997-01-19,2001-04-27
507,,0,,507010,,3,1997-01-19,2001-04-27
507,,0,,507011,,3,1997-01-19,2001-04-27
507,,0,,507012,,3,1997-01-19,2001-04-27
507,,0,,507013,,3,1997-01-19,2001-04-27
507,,0,,507014,,3,1997-01-19,2001-04-27
507,,0,,507015,,3,1997-01-19,2001-04-27
507,,0,,507016,,3,1997-01-19,2001-04-27
507,,0,,507017,,3,1997-01-19,2001-04-27
507,,0,,507018,,3,1997-01-19,2001-04-27
507,,0,,507019,,3,1997-01-19,2001-04-27
507,,0,,507020,John Peel,3,1997-01-19,2001-04-27
507,,0,,507021,Red Rum,3,1997-01-19,2001-04-27
507,,0,,507023,Operations Inspector Stuart Mason,3,1997-01-19,2001-04-27
507,,0,,507024,,3,1997-01-19,2001-04-27
507,,0,,507025,,3,1997-01-19,2001-04-27
507,,0,,507026,Cllr George Howard,3,1997-01-19,2001-04-27
507,,0,,507027,,3,1997-01-19,2001-04-27
507,,0,,507028,,3,1997-01-19,2001-04-27
507,,0,,507029,,3,1997-01-19,2001-04-27
507,,0,,507030,,3,1997-01-19,2001-04-27
507,,0,,507031,,3,1997-01-19,2001-04-27
507,,0,,507032,,3,1997-01-19,2001-04-27
507,,0,,507033,Cllr Jack Spriggs,3,1997-01-19,2001-04-27
508,,1,,508103,,3,1997-01-19,2001-04-27
508,,1,,508104,,3,1997-01-19,2001-04-27
508,,1,,508108,,3,1997-01-19,2001-04-27
508,,1,,508110,,3,1997-01-19,2001-04-27
508,,1,,508111,The Beatles,3,1997-01-19,2001-04-27
508,,1,,508112,,3,1997-01-19,2001-04-27
508,,1,,508114,,3,1997-01-19,2001-04-27
508,,1,,508115,,3,1997-01-19,2001-04-27
508,,1,,508117,,3,1997-01-19,2001-04-27
508,,1,,508118,,3,1997-01-19,2001-04-01
508,,1,,508120,,3,1997-01-19,2001-04-27
508,,1,,508122,,3,1997-01-19,2001-04-27
508,,1,,508123,William Roscoe,3,1997-01-19,2001-04-27
508,,1,,508124,,3,1997-01-19,2001-04-27
508,,1,,508125,,3,1997-01-19,2001-04-27
508,,1,,508126,,3,1997-01-19,2001-04-27
508,,1,,508127,,3,1997-01-19,2001-04-27
508,,1,,508128,,3,1997-01-19,2001-04-27
508,,1,,508130,,3,1997-01-19,2001-04-27
508,,1,,508131,,3,1997-01-19,2001-04-27
508,,1,,508134,,3,1997-01-19,2001-04-27
508,,1,,508136,Wilfred Owen MC,3,1997-01-19,2001-04-27
508,,1,,508137,,3,1997-01-19,2001-04-27
508,,1,,508138,,3,1997-01-19,2001-04-27
508,,1,,508139,,3,1997-01-19,2001-04-27
508,,1,,508140,,3,1997-01-19,2001-04-27
508,,1,,508141,,3,1997-01-19,2001-04-27
508,,1,,508143,,3,1997-01-19,2001-04-27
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
WHERE train_operator_id = 25
  AND train_brand_id IS NOT DISTINCT FROM NULL;

INSERT INTO public.train_vehicle_operator (
    train_vehicle_id,
    train_operator_id,
    train_brand_id,
    dates)
SELECT
    train_vehicle.train_vehicle_id,
    25,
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
