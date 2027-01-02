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
43,HST,2,,43206,,1,2015-03-01,2018-06-24
43,HST,2,,43238,,1,2015-03-01,2018-06-24
43,HST,2,,43251,,1,2015-03-01,2018-06-24
43,HST,2,,43257,,1,2015-03-01,2018-06-24
43,HST,2,,43272,,1,2015-03-01,2018-06-24
43,HST,2,,43274,,1,2015-03-01,2018-06-24
43,HST,2,,43277,,1,2015-03-01,2018-06-24
43,HST,2,,43290,,1,2015-03-01,2018-06-24
43,HST,2,,43295,,1,2015-03-01,2018-06-24
43,HST,2,,43296,,1,2015-03-01,2018-06-24
43,HST,2,,43299,,1,2015-03-01,2018-06-24
43,HST,2,,43300,,1,2015-03-01,2018-06-24
43,HST,2,,43302,,1,2015-03-01,2018-06-24
43,HST,2,,43305,,1,2015-03-01,2018-06-24
43,HST,2,,43306,,1,2015-03-01,2018-06-24
43,HST,2,,43307,,1,2015-03-01,2018-06-24
43,HST,2,,43308,,1,2015-03-01,2018-06-24
43,HST,2,,43309,,1,2015-03-01,2018-06-24
43,HST,2,,43310,,1,2015-03-01,2018-06-24
43,HST,2,,43311,,1,2015-03-01,2018-06-24
43,HST,2,,43312,,1,2015-03-01,2018-06-24
43,HST,2,,43313,,1,2015-03-01,2018-06-24
43,HST,2,,43314,,1,2015-03-01,2018-06-24
43,HST,2,,43315,,1,2015-03-01,2018-06-24
43,HST,2,,43316,,1,2015-03-01,2018-06-24
43,HST,2,,43317,,1,2015-03-01,2018-06-24
43,HST,2,,43318,,1,2015-03-01,2018-06-24
43,HST,2,,43319,,1,2015-03-01,2018-06-24
43,HST,2,,43320,,1,2015-03-01,2018-06-24
67,,0,,67016,,1,2015-03-01,2018-06-24
67,,0,,67017,,1,2015-03-01,2018-06-24
67,,0,,67018,,1,2015-03-01,2018-06-24
67,,0,,67019,,1,2015-03-01,2018-06-24
67,,0,,67020,,1,2015-03-01,2018-06-24
67,,0,,67021,,1,2015-03-01,2018-06-24
67,,0,,67022,,1,2015-03-01,2018-06-24
90,,0,,90019,,1,2015-03-01,2017-05-19
90,,0,,90024,,1,2015-03-01,2017-05-19
91,InterCity 225,1,,91101,,1,2015-03-01,2018-06-24
91,InterCity 225,1,,91102,,1,2015-03-01,2018-06-24
91,InterCity 225,1,,91103,,1,2015-03-01,2018-06-24
91,InterCity 225,1,,91104,,1,2015-03-01,2018-06-24
91,InterCity 225,1,,91105,,1,2015-03-01,2018-06-24
91,InterCity 225,1,,91106,,1,2015-03-01,2018-06-24
91,InterCity 225,1,,91107,,1,2015-03-01,2018-06-24
91,InterCity 225,1,,91108,,1,2015-03-01,2018-06-24
91,InterCity 225,1,,91109,,1,2015-03-01,2018-06-24
91,InterCity 225,1,,91110,,1,2015-03-01,2018-06-24
91,InterCity 225,1,,91111,,1,2015-03-01,2018-06-24
91,InterCity 225,1,,91112,,1,2015-03-01,2018-06-24
91,InterCity 225,1,,91113,,1,2015-03-01,2018-06-24
91,InterCity 225,1,,91114,,1,2015-03-01,2018-06-24
91,InterCity 225,1,,91115,,1,2015-03-01,2018-06-24
91,InterCity 225,1,,91116,,1,2015-03-01,2018-06-24
91,InterCity 225,1,,91117,,1,2015-03-01,2018-06-24
91,InterCity 225,1,,91118,,1,2015-03-01,2018-06-24
91,InterCity 225,1,,91119,,1,2015-03-01,2018-06-24
91,InterCity 225,1,,91120,,1,2015-03-01,2018-06-24
91,InterCity 225,1,,91121,,1,2015-03-01,2018-06-24
91,InterCity 225,1,,91122,,1,2015-03-01,2018-06-24
91,InterCity 225,1,,91124,,1,2015-03-01,2018-06-24
91,InterCity 225,1,,91125,,1,2015-03-01,2018-06-24
91,InterCity 225,1,,91126,,1,2015-03-01,2018-06-24
91,InterCity 225,1,,91127,,1,2015-03-01,2018-06-24
91,InterCity 225,1,,91128,,1,2015-03-01,2018-06-24
91,InterCity 225,1,,91129,,1,2015-03-01,2018-06-24
91,InterCity 225,1,,91130,,1,2015-03-01,2018-06-24
91,InterCity 225,1,,91131,,1,2015-03-01,2018-06-24
91,InterCity 225,1,,91132,,1,2015-03-01,2018-06-24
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
WHERE train_operator_id = 58
  AND train_brand_id IS NOT DISTINCT FROM NULL;

INSERT INTO public.train_vehicle_operator (
    train_vehicle_id,
    train_operator_id,
    train_brand_id,
    dates)
SELECT
    train_vehicle.train_vehicle_id,
    58,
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
