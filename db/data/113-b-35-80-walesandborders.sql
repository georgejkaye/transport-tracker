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
37,,4,,37407,,1,2001-10-14,2003-12-07
37,,4,,37408,,1,2001-10-14,2003-12-07
37,,4,,37411,,1,2001-10-14,2003-12-07
37,,4,,37419,,1,2001-10-14,2003-12-07
121,Bubble Car,0,,121032,,1,2002-06-01,2003-12-07
142,Pacer,0,,142002,,2,2001-10-14,2003-12-07
142,Pacer,0,,142006,,2,2001-10-14,2003-12-07
142,Pacer,0,,142008,,2,2001-10-14,2003-12-07
142,Pacer,0,,142010,,2,2001-10-14,2003-12-07
142,Pacer,0,,142069,,2,2001-10-14,2003-12-07
142,Pacer,0,,142072,,2,2001-10-14,2003-12-07
142,Pacer,0,,142073,,2,2001-10-14,2003-12-07
142,Pacer,0,,142075,,2,2001-10-14,2003-12-07
142,Pacer,0,,142077,,2,2001-10-14,2003-12-07
142,Pacer,0,,142080,,2,2001-10-14,2003-12-07
143,Pacer,0,,143601,,2,2001-10-14,2003-12-07
143,Pacer,0,,143602,,2,2001-10-14,2003-12-07
143,Pacer,0,,143603,,2,2001-10-14,2003-12-07
143,Pacer,0,,143604,,2,2001-10-14,2003-12-07
143,Pacer,0,,143605,,2,2001-10-14,2003-12-07
143,Pacer,0,,143606,,2,2001-10-14,2003-12-07
143,Pacer,0,,143607,,2,2001-10-14,2003-12-07
143,Pacer,0,,143608,,2,2001-10-14,2003-12-07
143,Pacer,0,,143609,,2,2001-10-14,2003-12-07
143,Pacer,0,,143610,,2,2001-10-14,2003-12-07
143,Pacer,0,,143614,,2,2001-10-14,2003-12-07
150,Sprinter,2,,150208,,2,2001-10-14,2003-12-07
150,Sprinter,2,,150212,,2,2001-10-14,2003-12-07
150,Sprinter,2,,150213,,2,2001-10-14,2003-12-07
150,Sprinter,2,,150217,,2,2001-10-14,2003-12-07
150,Sprinter,2,,150227,,2,2001-10-14,2003-12-07
150,Sprinter,2,,150230,,2,2001-10-14,2003-12-07
150,Sprinter,2,,150236,,2,2001-10-14,2003-12-07
150,Sprinter,2,,150250,,2,2001-10-14,2003-12-07
150,Sprinter,2,,150251,,2,2001-10-14,2003-12-07
150,Sprinter,2,,150252,,2,2001-10-14,2003-12-07
150,Sprinter,2,,150253,,2,2001-10-14,2003-12-07
150,Sprinter,2,,150254,,2,2001-10-14,2003-12-07
150,Sprinter,2,,150256,,2,2001-10-14,2003-12-07
150,Sprinter,2,,150258,,2,2001-10-14,2003-12-07
150,Sprinter,2,,150259,,2,2001-10-14,2003-12-07
150,Sprinter,2,,150260,,2,2001-10-14,2003-12-07
150,Sprinter,2,,150262,,2,2001-10-14,2003-12-07
150,Sprinter,2,,150264,,2,2001-10-14,2003-12-07
153,Super Sprinter,0,,153303,,1,2001-10-14,2003-12-07
153,Super Sprinter,0,,153312,,1,2001-10-14,2003-12-07
153,Super Sprinter,0,,153320,,1,2001-10-14,2003-12-07
153,Super Sprinter,0,,153323,,1,2001-10-14,2003-12-07
153,Super Sprinter,0,,153327,,1,2001-10-14,2003-12-07
153,Super Sprinter,0,,153353,,1,2001-10-14,2003-12-07
153,Super Sprinter,0,,153362,,1,2001-10-14,2003-12-07
153,Super Sprinter,0,,153367,,1,2001-10-14,2003-12-07
158,Express Sprinter,0,,158815,,2,2001-10-14,2003-12-07
158,Express Sprinter,0,,158816,,2,2001-10-14,2003-12-07
158,Express Sprinter,0,,158817,,2,2001-10-14,2003-12-07
158,Express Sprinter,0,,158821,,2,2001-10-14,2003-12-07
158,Express Sprinter,0,,158822,,2,2001-10-14,2003-12-07
158,Express Sprinter,0,,158823,,2,2001-10-14,2003-12-07
158,Express Sprinter,0,,158824,,2,2001-10-14,2003-12-07
158,Express Sprinter,0,,158826,,2,2001-10-14,2003-12-07
158,Express Sprinter,0,,158829,,2,2001-10-14,2003-12-07
158,Express Sprinter,0,,158831,,2,2001-10-14,2003-12-07
158,Express Sprinter,0,,158833,,2,2001-10-14,2003-12-07
158,Express Sprinter,0,,158834,,2,2001-10-14,2003-12-07
158,Express Sprinter,0,,158835,,2,2001-10-14,2003-12-07
158,Express Sprinter,0,,158838,,2,2001-10-14,2003-12-07
158,Express Sprinter,0,,158839,,2,2001-10-14,2003-12-07
158,Express Sprinter,0,,158840,,2,2001-10-14,2003-12-07
158,Express Sprinter,0,,158841,,2,2001-10-14,2003-12-07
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
WHERE train_operator_id = 80
  AND train_brand_id IS NOT DISTINCT FROM NULL;

INSERT INTO public.train_vehicle_operator (
    train_vehicle_id,
    train_operator_id,
    train_brand_id,
    dates)
SELECT
    train_vehicle.train_vehicle_id,
    80,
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
