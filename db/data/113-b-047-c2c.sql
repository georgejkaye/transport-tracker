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
357,Electrostar,0,,357001,,4,2025-07-20,
357,Electrostar,0,,357002,,4,2025-07-20,
357,Electrostar,0,,357003,,4,2025-07-20,
357,Electrostar,0,,357004,,4,2025-07-20,
357,Electrostar,0,,357005,,4,2025-07-20,
357,Electrostar,0,,357006,,4,2025-07-20,
357,Electrostar,0,,357007,,4,2025-07-20,
357,Electrostar,0,,357008,,4,2025-07-20,
357,Electrostar,0,,357009,,4,2025-07-20,
357,Electrostar,0,,357010,,4,2025-07-20,
357,Electrostar,0,,357011,,4,2025-07-20,
357,Electrostar,0,,357012,,4,2025-07-20,
357,Electrostar,0,,357013,,4,2025-07-20,
357,Electrostar,0,,357014,,4,2025-07-20,
357,Electrostar,0,,357015,,4,2025-07-20,
357,Electrostar,0,,357016,,4,2025-07-20,
357,Electrostar,0,,357017,,4,2025-07-20,
357,Electrostar,0,,357018,,4,2025-07-20,
357,Electrostar,0,,357019,,4,2025-07-20,
357,Electrostar,0,,357020,,4,2025-07-20,
357,Electrostar,0,,357021,,4,2025-07-20,
357,Electrostar,0,,357022,,4,2025-07-20,
357,Electrostar,0,,357023,,4,2025-07-20,
357,Electrostar,0,,357024,,4,2025-07-20,
357,Electrostar,0,,357025,,4,2025-07-20,
357,Electrostar,0,,357026,,4,2025-07-20,
357,Electrostar,0,,357027,,4,2025-07-20,
357,Electrostar,0,,357028,,4,2025-07-20,
357,Electrostar,0,,357029,,4,2025-07-20,
357,Electrostar,0,,357030,,4,2025-07-20,
357,Electrostar,0,,357031,,4,2025-07-20,
357,Electrostar,0,,357032,,4,2025-07-20,
357,Electrostar,0,,357033,,4,2025-07-20,
357,Electrostar,0,,357034,,4,2025-07-20,
357,Electrostar,0,,357035,,4,2025-07-20,
357,Electrostar,0,,357036,,4,2025-07-20,
357,Electrostar,0,,357037,,4,2025-07-20,
357,Electrostar,0,,357038,,4,2025-07-20,
357,Electrostar,0,,357039,,4,2025-07-20,
357,Electrostar,0,,357040,,4,2025-07-20,
357,Electrostar,0,,357041,,4,2025-07-20,
357,Electrostar,0,,357042,,4,2025-07-20,
357,Electrostar,0,,357043,,4,2025-07-20,
357,Electrostar,0,,357044,,4,2025-07-20,
357,Electrostar,0,,357045,,4,2025-07-20,
357,Electrostar,0,,357046,,4,2025-07-20,
357,Electrostar,2,,357201,,4,2025-07-20,
357,Electrostar,2,,357202,,4,2025-07-20,
357,Electrostar,2,,357203,,4,2025-07-20,
357,Electrostar,2,,357204,,4,2025-07-20,
357,Electrostar,2,,357205,,4,2025-07-20,
357,Electrostar,2,,357206,,4,2025-07-20,
357,Electrostar,2,,357207,,4,2025-07-20,
357,Electrostar,2,,357208,,4,2025-07-20,
357,Electrostar,2,,357209,,4,2025-07-20,
357,Electrostar,2,,357210,,4,2025-07-20,
357,Electrostar,2,,357211,,4,2025-07-20,
357,Electrostar,2,,357212,,4,2025-07-20,
357,Electrostar,2,,357213,,4,2025-07-20,
357,Electrostar,2,,357214,,4,2025-07-20,
357,Electrostar,2,,357215,,4,2025-07-20,
357,Electrostar,2,,357216,,4,2025-07-20,
357,Electrostar,2,,357217,,4,2025-07-20,
357,Electrostar,2,,357218,,4,2025-07-20,
357,Electrostar,2,,357219,,4,2025-07-20,
357,Electrostar,2,,357220,,4,2025-07-20,
357,Electrostar,2,,357221,,4,2025-07-20,
357,Electrostar,2,,357222,,4,2025-07-20,
357,Electrostar,2,,357223,,4,2025-07-20,
357,Electrostar,2,,357224,,4,2025-07-20,
357,Electrostar,2,,357225,,4,2025-07-20,
357,Electrostar,2,,357226,,4,2025-07-20,
357,Electrostar,2,,357227,,4,2025-07-20,
357,Electrostar,2,,357228,,4,2025-07-20,
720,Aventra,6,,720601,,5,2025-07-20,
720,Aventra,6,,720602,,5,2025-07-20,
720,Aventra,6,,720603,,5,2025-07-20,
720,Aventra,6,,720604,,5,2025-07-20,
720,Aventra,6,,720605,,5,2025-07-20,
720,Aventra,6,,720606,,5,2025-07-20,
720,Aventra,6,,720607,,5,2025-07-20,
720,Aventra,6,,720608,,5,2025-07-20,
720,Aventra,6,,720609,,5,2025-07-20,
720,Aventra,6,,720610,,5,2025-07-20,
720,Aventra,6,,720611,,5,2025-07-20,
720,Aventra,6,,720612,,5,2025-07-20,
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
WHERE train_operator_id = 52
  AND train_brand_id IS NOT DISTINCT FROM NULL;

INSERT INTO public.train_vehicle_operator (
    train_vehicle_id,
    train_operator_id,
    train_brand_id,
    dates)
SELECT
    train_vehicle.train_vehicle_id,
    52,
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
