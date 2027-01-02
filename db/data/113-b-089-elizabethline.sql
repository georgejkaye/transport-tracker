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
315,,8,,315837,,4,2022-05-24,2022-12-09
315,,8,,315847,,4,2022-05-24,2022-12-09
315,,8,,315853,,4,2022-05-24,2022-12-09
315,,8,,315856,,4,2022-05-24,2022-12-09
345,Aventra,0,,345001,,9,2022-05-24,
345,Aventra,0,,345002,,9,2022-05-24,
345,Aventra,0,,345003,,9,2022-05-24,
345,Aventra,0,,345004,,9,2022-05-24,
345,Aventra,0,,345005,,9,2022-05-24,
345,Aventra,0,,345006,,9,2022-05-24,
345,Aventra,0,,345007,,9,2022-05-24,
345,Aventra,0,,345008,,9,2022-05-24,
345,Aventra,0,,345009,,9,2022-05-24,
345,Aventra,0,,345010,,9,2022-05-24,
345,Aventra,0,,345011,,9,2022-05-24,
345,Aventra,0,,345012,,9,2022-05-24,
345,Aventra,0,,345013,,9,2022-05-24,
345,Aventra,0,,345014,,9,2022-05-24,
345,Aventra,0,,345015,,9,2022-05-24,
345,Aventra,0,,345016,,9,2022-05-24,
345,Aventra,0,,345017,,9,2022-05-24,
345,Aventra,0,,345018,,9,2022-05-24,
345,Aventra,0,,345019,,9,2022-05-24,
345,Aventra,0,,345020,,9,2022-05-24,
345,Aventra,0,,345021,,9,2022-05-24,
345,Aventra,0,,345022,,9,2022-05-24,
345,Aventra,0,,345023,,9,2022-05-24,
345,Aventra,0,,345024,,9,2022-05-24,
345,Aventra,0,,345025,,9,2022-05-24,
345,Aventra,0,,345026,,9,2022-05-24,
345,Aventra,0,,345027,,9,2022-05-24,
345,Aventra,0,,345028,,9,2022-05-24,
345,Aventra,0,,345029,,9,2022-05-24,
345,Aventra,0,,345030,,9,2022-05-24,
345,Aventra,0,,345031,,9,2022-05-24,
345,Aventra,0,,345032,,9,2022-05-24,
345,Aventra,0,,345033,,9,2022-05-24,
345,Aventra,0,,345034,,9,2022-05-24,
345,Aventra,0,,345035,,9,2022-05-24,
345,Aventra,0,,345036,,9,2022-05-24,
345,Aventra,0,,345037,,9,2022-05-24,
345,Aventra,0,,345038,,9,2022-05-24,
345,Aventra,0,,345039,,9,2022-05-24,
345,Aventra,0,,345040,,9,2022-05-24,
345,Aventra,0,,345041,,9,2022-05-24,
345,Aventra,0,,345042,,9,2022-05-24,
345,Aventra,0,,345043,,9,2022-05-24,
345,Aventra,0,,345044,,9,2022-05-24,
345,Aventra,0,,345045,,9,2022-05-24,
345,Aventra,0,,345046,,9,2022-05-24,
345,Aventra,0,,345047,,9,2022-05-24,
345,Aventra,0,,345048,,9,2022-05-24,
345,Aventra,0,,345049,,9,2022-05-24,
345,Aventra,0,,345050,,9,2022-05-24,
345,Aventra,0,,345051,,9,2022-05-24,
345,Aventra,0,,345052,,9,2022-05-24,
345,Aventra,0,,345053,,9,2022-05-24,
345,Aventra,0,,345054,,9,2022-05-24,
345,Aventra,0,,345055,,9,2022-05-24,
345,Aventra,0,,345056,,9,2022-05-24,
345,Aventra,0,,345057,,9,2022-05-24,
345,Aventra,0,,345058,,9,2022-05-24,
345,Aventra,0,,345059,,9,2022-05-24,
345,Aventra,0,,345060,,9,2022-05-24,
345,Aventra,0,,345061,,9,2022-05-24,
345,Aventra,0,,345062,,9,2022-05-24,
345,Aventra,0,,345063,,9,2022-05-24,
345,Aventra,0,,345064,,9,2022-05-24,
345,Aventra,0,,345065,,9,2022-05-24,
345,Aventra,0,,345066,,9,2022-05-24,
345,Aventra,0,,345067,,9,2022-05-24,
345,Aventra,0,,345068,,9,2022-05-24,
345,Aventra,0,,345069,,9,2022-05-24,
345,Aventra,0,,345070,,9,2022-05-24,
345,Aventra,0,,345071,,9,2026-06-01,
345,Aventra,0,,345072,,9,2026-06-01,
345,Aventra,0,,345073,,9,2026-06-01,
345,Aventra,0,,345074,,9,2026-06-01,
345,Aventra,0,,345075,,9,2026-06-01,
345,Aventra,0,,345076,,9,2026-06-01,
345,Aventra,0,,345077,,9,2026-06-01,
345,Aventra,0,,345078,,9,2026-06-01,
345,Aventra,0,,345079,,9,2026-06-01,
345,Aventra,0,,345080,,9,2026-06-01,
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
WHERE train_operator_id = 9
  AND train_brand_id IS NOT DISTINCT FROM NULL;

INSERT INTO public.train_vehicle_operator (
    train_vehicle_id,
    train_operator_id,
    train_brand_id,
    dates)
SELECT
    train_vehicle.train_vehicle_id,
    9,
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
