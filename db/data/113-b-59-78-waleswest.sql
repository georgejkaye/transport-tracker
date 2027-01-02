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
37,,4,,37405,,1,1996-10-13,2000-09-23
37,,4,,37407,,1,1996-10-13,2000-09-23
37,,4,,37408,,1,1996-10-13,2000-09-23
37,,4,,37411,,1,1996-10-13,2000-09-23
37,,4,,37412,,1,1996-10-13,2000-09-23
37,,4,,37415,,1,1996-10-13,2000-09-23
37,,4,,37419,,1,1996-10-13,2000-09-23
37,,4,,37425,,1,1996-10-13,2000-09-23
37,,4,,37429,,1,1996-10-13,2000-09-23
101,,0,,101662,,2,1996-10-13,1998-05-01
101,,0,,101664,,2,1996-10-13,1998-05-01
101,,0,,101666,,2,1996-10-13,1998-05-01
101,,0,,101681,,2,1996-10-13,1998-05-01
101,,0,,101687,,2,1996-10-13,1998-05-01
101,,0,,101690,,2,1996-10-13,1998-05-01
117,,0,,117303,,3,1996-10-13,2000-05-01
117,,0,,117305,,3,1996-10-13,2000-05-01
117,,0,,117307,,3,1996-10-13,2000-05-01
117,,0,,117308,,3,1996-10-13,2000-05-01
117,,0,,117310,,3,1996-10-13,2000-05-01
117,,0,,117311,,3,1996-10-13,2000-05-01
121,Bubble Car,0,,121023,,1,1996-10-13,2000-05-01
121,Bubble Car,0,,121026,,1,1996-10-13,2000-05-01
121,Bubble Car,0,,121027,,1,1996-10-13,2000-05-01
121,Bubble Car,0,,121029,,1,1996-10-13,2000-05-01
143,Pacer,0,,143601,,2,1996-10-13,2001-10-14
143,Pacer,0,,143602,,2,1996-10-13,2001-10-14
143,Pacer,0,,143603,,2,1996-10-13,2001-10-14
143,Pacer,0,,143604,,2,1996-10-13,2001-10-14
143,Pacer,0,,143605,,2,1996-10-13,2001-10-14
143,Pacer,0,,143606,,2,1996-10-13,2001-10-14
143,Pacer,0,,143607,,2,1996-10-13,2001-10-14
143,Pacer,0,,143608,,2,1996-10-13,2001-10-14
143,Pacer,0,,143609,,2,1996-10-13,2001-10-14
143,Pacer,0,,143610,,2,1996-10-13,2001-10-14
143,Pacer,0,,143611,,2,1996-10-13,2001-10-14
143,Pacer,0,,143612,,2,1996-10-13,2001-10-14
143,Pacer,0,,143613,,2,1996-10-13,2001-10-14
143,Pacer,0,,143614,,2,1996-10-13,2001-10-14
143,Pacer,0,,143615,,2,1996-10-13,2001-10-14
143,Pacer,0,,143616,,2,1996-10-13,2001-10-14
143,Pacer,0,,143617,,2,1996-10-13,2001-10-14
143,Pacer,0,,143618,,2,1996-10-13,2001-10-14
143,Pacer,0,,143619,,2,1996-10-13,2001-10-14
143,Pacer,0,,143620,,2,1996-10-13,2001-10-14
143,Pacer,0,,143621,,2,1996-10-13,2001-10-14
143,Pacer,0,,143622,,2,1996-10-13,2001-10-14
143,Pacer,0,,143623,,2,1996-10-13,2001-10-14
143,Pacer,0,,143624,,2,1996-10-13,2001-10-14
143,Pacer,0,,143625,,2,1996-10-13,2001-10-14
150,Sprinter,2,,150202,,2,1996-10-13,2001-10-14
150,Sprinter,2,,150204,,2,1996-10-13,2001-10-14
150,Sprinter,2,,150207,,2,1996-10-13,2001-10-14
150,Sprinter,2,,150208,,2,1996-10-13,2001-10-14
150,Sprinter,2,,150212,,2,1996-10-13,2001-10-14
150,Sprinter,2,,150213,,2,1996-10-13,2001-10-14
150,Sprinter,2,,150216,,2,1996-10-13,2001-10-14
150,Sprinter,2,,150217,,2,1996-10-13,2001-10-14
150,Sprinter,2,,150219,,2,1996-10-13,2001-10-14
150,Sprinter,2,,150221,,2,1996-10-13,2001-10-14
150,Sprinter,2,,150227,,2,1996-10-13,2001-10-14
150,Sprinter,2,,150230,,2,1996-10-13,2001-10-14
150,Sprinter,2,,150232,,2,1996-10-13,2001-10-14
150,Sprinter,2,,150233,,2,1996-10-13,2001-10-14
150,Sprinter,2,,150234,,2,1996-10-13,2001-10-14
150,Sprinter,2,,150236,,2,1996-10-13,2001-10-14
150,Sprinter,2,,150238,,2,1996-10-13,2001-10-14
150,Sprinter,2,,150239,,2,1996-10-13,2001-10-14
150,Sprinter,2,,150240,,2,1996-10-13,2001-10-14
150,Sprinter,2,,150241,,2,1996-10-13,2001-10-14
150,Sprinter,2,,150242,,2,1996-10-13,2001-10-14
150,Sprinter,2,,150243,,2,1996-10-13,2001-10-14
150,Sprinter,2,,150244,,2,1996-10-13,2001-10-14
150,Sprinter,2,,150246,,2,1996-10-13,2001-10-14
150,Sprinter,2,,150247,,2,1996-10-13,2001-10-14
150,Sprinter,2,,150248,,2,1996-10-13,2001-10-14
150,Sprinter,2,,150249,,2,1996-10-13,2001-10-14
150,Sprinter,2,,150256,,2,2001-05-01,2001-10-14
150,Sprinter,2,,150261,,2,2001-05-01,2001-10-14
150,Sprinter,2,,150263,,2,2001-05-01,2001-10-14
150,Sprinter,2,,150265,,2,2001-05-01,2001-10-14
153,Super Sprinter,0,,153303,,1,1996-10-13,2001-10-14
153,Super Sprinter,0,,153305,,1,1996-10-13,2001-10-14
153,Super Sprinter,0,,153312,,1,1996-10-13,2001-10-14
153,Super Sprinter,0,,153318,,1,1996-10-13,2001-10-14
153,Super Sprinter,0,,153320,,1,1996-10-13,2001-10-14
153,Super Sprinter,0,,153323,,1,1996-10-13,2001-10-14
153,Super Sprinter,0,,153325,,1,1996-10-13,2001-10-14
153,Super Sprinter,0,,153327,,1,1996-10-13,2001-10-14
153,Super Sprinter,0,,153329,,1,1996-10-13,2001-10-14
153,Super Sprinter,0,,153333,,1,1996-10-13,2001-10-14
153,Super Sprinter,0,,153353,,1,1996-10-13,2001-10-14
153,Super Sprinter,0,,153361,,1,1996-10-13,2001-10-14
153,Super Sprinter,0,,153362,,1,1996-10-13,2001-10-14
153,Super Sprinter,0,,153363,,1,1996-10-13,2001-10-14
153,Super Sprinter,0,,153367,,1,1996-10-13,2001-10-14
153,Super Sprinter,0,,153368,,1,1996-10-13,2001-10-14
153,Super Sprinter,0,,153369,,1,1996-10-13,2001-10-14
153,Super Sprinter,0,,153370,,1,1996-10-13,2001-10-14
153,Super Sprinter,0,,153372,,1,1996-10-13,2001-10-14
153,Super Sprinter,0,,153373,,1,1996-10-13,2001-10-14
153,Super Sprinter,0,,153374,,1,1996-10-13,2001-10-14
153,Super Sprinter,0,,153377,,1,1996-10-13,2001-10-14
153,Super Sprinter,0,,153380,,1,1996-10-13,2001-10-14
153,Super Sprinter,0,,153382,,1,1996-10-13,2001-10-14
158,Express Sprinter,0,,158745,,2,1996-10-13,2001-10-14
158,Express Sprinter,0,,158746,,2,1996-10-13,2001-10-14
158,Express Sprinter,0,,158747,,2,1996-10-13,2001-10-14
158,Express Sprinter,0,,158748,,2,1996-10-13,2001-10-14
158,Express Sprinter,0,,158749,,2,1996-10-13,2001-10-14
158,Express Sprinter,0,,158750,,2,1996-10-13,2001-10-14
158,Express Sprinter,0,,158751,,2,1996-10-13,2001-10-14
158,Express Sprinter,0,,158815,,2,1996-10-13,2001-10-14
158,Express Sprinter,0,,158816,,2,1996-10-13,2001-10-14
158,Express Sprinter,0,,158817,,2,1996-10-13,2001-10-14
158,Express Sprinter,0,,158821,,2,1996-10-13,2001-10-14
158,Express Sprinter,0,,158822,,2,1996-10-13,2001-10-14
158,Express Sprinter,0,,158823,,2,1996-10-13,2001-10-14
158,Express Sprinter,0,,158824,,2,1996-10-13,2001-10-14
158,Express Sprinter,0,,158826,,2,1996-10-13,2001-10-14
158,Express Sprinter,0,,158829,,2,1996-10-13,2001-10-14
158,Express Sprinter,0,,158831,,2,1996-10-13,2001-10-14
158,Express Sprinter,0,,158833,,2,1996-10-13,2001-10-14
158,Express Sprinter,0,,158834,,2,1996-10-13,2001-10-14
158,Express Sprinter,0,,158835,,2,1996-10-13,2001-10-14
158,Express Sprinter,0,,158838,,2,1996-10-13,2001-10-14
158,Express Sprinter,0,,158839,,2,1996-10-13,2001-10-14
158,Express Sprinter,0,,158840,,2,1996-10-13,2001-10-14
158,Express Sprinter,0,,158841,,2,1996-10-13,2001-10-14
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
WHERE train_operator_id = 78
  AND train_brand_id IS NOT DISTINCT FROM NULL;

INSERT INTO public.train_vehicle_operator (
    train_vehicle_id,
    train_operator_id,
    train_brand_id,
    dates)
SELECT
    train_vehicle.train_vehicle_id,
    78,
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
