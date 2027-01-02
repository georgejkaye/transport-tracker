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
43,HST,2,,43206,,1,2018-06-24,2019-12-15
43,HST,2,,43238,,1,2018-06-24,2019-12-15
43,HST,2,,43251,,1,2018-06-24,2019-12-15
43,HST,2,,43257,,1,2018-06-24,2019-12-15
43,HST,2,,43272,,1,2018-06-24,2019-12-15
43,HST,2,,43274,,1,2018-06-24,2019-12-15
43,HST,2,,43277,,1,2018-06-24,2019-12-15
43,HST,2,,43290,,1,2018-06-24,2019-12-15
43,HST,2,,43295,,1,2018-06-24,2019-12-15
43,HST,2,,43296,,1,2018-06-24,2019-12-15
43,HST,2,,43299,,1,2018-06-24,2019-12-15
43,HST,2,,43300,,1,2018-06-24,2019-12-15
43,HST,2,,43302,,1,2018-06-24,2019-12-15
43,HST,2,,43305,,1,2018-06-24,2019-12-15
43,HST,2,,43306,,1,2018-06-24,2019-12-15
43,HST,2,,43307,,1,2018-06-24,2019-12-15
43,HST,2,,43308,,1,2018-06-24,2019-12-15
43,HST,2,,43309,,1,2018-06-24,2019-12-15
43,HST,2,,43310,,1,2018-06-24,2019-12-15
43,HST,2,,43311,,1,2018-06-24,2019-12-15
43,HST,2,,43312,,1,2018-06-24,2019-12-15
43,HST,2,,43313,,1,2018-06-24,2019-12-15
43,HST,2,,43314,,1,2018-06-24,2019-12-15
43,HST,2,,43315,,1,2018-06-24,2019-12-15
43,HST,2,,43316,,1,2018-06-24,2019-12-15
43,HST,2,,43317,,1,2018-06-24,2019-12-15
43,HST,2,,43318,,1,2018-06-24,2019-12-15
43,HST,2,,43319,,1,2018-06-24,2019-12-15
43,HST,2,,43320,,1,2018-06-24,2019-12-15
67,,0,,67016,,1,2018-06-24,
67,,0,,67017,,1,2018-06-24,
67,,0,,67018,,1,2018-06-24,
67,,0,,67019,,1,2018-06-24,
67,,0,,67020,,1,2018-06-24,
67,,0,,67021,,1,2018-06-24,
67,,0,,67022,,1,2018-06-24,
91,InterCity 225,1,,91101,,1,2018-06-24,
91,InterCity 225,1,,91102,,1,2018-06-24,2021-12-01
91,InterCity 225,1,,91103,,1,2018-06-24,2021-12-01
91,InterCity 225,1,,91104,,1,2018-06-24,2021-12-01
91,InterCity 225,1,,91105,,1,2018-06-24,
91,InterCity 225,1,,91106,,1,2018-06-24,
91,InterCity 225,1,,91107,,1,2018-06-24,
91,InterCity 225,1,,91108,,1,2018-06-24,2021-12-01
91,InterCity 225,1,,91109,,1,2018-06-24,
91,InterCity 225,1,,91110,,1,2018-06-24,
91,InterCity 225,1,,91111,,1,2018-06-24,
91,InterCity 225,1,,91112,,1,2018-06-24,2021-12-01
91,InterCity 225,1,,91113,,1,2018-06-24,2021-12-01
91,InterCity 225,1,,91114,,1,2018-06-24,
91,InterCity 225,1,,91115,,1,2018-06-24,2021-12-01
91,InterCity 225,1,,91116,,1,2018-06-24,2021-12-01
91,InterCity 225,1,,91117,,1,2018-06-24,2021-12-01
91,InterCity 225,1,,91118,,1,2018-06-24,2021-12-01
91,InterCity 225,1,,91119,,1,2018-06-24,
91,InterCity 225,1,,91120,,1,2018-06-24,2021-12-01
91,InterCity 225,1,,91121,,1,2018-06-24,2021-12-01
91,InterCity 225,1,,91122,,1,2018-06-24,2021-12-01
91,InterCity 225,1,,91124,,1,2018-06-24,
91,InterCity 225,1,,91125,,1,2018-06-24,2021-12-01
91,InterCity 225,1,,91126,,1,2018-06-24,2021-12-01
91,InterCity 225,1,,91127,,1,2018-06-24,
91,InterCity 225,1,,91128,,1,2018-06-24,2021-12-01
91,InterCity 225,1,,91129,,1,2018-06-24,2021-12-01
91,InterCity 225,1,,91130,,1,2018-06-24,
91,InterCity 225,1,,91131,,1,2018-06-24,2021-12-01
91,InterCity 225,1,,91132,,1,2018-06-24,2021-12-01
800,Azuma,1,,800101,,9,2019-08-01,
800,Azuma,1,,800102,,9,2019-08-01,
800,Azuma,1,,800103,,9,2019-08-01,
800,Azuma,1,,800104,,9,2019-08-01,
800,Azuma,1,,800105,,9,2019-08-01,
800,Azuma,1,,800106,,9,2019-08-01,
800,Azuma,1,,800107,,9,2019-08-01,
800,Azuma,1,,800108,,9,2019-08-01,
800,Azuma,1,,800109,,9,2019-08-01,
800,Azuma,1,,800110,,9,2019-08-01,
800,Azuma,1,,800111,,9,2019-08-01,
800,Azuma,1,,800112,,9,2019-08-01,
800,Azuma,1,,800113,,9,2019-08-01,
800,Azuma,2,,800201,,5,2019-05-15,
800,Azuma,2,,800202,,5,2019-05-15,
800,Azuma,2,,800203,,5,2019-05-15,
800,Azuma,2,,800204,,5,2019-05-15,
800,Azuma,2,,800205,,5,2019-05-15,
800,Azuma,2,,800206,,5,2019-05-15,
800,Azuma,2,,800207,,5,2019-05-15,
800,Azuma,2,,800208,,5,2019-05-15,
800,Azuma,2,,800209,,5,2019-05-15,
800,Azuma,2,,800210,,5,2019-05-15,
801,Azuma,1,,801101,,5,2019-11-18,
801,Azuma,1,,801102,,5,2019-11-18,
801,Azuma,1,,801103,,5,2019-11-18,
801,Azuma,1,,801104,,5,2019-11-18,
801,Azuma,1,,801105,,5,2019-11-18,
801,Azuma,1,,801106,,5,2019-11-18,
801,Azuma,1,,801107,,5,2019-11-18,
801,Azuma,1,,801108,,5,2019-11-18,
801,Azuma,1,,801109,,5,2019-11-18,
801,Azuma,1,,801110,,5,2019-11-18,
801,Azuma,1,,801111,,5,2019-11-18,
801,Azuma,1,,801112,,5,2019-11-18,
801,Azuma,2,,801201,,9,2019-09-16,
801,Azuma,2,,801202,,9,2019-09-16,
801,Azuma,2,,801203,,9,2019-09-16,
801,Azuma,2,,801204,,9,2019-09-16,
801,Azuma,2,,801205,,9,2019-09-16,
801,Azuma,2,,801206,,9,2019-09-16,
801,Azuma,2,,801207,,9,2019-09-16,
801,Azuma,2,,801208,,9,2019-09-16,
801,Azuma,2,,801209,,9,2019-09-16,
801,Azuma,2,,801210,,9,2019-09-16,
801,Azuma,2,,801211,,9,2019-09-16,
801,Azuma,2,,801212,,9,2019-09-16,
801,Azuma,2,,801213,,9,2019-09-16,
801,Azuma,2,,801214,,9,2019-09-16,
801,Azuma,2,,801215,,9,2019-09-16,
801,Azuma,2,,801216,,9,2019-09-16,
801,Azuma,2,,801217,,9,2019-09-16,
801,Azuma,2,,801218,,9,2019-09-16,
801,Azuma,2,,801219,,9,2019-09-16,
801,Azuma,2,,801220,,9,2019-09-16,
801,Azuma,2,,801221,,9,2019-09-16,
801,Azuma,2,,801222,,9,2019-09-16,
801,Azuma,2,,801223,,9,2019-09-16,
801,Azuma,2,,801224,,9,2019-09-16,
801,Azuma,2,,801225,,9,2019-09-16,
801,Azuma,2,,801226,,9,2019-09-16,
801,Azuma,2,,801227,,9,2019-09-16,
801,Azuma,2,,801228,,9,2019-09-16,
801,Azuma,2,,801229,,9,2019-09-16,
801,Azuma,2,,801230,,9,2019-09-16,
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
WHERE train_operator_id = 20
  AND train_brand_id IS NOT DISTINCT FROM NULL;

INSERT INTO public.train_vehicle_operator (
    train_vehicle_id,
    train_operator_id,
    train_brand_id,
    dates)
SELECT
    train_vehicle.train_vehicle_id,
    20,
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
