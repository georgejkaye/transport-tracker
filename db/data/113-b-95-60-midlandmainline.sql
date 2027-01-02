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
43,HST,0,,43043,Lyonnesse,1,1996-04-28,2007-11-11
43,HST,0,,43044,,1,1996-04-28,2007-11-11
43,HST,0,,43045,The Grammar School Loughborough,1,1996-04-28,2007-11-11
43,HST,0,,43046,Etches Park,1,1996-04-28,2007-11-11
43,HST,0,,43047,,1,1996-04-28,2007-11-11
43,HST,0,,43048,T.C.B. Miller MBE,1,1996-04-28,2007-11-11
43,HST,0,,43049,Neville Hill,1,1996-04-28,2007-11-11
43,HST,0,,43050,,1,1996-04-28,2007-11-11
43,HST,0,,43051,,1,1996-04-28,2007-11-11
43,HST,0,,43052,,1,1996-04-28,2007-11-11
43,HST,0,,43054,,1,1996-04-28,2007-11-11
43,HST,0,,43055,,1,1996-04-28,2007-11-11
43,HST,0,,43056,The Royal British Legion,1,1996-04-28,2006-04-01
43,HST,0,,43057,,1,1996-04-28,2007-11-11
43,HST,0,,43058,,1,1996-04-28,2007-11-11
43,HST,0,,43059,,1,1996-04-28,2007-11-11
43,HST,0,,43060,,1,1996-04-28,2007-11-11
43,HST,0,,43061,,1,1996-04-28,2007-11-11
43,HST,0,,43062,John Armitt,1,1996-04-28,2007-11-11
43,HST,0,,43064,,1,1996-04-28,2007-11-11
43,HST,0,,43066,,1,1996-04-28,2007-11-11
43,HST,0,,43072,,1,1996-04-28,2007-11-11
43,HST,0,,43073,,1,1996-04-28,2007-11-11
43,HST,0,,43074,,1,1996-04-28,2007-11-11
43,HST,0,,43075,,1,1996-04-28,2007-11-11
43,HST,0,,43076,,1,1996-04-28,2007-11-11
43,HST,0,,43081,,1,1996-04-28,2007-11-11
43,HST,0,,43082,,1,1996-04-28,2007-11-11
43,HST,0,,43083,,1,1996-04-28,2007-11-11
43,HST,0,,43085,,1,1996-04-28,2007-11-11
43,HST,0,,43086,,1,1996-04-28,2006-04-01
43,HST,0,,43089,,1,1996-04-28,2007-11-11
43,HST,0,,43090,,1,1996-04-28,2007-11-11
43,HST,0,,43104,,1,1996-04-28,2007-11-11
43,HST,0,,43123,,1,1996-04-28,2007-11-11
43,HST,0,,43178,,1,1996-04-28,2007-11-11
170,Turbostar,1,,170101,,2,1999-04-01,2004-08-01
170,Turbostar,1,,170102,,2,1999-04-01,2004-08-01
170,Turbostar,1,,170103,,2,1999-04-01,2004-08-01
170,Turbostar,1,,170104,,2,1999-04-01,2004-08-01
170,Turbostar,1,,170105,,2,1999-04-01,2004-08-01
170,Turbostar,1,,170106,,2,1999-04-01,2004-08-01
170,Turbostar,1,,170107,,2,1999-04-01,2004-08-01
170,Turbostar,1,,170108,,2,1999-04-01,2004-08-01
170,Turbostar,1,,170109,,2,1999-04-01,2004-08-01
170,Turbostar,1,,170110,,2,1999-04-01,2004-08-01
170,Turbostar,1,,170111,,3,1999-06-01,2004-08-01
170,Turbostar,1,,170112,,3,1999-06-01,2004-08-01
170,Turbostar,1,,170113,,3,1999-06-01,2004-08-01
170,Turbostar,1,,170114,,3,1999-06-01,2004-08-01
170,Turbostar,1,,170115,,3,1999-06-01,2004-08-01
170,Turbostar,1,,170116,,3,1999-06-01,2004-08-01
170,Turbostar,1,,170117,,3,1999-06-01,2004-08-01
222,Meridian,0,,222001,,9,2004-05-31,2007-11-11
222,Meridian,0,,222002,,9,2004-05-31,2007-11-11
222,Meridian,0,,222003,,9,2004-05-31,2007-11-11
222,Meridian,0,,222004,,9,2004-05-31,2007-11-11
222,Meridian,0,,222005,,9,2004-05-31,2007-11-11
222,Meridian,0,,222006,,9,2004-05-31,2007-11-11
222,Meridian,0,,222007,,9,2004-05-31,2007-11-11
222,Meridian,0,,222008,,4,2004-05-31,2007-11-11
222,Meridian,0,,222009,,4,2004-05-31,2007-11-11
222,Meridian,0,,222010,,4,2004-05-31,2007-11-11
222,Meridian,0,,222011,,4,2004-05-31,2007-11-11
222,Meridian,0,,222012,,4,2004-05-31,2007-11-11
222,Meridian,0,,222013,,4,2004-05-31,2007-11-11
222,Meridian,0,,222014,,4,2004-05-31,2007-11-11
222,Meridian,0,,222015,,4,2004-05-31,2007-11-11
222,Meridian,0,,222016,,4,2004-05-31,2007-11-11
222,Meridian,0,,222017,,4,2004-05-31,2007-11-11
222,Meridian,0,,222018,,4,2004-05-31,2007-11-11
222,Meridian,0,,222019,,4,2004-05-31,2007-11-11
222,Meridian,0,,222020,,4,2004-05-31,2007-11-11
222,Meridian,0,,222021,,4,2004-05-31,2007-11-11
222,Meridian,0,,222022,,4,2004-05-31,2007-11-11
222,Meridian,0,,222023,,4,2004-05-31,2007-11-11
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
WHERE train_operator_id = 60
  AND train_brand_id IS NOT DISTINCT FROM NULL;

INSERT INTO public.train_vehicle_operator (
    train_vehicle_id,
    train_operator_id,
    train_brand_id,
    dates)
SELECT
    train_vehicle.train_vehicle_id,
    60,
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
