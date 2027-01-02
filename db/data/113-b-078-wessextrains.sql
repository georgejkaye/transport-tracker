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
31,,4,,31452,,1,2003-05-01,2005-09-24
31,,4,,31454,,1,2003-05-01,2005-09-24
31,,4,,31465,,1,2003-05-01,2005-09-24
31,,6,,31601,,1,2003-05-01,2005-09-24
37,,4,,37401,,1,2004-05-22,2006-04-01
37,,4,,37402,,1,2004-05-22,2006-04-01
37,,4,,37419,,1,2004-05-22,2006-04-01
37,,4,,37425,,1,2004-05-22,2006-04-01
143,Pacer,0,,143611,,2,2001-10-14,2006-04-01
143,Pacer,0,,143612,,2,2001-10-14,2006-04-01
143,Pacer,0,,143613,,2,2001-10-14,2006-04-01
143,Pacer,0,,143615,,2,2001-10-14,2006-04-01
143,Pacer,0,,143616,,2,2001-10-14,2006-04-01
143,Pacer,0,,143617,,2,2001-10-14,2006-04-01
143,Pacer,0,,143618,,2,2001-10-14,2006-04-01
143,Pacer,0,,143619,,2,2001-10-14,2006-04-01
143,Pacer,0,,143620,,2,2001-10-14,2006-04-01
143,Pacer,0,,143621,,2,2001-10-14,2006-04-01
143,Pacer,0,,143622,,2,2001-10-14,2006-04-01
143,Pacer,0,,143623,,2,2001-10-14,2006-04-01
143,Pacer,0,,143624,,2,2001-10-14,2006-04-01
143,Pacer,0,,143625,,2,2001-10-14,2006-04-01
150,Sprinter,2,,150202,,2,2001-10-14,2006-04-01
150,Sprinter,2,,150204,,2,2001-10-14,2006-04-01
150,Sprinter,2,,150207,,2,2001-10-14,2006-04-01
150,Sprinter,2,,150216,,2,2001-10-14,2006-04-01
150,Sprinter,2,,150219,,2,2001-10-14,2006-04-01
150,Sprinter,2,,150221,,2,2001-10-14,2006-04-01
150,Sprinter,2,,150232,,2,2001-10-14,2006-04-01
150,Sprinter,2,,150233,,2,2001-10-14,2006-04-01
150,Sprinter,2,,150234,,2,2001-10-14,2006-04-01
150,Sprinter,2,,150238,,2,2001-10-14,2006-04-01
150,Sprinter,2,,150239,,2,2001-10-14,2006-04-01
150,Sprinter,2,,150240,,2,2001-10-14,2006-04-01
150,Sprinter,2,,150241,,2,2001-10-14,2006-04-01
150,Sprinter,2,,150242,,2,2001-10-14,2006-04-01
150,Sprinter,2,,150243,,2,2001-10-14,2006-04-01
150,Sprinter,2,,150244,,2,2001-10-14,2006-04-01
150,Sprinter,2,,150246,,2,2001-10-14,2006-04-01
150,Sprinter,2,,150247,,2,2001-10-14,2006-04-01
150,Sprinter,2,,150248,,2,2001-10-14,2006-04-01
150,Sprinter,2,,150249,,2,2001-10-14,2006-04-01
150,Sprinter,2,,150261,,2,2001-10-14,2006-04-01
150,Sprinter,2,,150263,,2,2001-10-14,2006-04-01
150,Sprinter,2,,150265,,2,2001-10-14,2006-04-01
153,Super Sprinter,0,,153305,,1,2001-10-14,2006-04-01
153,Super Sprinter,0,,153318,,1,2001-10-14,2006-04-01
153,Super Sprinter,0,,153325,,1,2001-10-14,2006-04-01
153,Super Sprinter,0,,153329,,1,2001-10-14,2006-04-01
153,Super Sprinter,0,,153333,,1,2001-10-14,2006-04-01
153,Super Sprinter,0,,153361,,1,2001-10-14,2006-04-01
153,Super Sprinter,0,,153363,,1,2001-10-14,2006-04-01
153,Super Sprinter,0,,153368,,1,2001-10-14,2006-04-01
153,Super Sprinter,0,,153369,,1,2001-10-14,2006-04-01
153,Super Sprinter,0,,153370,,1,2001-10-14,2006-04-01
153,Super Sprinter,0,,153372,,1,2001-10-14,2006-04-01
153,Super Sprinter,0,,153373,,1,2001-10-14,2006-04-01
153,Super Sprinter,0,,153374,,1,2001-10-14,2006-04-01
153,Super Sprinter,0,,153377,,1,2001-10-14,2006-04-01
153,Super Sprinter,0,,153380,,1,2001-10-14,2006-04-01
153,Super Sprinter,0,,153382,,1,2001-10-14,2006-04-01
158,Express Sprinter,0,,158745,,2,2001-10-14,2006-04-01
158,Express Sprinter,0,,158746,,2,2001-10-14,2006-04-01
158,Express Sprinter,0,,158747,,2,2001-10-14,2006-04-01
158,Express Sprinter,0,,158748,,2,2001-10-14,2006-04-01
158,Express Sprinter,0,,158749,,2,2001-10-14,2006-04-01
158,Express Sprinter,0,,158750,,2,2001-10-14,2006-04-01
158,Express Sprinter,0,,158751,,2,2001-10-14,2006-04-01
158,Express Sprinter,0,,158880,,2,2001-10-14,2006-04-01
158,Express Sprinter,0,,158881,,2,2001-10-14,2006-04-01
158,Express Sprinter,0,,158882,,2,2001-10-14,2006-04-01
158,Express Sprinter,0,,158883,,2,2001-10-14,2006-04-01
158,Express Sprinter,0,,158884,,2,2001-10-14,2006-04-01
158,Express Sprinter,0,,158885,,2,2001-10-14,2006-04-01
158,Express Sprinter,0,,158886,,2,2001-10-14,2006-04-01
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
WHERE train_operator_id = 79
  AND train_brand_id IS NOT DISTINCT FROM NULL;

INSERT INTO public.train_vehicle_operator (
    train_vehicle_id,
    train_operator_id,
    train_brand_id,
    dates)
SELECT
    train_vehicle.train_vehicle_id,
    79,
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
