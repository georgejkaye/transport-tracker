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
43,HST,0,,43006,,1,2008-05-01,2019-08-18
43,HST,0,,43007,,1,2008-05-01,2019-08-18
43,HST,0,,43008,,1,2008-05-01,2019-08-18
43,HST,0,,43030,,1,2008-05-01,2019-08-18
43,HST,0,,43043,,1,2007-11-11,2019-08-18
43,HST,0,,43044,,1,2007-11-11,2019-08-18
43,HST,0,,43045,,1,2007-11-11,2019-08-18
43,HST,0,,43046,,1,2007-11-11,2019-08-18
43,HST,0,,43047,,1,2007-11-11,2019-08-18
43,HST,0,,43048,,1,2007-11-11,2019-08-18
43,HST,0,,43049,,1,2007-11-11,2019-08-18
43,HST,0,,43050,,1,2007-11-11,2019-08-18
43,HST,0,,43051,,1,2007-11-11,2019-08-18
43,HST,0,,43052,,1,2007-11-11,2019-08-18
43,HST,0,,43054,,1,2007-11-11,2019-08-18
43,HST,0,,43055,,1,2007-11-11,2019-08-18
43,HST,0,,43058,,1,2007-11-11,2019-08-18
43,HST,0,,43059,,1,2007-11-11,2019-08-18
43,HST,0,,43060,,1,2007-11-11,2019-08-18
43,HST,0,,43061,,1,2007-11-11,2019-08-18
43,HST,0,,43062,,1,2007-11-11,2019-08-18
43,HST,0,,43064,,1,2007-11-11,2019-08-18
43,HST,0,,43066,,1,2007-11-11,2019-08-18
43,HST,0,,43072,,1,2007-11-11,2019-08-18
43,HST,0,,43073,,1,2007-11-11,2019-08-18
43,HST,0,,43074,,1,2007-11-11,2019-08-18
43,HST,0,,43075,,1,2007-11-11,2019-08-18
43,HST,0,,43076,,1,2007-11-11,2019-08-18
43,HST,0,,43081,,1,2007-11-11,2019-08-18
43,HST,0,,43082,,1,2007-11-11,2019-08-18
43,HST,0,,43083,,1,2007-11-11,2019-08-18
43,HST,0,,43085,,1,2008-05-01,2019-08-18
43,HST,0,,43089,,1,2007-11-11,2019-08-18
43,HST,0,,43090,,1,2008-05-01,2019-08-18
43,HST,0,,43104,,1,2008-05-01,2019-08-18
153,Super Sprinter,0,,153302,,1,2007-11-11,2019-08-18
153,Super Sprinter,0,,153308,,1,2007-11-11,2019-08-18
153,Super Sprinter,0,,153310,,1,2007-11-11,2019-08-18
153,Super Sprinter,0,,153311,,1,2007-11-11,2019-08-18
153,Super Sprinter,0,,153313,,1,2007-11-11,2019-08-18
153,Super Sprinter,0,,153321,,1,2007-11-11,2019-08-18
153,Super Sprinter,0,,153355,,1,2007-11-11,2019-08-18
153,Super Sprinter,0,,153357,,1,2007-11-11,2019-08-18
153,Super Sprinter,0,,153376,,1,2007-11-11,2019-08-18
153,Super Sprinter,0,,153379,,1,2007-11-11,2019-08-18
153,Super Sprinter,0,,153381,,1,2007-11-11,2019-08-18
153,Super Sprinter,0,,153383,,1,2007-11-11,2019-08-18
153,Super Sprinter,0,,153384,,1,2007-11-11,2019-08-18
153,Super Sprinter,0,,153385,,1,2007-11-11,2019-08-18
156,Super Sprinter,0,,156401,,2,2007-11-11,2019-08-18
156,Super Sprinter,0,,156403,,2,2007-11-11,2019-08-18
156,Super Sprinter,0,,156404,,2,2007-11-11,2019-08-18
156,Super Sprinter,0,,156405,,2,2007-11-11,2019-08-18
156,Super Sprinter,0,,156406,,2,2007-11-11,2019-08-18
156,Super Sprinter,0,,156408,,2,2007-11-11,2019-08-18
156,Super Sprinter,0,,156410,,2,2007-11-11,2019-08-18
156,Super Sprinter,0,,156411,,2,2007-11-11,2019-08-18
156,Super Sprinter,0,,156413,,2,2007-11-11,2019-08-18
156,Super Sprinter,0,,156414,,2,2007-11-11,2019-08-18
156,Super Sprinter,0,,156470,,2,2007-11-11,2019-08-18
156,Super Sprinter,0,,156473,,2,2007-11-11,2019-08-18
156,Super Sprinter,0,,156497,,2,2007-11-11,2019-08-18
156,Super Sprinter,0,,156498,,2,2007-11-11,2019-08-18
158,Express Sprinter,0,,158770,,2,2007-11-11,2019-08-18
158,Express Sprinter,0,,158773,,2,2007-11-11,2019-08-18
158,Express Sprinter,0,,158774,,2,2007-11-11,2019-08-18
158,Express Sprinter,0,,158777,,2,2007-11-11,2019-08-18
158,Express Sprinter,0,,158780,,2,2007-11-11,2019-08-18
158,Express Sprinter,0,,158783,,2,2007-11-11,2019-08-18
158,Express Sprinter,0,,158785,,2,2007-11-11,2019-08-18
158,Express Sprinter,0,,158788,,2,2007-11-11,2019-08-18
158,Express Sprinter,0,,158799,,2,2007-11-11,2019-08-18
158,Express Sprinter,0,,158806,,2,2007-11-11,2019-08-18
158,Express Sprinter,0,,158810,,2,2007-11-11,2019-08-18
158,Express Sprinter,0,,158812,,2,2007-11-11,2019-08-18
158,Express Sprinter,0,,158813,,2,2007-11-11,2019-08-18
158,Express Sprinter,0,,158852,,2,2007-11-11,2019-08-18
158,Express Sprinter,0,,158854,,2,2007-11-11,2019-08-18
158,Express Sprinter,0,,158856,,2,2007-11-11,2019-08-18
158,Express Sprinter,0,,158857,,2,2007-11-11,2019-08-18
158,Express Sprinter,0,,158858,,2,2007-11-11,2019-08-18
158,Express Sprinter,0,,158862,,2,2007-11-11,2019-08-18
158,Express Sprinter,0,,158863,,2,2007-11-11,2019-08-18
158,Express Sprinter,0,,158864,,2,2007-11-11,2019-08-18
158,Express Sprinter,0,,158865,,2,2007-11-11,2019-08-18
158,Express Sprinter,0,,158866,,2,2007-11-11,2019-08-18
222,Meridian,0,,222001,,7,2007-11-11,2019-08-18
222,Meridian,0,,222002,,7,2007-11-11,2019-08-18
222,Meridian,0,,222003,,7,2007-11-11,2019-08-18
222,Meridian,0,,222004,,7,2007-11-11,2019-08-18
222,Meridian,0,,222005,,7,2007-11-11,2019-08-18
222,Meridian,0,,222006,,7,2007-11-11,2019-08-18
222,Meridian,0,,222007,,5,2007-11-11,2019-08-18
222,Meridian,0,,222008,,5,2007-11-11,2019-08-18
222,Meridian,0,,222009,,5,2007-11-11,2019-08-18
222,Meridian,0,,222010,,5,2007-11-11,2019-08-18
222,Meridian,0,,222011,,5,2007-11-11,2019-08-18
222,Meridian,0,,222012,,5,2007-11-11,2019-08-18
222,Meridian,0,,222013,,5,2007-11-11,2019-08-18
222,Meridian,0,,222014,,5,2007-11-11,2019-08-18
222,Meridian,0,,222015,,5,2007-11-11,2019-08-18
222,Meridian,0,,222016,,5,2007-11-11,2019-08-18
222,Meridian,0,,222017,,5,2007-11-11,2019-08-18
222,Meridian,0,,222018,,5,2007-11-11,2019-08-18
222,Meridian,0,,222019,,5,2007-11-11,2019-08-18
222,Meridian,0,,222020,,5,2007-11-11,2019-08-18
222,Meridian,0,,222021,,5,2007-11-11,2019-08-18
222,Meridian,0,,222022,,5,2007-11-11,2019-08-18
222,Meridian,0,,222023,,5,2007-11-11,2019-08-18
222,Meridian,1,,222101,,5,2009-01-01,2019-08-18
222,Meridian,1,,222102,,5,2009-01-01,2019-08-18
222,Meridian,1,,222103,,5,2009-01-01,2019-08-18
222,Meridian,1,,222104,,5,2009-01-01,2019-08-18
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
WHERE train_operator_id = 8
  AND train_brand_id IS NOT DISTINCT FROM NULL;

INSERT INTO public.train_vehicle_operator (
    train_vehicle_id,
    train_operator_id,
    train_brand_id,
    dates)
SELECT
    train_vehicle.train_vehicle_id,
    8,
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
