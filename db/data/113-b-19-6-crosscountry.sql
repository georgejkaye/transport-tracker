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
43,HST,0,,43207,,1,2008-05-01,2023-09-18
43,HST,0,,43208,,1,2008-05-01,2023-09-18
43,HST,0,,43239,,1,2008-05-01,2023-09-18
43,HST,0,,43285,,1,2008-05-01,2023-09-18
43,HST,0,,43301,,1,2008-05-01,2023-09-18
43,HST,0,,43303,,1,2008-05-01,2023-09-18
43,HST,0,,43304,,1,2008-05-01,2023-09-18
43,HST,0,,43321,,1,2008-05-01,2023-09-18
43,HST,0,,43357,,1,2008-05-01,2023-09-18
43,HST,0,,43366,,1,2008-05-01,2023-09-18
43,HST,0,,43378,,1,2008-05-01,2023-09-18
43,HST,0,,43384,,1,2008-05-01,2023-09-18
170,Turbostar,1,,170101,,2,2007-11-11,2027-10-16
170,Turbostar,1,,170102,,2,2007-11-11,2027-10-16
170,Turbostar,1,,170103,,2,2007-11-11,2027-10-16
170,Turbostar,1,,170104,,2,2007-11-11,2027-10-16
170,Turbostar,1,,170105,,2,2007-11-11,2027-10-16
170,Turbostar,1,,170106,,2,2007-11-11,2027-10-16
170,Turbostar,1,,170107,,2,2007-11-11,2027-10-16
170,Turbostar,1,,170108,,2,2007-11-11,2027-10-16
170,Turbostar,1,,170109,,2,2007-11-11,2027-10-16
170,Turbostar,1,,170110,,2,2007-11-11,2027-10-16
170,Turbostar,1,,170111,,3,2007-11-11,2027-10-16
170,Turbostar,1,,170112,,3,2007-11-11,2027-10-16
170,Turbostar,1,,170113,,3,2007-11-11,2027-10-16
170,Turbostar,1,,170114,,3,2007-11-11,2027-10-16
170,Turbostar,1,,170115,,3,2007-11-11,2027-10-16
170,Turbostar,1,,170116,,3,2007-11-11,2027-10-16
170,Turbostar,1,,170117,,3,2007-11-11,2027-10-16
170,Turbostar,3,,170397,,2,2007-11-11,2027-10-16
170,Turbostar,3,,170398,,2,2007-11-11,2027-10-16
170,Turbostar,5,,170518,,2,2021-05-01,2027-10-16
170,Turbostar,5,,170519,,2,2021-05-01,2027-10-16
170,Turbostar,5,,170520,,2,2021-05-01,2027-10-16
170,Turbostar,5,,170521,,2,2021-05-01,2027-10-16
170,Turbostar,6,,170618,,3,2021-05-01,2027-10-16
170,Turbostar,6,,170619,,3,2021-05-01,2027-10-16
170,Turbostar,6,,170620,,3,2021-05-01,2027-10-16
170,Turbostar,6,,170621,,3,2021-05-01,2027-10-16
170,Turbostar,6,,170622,,3,2021-05-01,2027-10-16
170,Turbostar,6,,170623,,3,2021-05-01,2027-10-16
220,Voyager,0,,220001,,4,2007-11-11,2027-10-16
220,Voyager,0,,220002,,4,2007-11-11,2027-10-16
220,Voyager,0,,220003,,4,2007-11-11,2027-10-16
220,Voyager,0,,220004,,4,2007-11-11,2027-10-16
220,Voyager,0,,220005,,4,2007-11-11,2027-10-16
220,Voyager,0,,220006,,4,2007-11-11,2027-10-16
220,Voyager,0,,220007,,4,2007-11-11,2027-10-16
220,Voyager,0,,220008,,4,2007-11-11,2027-10-16
220,Voyager,0,,220009,,4,2007-11-11,2027-10-16
220,Voyager,0,,220010,,4,2007-11-11,2027-10-16
220,Voyager,0,,220011,,4,2007-11-11,2027-10-16
220,Voyager,0,,220012,,4,2007-11-11,2027-10-16
220,Voyager,0,,220013,,4,2007-11-11,2027-10-16
220,Voyager,0,,220014,,4,2007-11-11,2027-10-16
220,Voyager,0,,220015,,4,2007-11-11,2027-10-16
220,Voyager,0,,220016,,4,2007-11-11,2027-10-16
220,Voyager,0,,220017,,4,2007-11-11,2027-10-16
220,Voyager,0,,220018,,4,2007-11-11,2027-10-16
220,Voyager,0,,220019,,4,2007-11-11,2027-10-16
220,Voyager,0,,220020,,4,2007-11-11,2027-10-16
220,Voyager,0,,220021,,4,2007-11-11,2027-10-16
220,Voyager,0,,220022,,4,2007-11-11,2027-10-16
220,Voyager,0,,220023,,4,2007-11-11,2027-10-16
220,Voyager,0,,220024,,4,2007-11-11,2027-10-16
220,Voyager,0,,220025,,4,2007-11-11,2027-10-16
220,Voyager,0,,220026,,4,2007-11-11,2027-10-16
220,Voyager,0,,220027,,4,2007-11-11,2027-10-16
220,Voyager,0,,220028,,4,2007-11-11,2027-10-16
220,Voyager,0,,220029,,4,2007-11-11,2027-10-16
220,Voyager,0,,220030,,4,2007-11-11,2027-10-16
220,Voyager,0,,220031,,4,2007-11-11,2027-10-16
220,Voyager,0,,220032,,4,2007-11-11,2027-10-16
220,Voyager,0,,220033,,4,2007-11-11,2027-10-16
220,Voyager,0,,220034,,4,2007-11-11,2027-10-16
221,Super Voyager,1,,221101,,5,2024-06-01,2027-10-16
221,Super Voyager,1,,221102,,5,2024-06-01,2027-10-16
221,Super Voyager,1,,221103,,5,2024-06-01,2027-10-16
221,Super Voyager,1,,221104,,5,2024-06-01,2027-10-16
221,Super Voyager,1,,221105,,5,2024-06-01,2027-10-16
221,Super Voyager,1,,221106,,5,2024-06-01,2027-10-16
221,Super Voyager,1,,221107,,5,2024-06-01,2027-10-16
221,Super Voyager,1,,221108,,5,2024-06-01,2027-10-16
221,Super Voyager,1,,221109,,5,2024-06-01,2027-10-16
221,Super Voyager,1,,221110,,5,2024-06-01,2027-10-16
221,Super Voyager,1,,221111,,5,2024-06-01,2027-10-16
221,Super Voyager,1,,221112,,5,2024-06-01,2027-10-16
221,Super Voyager,1,,221113,,5,2024-06-01,2027-10-16
221,Super Voyager,1,,221114,,5,2024-06-01,2027-10-16
221,Super Voyager,1,,221115,,5,2024-06-01,2027-10-16
221,Super Voyager,1,,221116,,5,2024-06-01,2027-10-16
221,Super Voyager,1,,221117,,5,2024-06-01,2027-10-16
221,Super Voyager,1,,221118,,5,2024-06-01,2027-10-16
221,Super Voyager,1,,221119,,5,2007-11-11,2027-10-16
221,Super Voyager,1,,221120,,5,2007-11-11,2027-10-16
221,Super Voyager,1,,221121,,5,2007-11-11,2027-10-16
221,Super Voyager,1,,221122,,5,2007-11-11,2027-10-16
221,Super Voyager,1,,221123,,5,2007-11-11,2027-10-16
221,Super Voyager,1,,221124,,5,2007-11-11,2027-10-16
221,Super Voyager,1,,221125,,5,2007-11-11,2027-10-16
221,Super Voyager,1,,221126,,5,2007-11-11,2027-10-16
221,Super Voyager,1,,221127,,5,2007-11-11,2027-10-16
221,Super Voyager,1,,221128,,5,2007-11-11,2027-10-16
221,Super Voyager,1,,221129,,5,2007-11-11,2027-10-16
221,Super Voyager,1,,221130,,5,2007-11-11,2027-10-16
221,Super Voyager,1,,221131,,5,2007-11-11,2027-10-16
221,Super Voyager,1,,221132,,5,2007-11-11,2027-10-16
221,Super Voyager,1,,221133,,5,2007-11-11,2027-10-16
221,Super Voyager,1,,221134,,5,2007-11-11,2027-10-16
221,Super Voyager,1,,221135,,5,2007-11-11,2027-10-16
221,Super Voyager,1,,221136,,5,2007-11-11,2027-10-16
221,Super Voyager,1,,221137,,5,2007-11-11,2027-10-16
221,Super Voyager,1,,221138,,5,2007-11-11,2027-10-16
221,Super Voyager,1,,221139,,5,2007-11-11,2027-10-16
221,Super Voyager,1,,221140,,5,2007-11-11,2027-10-16
221,Super Voyager,1,,221141,,4,2007-11-11,2027-10-16
221,Super Voyager,1,,221142,,5,2024-06-01,2027-10-16
221,Super Voyager,1,,221143,,5,2024-06-01,2027-10-16
221,Super Voyager,1,,221144,,4,2007-11-11,2027-10-16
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
WHERE train_operator_id = 6
  AND train_brand_id IS NOT DISTINCT FROM NULL;

INSERT INTO public.train_vehicle_operator (
    train_vehicle_id,
    train_operator_id,
    train_brand_id,
    dates)
SELECT
    train_vehicle.train_vehicle_id,
    6,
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
