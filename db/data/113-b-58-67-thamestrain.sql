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
117,,0,,117302,,3,1996-10-13,1999-05-01
117,,0,,117309,,3,1996-10-13,1999-05-01
117,,0,,117312,,3,1996-10-13,1999-05-01
121,Bubble Car,0,,121024,,1,1996-10-13,1999-05-01
121,Bubble Car,0,,121034,,1,1996-10-13,1999-05-01
165,Networker Turbo,1,,165101,,3,1996-10-13,2004-04-01
165,Networker Turbo,1,,165102,,3,1996-10-13,2004-04-01
165,Networker Turbo,1,,165103,,3,1996-10-13,2004-04-01
165,Networker Turbo,1,,165104,,3,1996-10-13,2004-04-01
165,Networker Turbo,1,,165105,,3,1996-10-13,2004-04-01
165,Networker Turbo,1,,165106,,3,1996-10-13,2004-04-01
165,Networker Turbo,1,,165107,,3,1996-10-13,2004-04-01
165,Networker Turbo,1,,165108,,3,1996-10-13,2004-04-01
165,Networker Turbo,1,,165109,,3,1996-10-13,2004-04-01
165,Networker Turbo,1,,165110,,3,1996-10-13,2004-04-01
165,Networker Turbo,1,,165111,,3,1996-10-13,2004-04-01
165,Networker Turbo,1,,165112,,3,1996-10-13,2004-04-01
165,Networker Turbo,1,,165113,,3,1996-10-13,2004-04-01
165,Networker Turbo,1,,165114,,3,1996-10-13,2004-04-01
165,Networker Turbo,1,,165115,,3,1996-10-13,1999-10-05
165,Networker Turbo,1,,165116,,3,1996-10-13,2004-04-01
165,Networker Turbo,1,,165117,,3,1996-10-13,2004-04-01
165,Networker Turbo,1,,165118,,2,1996-10-13,2004-04-01
165,Networker Turbo,1,,165119,,2,1996-10-13,2004-04-01
165,Networker Turbo,1,,165120,,2,1996-10-13,2004-04-01
165,Networker Turbo,1,,165121,,2,1996-10-13,2004-04-01
165,Networker Turbo,1,,165122,,2,1996-10-13,2004-04-01
165,Networker Turbo,1,,165123,,2,1996-10-13,2004-04-01
165,Networker Turbo,1,,165124,,2,1996-10-13,2004-04-01
165,Networker Turbo,1,,165125,,2,1996-10-13,2004-04-01
165,Networker Turbo,1,,165126,,2,1996-10-13,2004-04-01
165,Networker Turbo,1,,165127,,2,1996-10-13,2004-04-01
165,Networker Turbo,1,,165128,,2,1996-10-13,2004-04-01
165,Networker Turbo,1,,165129,,2,1996-10-13,2004-04-01
165,Networker Turbo,1,,165130,,2,1996-10-13,2004-04-01
165,Networker Turbo,1,,165131,,2,1996-10-13,2004-04-01
165,Networker Turbo,1,,165132,,2,1996-10-13,2004-04-01
165,Networker Turbo,1,,165133,,2,1996-10-13,2004-04-01
165,Networker Turbo,1,,165134,,2,1996-10-13,2004-04-01
165,Networker Turbo,1,,165135,,2,1996-10-13,2004-04-01
165,Networker Turbo,1,,165136,,2,1996-10-13,2004-04-01
165,Networker Turbo,1,,165137,,2,1996-10-13,2004-04-01
166,Networker Turbo Express,,,166201,,3,1996-10-13,2004-04-01
166,Networker Turbo Express,,,166202,,3,1996-10-13,2004-04-01
166,Networker Turbo Express,,,166203,,3,1996-10-13,2004-04-01
166,Networker Turbo Express,,,166204,,3,1996-10-13,2004-04-01
166,Networker Turbo Express,,,166205,,3,1996-10-13,2004-04-01
166,Networker Turbo Express,,,166206,,3,1996-10-13,2004-04-01
166,Networker Turbo Express,,,166207,,3,1996-10-13,2004-04-01
166,Networker Turbo Express,,,166208,,3,1996-10-13,2004-04-01
166,Networker Turbo Express,,,166209,,3,1996-10-13,2004-04-01
166,Networker Turbo Express,,,166210,,3,1996-10-13,2004-04-01
166,Networker Turbo Express,,,166211,,3,1996-10-13,2004-04-01
166,Networker Turbo Express,,,166212,,3,1996-10-13,2004-04-01
166,Networker Turbo Express,,,166213,,3,1996-10-13,2004-04-01
166,Networker Turbo Express,,,166214,,3,1996-10-13,2004-04-01
166,Networker Turbo Express,,,166215,,3,1996-10-13,2004-04-01
166,Networker Turbo Express,,,166216,,3,1996-10-13,2004-04-01
166,Networker Turbo Express,,,166217,,3,1996-10-13,2004-04-01
166,Networker Turbo Express,,,166218,,3,1996-10-13,2004-04-01
166,Networker Turbo Express,,,166219,,3,1996-10-13,2004-04-01
166,Networker Turbo Express,,,166220,,3,1996-10-13,2004-04-01
166,Networker Turbo Express,,,166221,,3,1996-10-13,2004-04-01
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
WHERE train_operator_id = 67
  AND train_brand_id IS NOT DISTINCT FROM NULL;

INSERT INTO public.train_vehicle_operator (
    train_vehicle_id,
    train_operator_id,
    train_brand_id,
    dates)
SELECT
    train_vehicle.train_vehicle_id,
    67,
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
