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
68,,0,,68019,,1,2019-08-24,2023-05-28
68,,0,,68020,,1,2019-08-24,2023-05-28
68,,0,,68021,,1,2019-08-24,2023-05-28
68,,0,,68022,,1,2019-08-24,2023-05-28
68,,0,,68023,,1,2019-08-24,2023-05-28
68,,0,,68024,,1,2019-08-24,2023-05-28
68,,0,,68025,,1,2019-08-24,2023-05-28
68,,0,,68026,,1,2019-08-24,2023-05-28
68,,0,,68027,,1,2019-08-24,2023-05-28
68,,0,,68028,,1,2019-08-24,2023-05-28
68,,0,,68029,,1,2019-08-24,2023-05-28
68,,0,,68030,,1,2019-08-24,2023-05-28
68,,0,,68031,,1,2019-08-24,2023-05-28
68,,0,,68032,,1,2019-08-24,2023-05-28
185,Desiro,1,,185101,,3,2016-04-01,2023-05-28
185,Desiro,1,,185102,,3,2016-04-01,2023-05-28
185,Desiro,1,,185103,,3,2016-04-01,2023-05-28
185,Desiro,1,,185104,,3,2016-04-01,2023-05-28
185,Desiro,1,,185105,,3,2016-04-01,2023-05-28
185,Desiro,1,,185106,,3,2016-04-01,2023-05-28
185,Desiro,1,,185107,,3,2016-04-01,2023-05-28
185,Desiro,1,,185108,,3,2016-04-01,2023-05-28
185,Desiro,1,,185109,,3,2016-04-01,2023-05-28
185,Desiro,1,,185110,,3,2016-04-01,2023-05-28
185,Desiro,1,,185111,,3,2016-04-01,2023-05-28
185,Desiro,1,,185112,,3,2016-04-01,2023-05-28
185,Desiro,1,,185113,,3,2016-04-01,2023-05-28
185,Desiro,1,,185114,,3,2016-04-01,2023-05-28
185,Desiro,1,,185115,,3,2016-04-01,2023-05-28
185,Desiro,1,,185116,,3,2016-04-01,2023-05-28
185,Desiro,1,,185117,,3,2016-04-01,2023-05-28
185,Desiro,1,,185118,,3,2016-04-01,2023-05-28
185,Desiro,1,,185119,,3,2016-04-01,2023-05-28
185,Desiro,1,,185120,,3,2016-04-01,2023-05-28
185,Desiro,1,,185121,,3,2016-04-01,2023-05-28
185,Desiro,1,,185122,,3,2016-04-01,2023-05-28
185,Desiro,1,,185123,,3,2016-04-01,2023-05-28
185,Desiro,1,,185124,,3,2016-04-01,2023-05-28
185,Desiro,1,,185125,,3,2016-04-01,2023-05-28
185,Desiro,1,,185126,,3,2016-04-01,2023-05-28
185,Desiro,1,,185127,,3,2016-04-01,2023-05-28
185,Desiro,1,,185128,,3,2016-04-01,2023-05-28
185,Desiro,1,,185129,,3,2016-04-01,2023-05-28
185,Desiro,1,,185130,,3,2016-04-01,2023-05-28
185,Desiro,1,,185131,,3,2016-04-01,2023-05-28
185,Desiro,1,,185132,,3,2016-04-01,2023-05-28
185,Desiro,1,,185133,,3,2016-04-01,2023-05-28
185,Desiro,1,,185134,,3,2016-04-01,2023-05-28
185,Desiro,1,,185135,,3,2016-04-01,2023-05-28
185,Desiro,1,,185136,,3,2016-04-01,2023-05-28
185,Desiro,1,,185137,,3,2016-04-01,2023-05-28
185,Desiro,1,,185138,,3,2016-04-01,2023-05-28
185,Desiro,1,,185139,,3,2016-04-01,2023-05-28
185,Desiro,1,,185140,,3,2016-04-01,2023-05-28
185,Desiro,1,,185141,,3,2016-04-01,2023-05-28
185,Desiro,1,,185142,,3,2016-04-01,2023-05-28
185,Desiro,1,,185143,,3,2016-04-01,2023-05-28
185,Desiro,1,,185144,,3,2016-04-01,2023-05-28
185,Desiro,1,,185145,,3,2016-04-01,2023-05-28
185,Desiro,1,,185146,,3,2016-04-01,2023-05-28
185,Desiro,1,,185147,,3,2016-04-01,2023-05-28
185,Desiro,1,,185148,,3,2016-04-01,2023-05-28
185,Desiro,1,,185149,,3,2016-04-01,2023-05-28
185,Desiro,1,,185150,,3,2016-04-01,2023-05-28
185,Desiro,1,,185151,,3,2016-04-01,2023-05-28
350,Desiro,4,,350401,,4,2016-04-01,2020-02-01
350,Desiro,4,,350402,,4,2016-04-01,2020-02-01
350,Desiro,4,,350403,,4,2016-04-01,2020-02-01
350,Desiro,4,,350404,,4,2016-04-01,2020-02-01
350,Desiro,4,,350405,,4,2016-04-01,2020-02-01
350,Desiro,4,,350406,,4,2016-04-01,2020-02-01
350,Desiro,4,,350407,,4,2016-04-01,2020-02-01
350,Desiro,4,,350408,,4,2016-04-01,2020-02-01
350,Desiro,4,,350409,,4,2016-04-01,2020-02-01
350,Desiro,4,,350410,,4,2016-04-01,2020-02-01
377,Electrostar,3,,377327,,3,2018-05-01,2018-12-01
377,Electrostar,3,,377328,,3,2018-05-01,2018-12-01
397,Nova 2,0,,397001,,5,2019-11-30,2023-05-28
397,Nova 2,0,,397002,,5,2019-11-30,2023-05-28
397,Nova 2,0,,397003,,5,2019-11-30,2023-05-28
397,Nova 2,0,,397004,,5,2019-11-30,2023-05-28
397,Nova 2,0,,397005,,5,2019-11-30,2023-05-28
397,Nova 2,0,,397006,,5,2019-11-30,2023-05-28
397,Nova 2,0,,397007,,5,2019-11-30,2023-05-28
397,Nova 2,0,,397008,,5,2019-11-30,2023-05-28
397,Nova 2,0,,397009,,5,2019-11-30,2023-05-28
397,Nova 2,0,,397010,,5,2019-11-30,2023-05-28
397,Nova 2,0,,397011,,5,2019-11-30,2023-05-28
397,Nova 2,0,,397012,,5,2019-11-30,2023-05-28
802,Nova 1,2,,802201,,5,2019-09-28,2023-05-28
802,Nova 1,2,,802202,,5,2019-09-28,2023-05-28
802,Nova 1,2,,802203,,5,2019-09-28,2023-05-28
802,Nova 1,2,,802204,,5,2019-09-28,2023-05-28
802,Nova 1,2,,802205,,5,2019-09-28,2023-05-28
802,Nova 1,2,,802206,,5,2019-09-28,2023-05-28
802,Nova 1,2,,802207,,5,2019-09-28,2023-05-28
802,Nova 1,2,,802208,,5,2019-09-28,2023-05-28
802,Nova 1,2,,802209,,5,2019-09-28,2023-05-28
802,Nova 1,2,,802210,,5,2019-09-28,2023-05-28
802,Nova 1,2,,802211,,5,2019-09-28,2023-05-28
802,Nova 1,2,,802212,,5,2019-09-28,2023-05-28
802,Nova 1,2,,802213,,5,2019-09-28,2023-05-28
802,Nova 1,2,,802214,,5,2019-09-28,2023-05-28
802,Nova 1,2,,802215,,5,2019-09-28,2023-05-28
802,Nova 1,2,,802216,,5,2019-09-28,2023-05-28
802,Nova 1,2,,802217,,5,2019-09-28,2023-05-28
802,Nova 1,2,,802218,,5,2019-09-28,2023-05-28
802,Nova 1,2,,802219,,5,2019-09-28,2023-05-28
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
WHERE train_operator_id = 35
  AND train_brand_id IS NOT DISTINCT FROM NULL;

INSERT INTO public.train_vehicle_operator (
    train_vehicle_id,
    train_operator_id,
    train_brand_id,
    dates)
SELECT
    train_vehicle.train_vehicle_id,
    35,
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
