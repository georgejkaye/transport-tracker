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
150,Sprinter,1,,150122,,2,2007-11-11,2010-09-01
150,Sprinter,1,,150124,,2,2007-11-11,2010-09-01
150,Sprinter,1,,150125,,2,2007-11-11,2010-09-01
150,Sprinter,1,,150126,,2,2007-11-11,2010-09-01
150,Sprinter,1,,150131,,2,2007-11-11,2010-09-01
150,Sprinter,1,,150132,,2,2007-11-11,2010-09-01
172,Turbostar,0,,172001,,2,2010-07-01,2019-05-01
172,Turbostar,0,,172002,,2,2010-07-01,2019-05-01
172,Turbostar,0,,172003,,2,2010-07-01,2019-05-01
172,Turbostar,0,,172004,,2,2010-07-01,2019-05-01
172,Turbostar,0,,172005,,2,2010-07-01,2019-05-01
172,Turbostar,0,,172006,,2,2010-07-01,2019-05-01
172,Turbostar,0,,172007,,2,2010-07-01,2019-05-01
172,Turbostar,0,,172008,,2,2010-07-01,2019-05-01
313,,1,,313101,,3,2007-11-11,2010-09-24
313,,1,,313102,,3,2007-11-11,2010-09-24
313,,1,,313103,,3,2007-11-11,2010-09-24
313,,1,,313104,,3,2007-11-11,2010-09-24
313,,1,,313105,,3,2007-11-11,2010-09-24
313,,1,,313106,,3,2007-11-11,2010-09-24
313,,1,,313107,,3,2007-11-11,2010-09-24
313,,1,,313108,,3,2007-11-11,2010-09-24
313,,1,,313109,,3,2007-11-11,2010-09-24
313,,1,,313110,,3,2007-11-11,2010-09-24
313,,1,,313111,,3,2007-11-11,2010-09-24
313,,1,,313112,,3,2007-11-11,2010-09-24
313,,1,,313113,,3,2007-11-11,2010-09-24
313,,1,,313114,,3,2007-11-11,2010-09-24
313,,1,,313115,,3,2007-11-11,2010-09-24
313,,1,,313116,,3,2007-11-11,2010-09-24
313,,1,,313117,,3,2007-11-11,2010-09-24
313,,1,,313118,,3,2007-11-11,2010-09-24
313,,1,,313119,,3,2007-11-11,2010-09-24
313,,1,,313120,,3,2007-11-11,2010-09-24
313,,1,,313121,,3,2007-11-11,2010-09-24
313,,1,,313122,,3,2007-11-11,2010-09-24
313,,1,,313123,,3,2007-11-11,2010-09-24
315,,8,,315801,,4,2015-05-31,2020-07-17
315,,8,,315802,,4,2015-05-31,2020-07-17
315,,8,,315803,,4,2015-05-31,2020-07-17
315,,8,,315804,,4,2015-05-31,2020-07-17
315,,8,,315805,,4,2015-05-31,2020-07-17
315,,8,,315806,,4,2015-05-31,2020-07-17
315,,8,,315807,,4,2015-05-31,2020-07-17
315,,8,,315808,,4,2015-05-31,2020-07-17
315,,8,,315809,,4,2015-05-31,2020-07-17
315,,8,,315810,,4,2015-05-31,2020-07-17
315,,8,,315811,,4,2015-05-31,2020-07-17
315,,8,,315812,,4,2015-05-31,2020-07-17
315,,8,,315813,,4,2015-05-31,2020-07-17
315,,8,,315814,,4,2015-05-31,2020-07-17
315,,8,,315815,,4,2015-05-31,2020-07-17
315,,8,,315816,,4,2015-05-31,2020-07-17
315,,8,,315817,,4,2015-05-31,2020-07-17
317,Stansted Express,7,,317708,,4,2015-05-31,2020-07-17
317,Stansted Express,7,,317709,,4,2015-05-31,2020-07-17
317,Stansted Express,7,,317710,,4,2015-05-31,2020-07-17
317,Stansted Express,7,,317714,,4,2015-05-31,2020-07-17
317,Stansted Express,7,,317719,,4,2015-05-31,2020-07-17
317,Stansted Express,7,,317722,,4,2015-05-31,2020-07-17
317,Stansted Express,7,,317723,,4,2015-05-31,2020-07-17
317,Stansted Express,7,,317729,,4,2015-05-31,2020-07-17
378,Capitalstar,1,,378135,,5,2010-04-27,
378,Capitalstar,1,,378136,,5,2010-04-27,
378,Capitalstar,1,,378137,,5,2010-04-27,
378,Capitalstar,1,,378138,,5,2010-04-27,
378,Capitalstar,1,,378139,,5,2010-04-27,
378,Capitalstar,1,,378140,,5,2010-04-27,
378,Capitalstar,1,,378141,,5,2010-04-27,
378,Capitalstar,1,,378142,,5,2010-04-27,
378,Capitalstar,1,,378143,,5,2010-04-27,
378,Capitalstar,1,,378144,,5,2010-04-27,
378,Capitalstar,1,,378145,,5,2010-04-27,
378,Capitalstar,1,,378146,,5,2010-04-27,
378,Capitalstar,1,,378147,,5,2010-04-27,
378,Capitalstar,1,,378148,,5,2010-04-27,
378,Capitalstar,1,,378149,,5,2010-04-27,
378,Capitalstar,1,,378150,,5,2010-04-27,
378,Capitalstar,1,,378151,,5,2010-04-27,
378,Capitalstar,1,,378152,,5,2010-04-27,
378,Capitalstar,1,,378153,,5,2010-04-27,
378,Capitalstar,1,,378154,,5,2010-04-27,
378,Capitalstar,2,,378201,,5,2009-07-13,
378,Capitalstar,2,,378202,,5,2009-07-13,
378,Capitalstar,2,,378203,,5,2009-07-13,
378,Capitalstar,2,,378204,,5,2009-07-13,
378,Capitalstar,2,,378205,,5,2009-07-13,
378,Capitalstar,2,,378206,,5,2009-07-13,
378,Capitalstar,2,,378207,,5,2009-07-13,
378,Capitalstar,2,,378208,,5,2009-07-13,
378,Capitalstar,2,,378209,,5,2009-07-13,
378,Capitalstar,2,,378210,,5,2009-07-13,
378,Capitalstar,2,,378211,,5,2009-07-13,
378,Capitalstar,2,,378212,,5,2009-07-13,
378,Capitalstar,2,,378213,,5,2009-07-13,
378,Capitalstar,2,,378214,,5,2009-07-13,
378,Capitalstar,2,,378215,,5,2009-07-13,
378,Capitalstar,2,,378216,,5,2009-07-13,
378,Capitalstar,2,,378217,,5,2009-07-13,
378,Capitalstar,2,,378218,,5,2009-07-13,
378,Capitalstar,2,,378219,,5,2009-07-13,
378,Capitalstar,2,,378220,,5,2009-07-13,
378,Capitalstar,2,,378221,,5,2009-07-13,
378,Capitalstar,2,,378222,,5,2009-07-13,
378,Capitalstar,2,,378223,,5,2009-07-13,
378,Capitalstar,2,,378224,,5,2009-07-13,
378,Capitalstar,2,,378225,,5,2009-07-13,
378,Capitalstar,2,,378226,,5,2009-07-13,
378,Capitalstar,2,,378227,,5,2009-07-13,
378,Capitalstar,2,,378228,,5,2009-07-13,
378,Capitalstar,2,,378229,,5,2009-07-13,
378,Capitalstar,2,,378230,,5,2009-07-13,
378,Capitalstar,2,,378231,,5,2009-07-13,
378,Capitalstar,2,,378232,,5,2009-07-13,
378,Capitalstar,2,,378233,,5,2009-07-13,
378,Capitalstar,2,,378234,,5,2009-07-13,
378,Capitalstar,2,,378255,,5,2009-07-13,
378,Capitalstar,2,,378256,,5,2009-07-13,
378,Capitalstar,2,,378257,,5,2009-07-13,
508,,3,,508301,,3,2007-11-11,2010-05-21
508,,3,,508302,,3,2007-11-11,2010-05-21
508,,3,,508303,,3,2007-11-11,2010-05-21
710,Aventra,1,,710101,,4,2020-03-03,
710,Aventra,1,,710102,,4,2020-03-03,
710,Aventra,1,,710103,,4,2020-03-03,
710,Aventra,1,,710104,,4,2020-03-03,
710,Aventra,1,,710105,,4,2020-03-03,
710,Aventra,1,,710106,,4,2020-03-03,
710,Aventra,1,,710107,,4,2020-03-03,
710,Aventra,1,,710108,,4,2020-03-03,
710,Aventra,1,,710109,,4,2020-03-03,
710,Aventra,1,,710110,,4,2020-03-03,
710,Aventra,1,,710111,,4,2020-03-03,
710,Aventra,1,,710112,,4,2020-03-03,
710,Aventra,1,,710113,,4,2020-03-03,
710,Aventra,1,,710114,,4,2020-03-03,
710,Aventra,1,,710115,,4,2020-03-03,
710,Aventra,1,,710116,,4,2020-03-03,
710,Aventra,1,,710117,,4,2020-03-03,
710,Aventra,1,,710118,,4,2020-03-03,
710,Aventra,1,,710119,,4,2020-03-03,
710,Aventra,1,,710120,,4,2020-03-03,
710,Aventra,1,,710121,,4,2020-03-03,
710,Aventra,1,,710122,,4,2020-03-03,
710,Aventra,1,,710123,,4,2020-03-03,
710,Aventra,1,,710124,,4,2020-03-03,
710,Aventra,1,,710125,,4,2020-03-03,
710,Aventra,1,,710126,,4,2020-03-03,
710,Aventra,1,,710127,,4,2020-03-03,
710,Aventra,1,,710128,,4,2020-03-03,
710,Aventra,1,,710129,,4,2020-03-03,
710,Aventra,1,,710130,,4,2020-03-03,
710,Aventra,1,,710131,,4,2020-03-03,
710,Aventra,2,,710256,,4,2019-05-23,
710,Aventra,2,,710257,,4,2019-05-23,
710,Aventra,2,,710258,,4,2019-05-23,
710,Aventra,2,,710259,,4,2019-05-23,
710,Aventra,2,,710260,,4,2019-05-23,
710,Aventra,2,,710261,,4,2019-05-23,
710,Aventra,2,,710262,,4,2019-05-23,
710,Aventra,2,,710263,,4,2019-05-23,
710,Aventra,2,,710264,,4,2019-05-23,
710,Aventra,2,,710265,,4,2019-05-23,
710,Aventra,2,,710266,,4,2019-05-23,
710,Aventra,2,,710267,,4,2019-05-23,
710,Aventra,2,,710268,,4,2019-05-23,
710,Aventra,2,,710269,,4,2019-05-23,
710,Aventra,2,,710270,,4,2019-05-23,
710,Aventra,2,,710271,,4,2019-05-23,
710,Aventra,2,,710272,,4,2019-05-23,
710,Aventra,3,,710373,,5,2020-08-01,
710,Aventra,3,,710374,,5,2020-08-01,
710,Aventra,3,,710375,,5,2020-08-01,
710,Aventra,3,,710376,,5,2020-08-01,
710,Aventra,3,,710377,,5,2020-08-01,
710,Aventra,3,,710378,,5,2020-08-01,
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
WHERE train_operator_id = 21
  AND train_brand_id IS NOT DISTINCT FROM NULL;

INSERT INTO public.train_vehicle_operator (
    train_vehicle_id,
    train_operator_id,
    train_brand_id,
    dates)
SELECT
    train_vehicle.train_vehicle_id,
    21,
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
