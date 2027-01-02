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
86,,2,,86205,,1,2008-05-01,2009-01-01
86,,2,,86217,,1,2008-05-01,2009-01-01
86,,2,,86221,,1,2008-05-01,2009-01-01
86,,2,,86235,,1,2008-05-01,2009-01-01
170,Turbostar,3,,170393,,3,2000-09-25,2005-05-01
170,Turbostar,3,,170394,,3,2000-09-25,2005-05-01
170,Turbostar,3,,170395,,3,2000-09-25,2005-05-01
170,Turbostar,3,,170396,,3,2000-09-25,2005-05-01
180,Adelante,1,,180109,,5,2008-12-01,2020-03-01
180,Adelante,1,,180110,,5,2009-05-01,2020-03-01
180,Adelante,1,,180111,,5,2008-12-01,2020-03-01
180,Adelante,1,,180113,,5,2009-05-01,2020-03-01
222,Pioneer,1,,222101,,4,2005-05-01,2009-01-01
222,Pioneer,1,,222102,,4,2005-05-01,2009-01-01
222,Pioneer,1,,222103,,4,2005-05-01,2009-01-01
222,Pioneer,1,,222104,,4,2005-05-01,2009-01-01
802,Paragon,3,,802301,,5,2019-12-05,2033-01-01
802,Paragon,3,,802302,,5,2019-12-05,2033-01-01
802,Paragon,3,,802303,,5,2019-12-05,2033-01-01
802,Paragon,3,,802304,,5,2019-12-05,2033-01-01
802,Paragon,3,,802305,,5,2019-12-05,2033-01-01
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
WHERE train_operator_id = 18
  AND train_brand_id IS NOT DISTINCT FROM NULL;

INSERT INTO public.train_vehicle_operator (
    train_vehicle_id,
    train_operator_id,
    train_brand_id,
    dates)
SELECT
    train_vehicle.train_vehicle_id,
    18,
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
