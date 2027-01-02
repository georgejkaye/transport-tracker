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
350,Desiro,1,,350101,,4,2026-02-01,
350,Desiro,1,,350102,,4,2026-02-01,
350,Desiro,1,,350103,,4,2026-02-01,
350,Desiro,1,,350104,,4,2026-02-01,
350,Desiro,1,,350105,,4,2026-02-01,
350,Desiro,1,,350106,,4,2026-02-01,
350,Desiro,1,,350107,,4,2026-02-01,
350,Desiro,1,,350108,,4,2026-02-01,
350,Desiro,1,,350109,,4,2026-02-01,
350,Desiro,1,,350110,,4,2026-02-01,
350,Desiro,1,,350111,,4,2026-02-01,
350,Desiro,1,,350112,,4,2026-02-01,
350,Desiro,1,,350113,,4,2026-02-01,
350,Desiro,1,,350114,,4,2026-02-01,
350,Desiro,1,,350115,,4,2026-02-01,
350,Desiro,1,,350116,,4,2026-02-01,
350,Desiro,1,,350117,,4,2026-02-01,
350,Desiro,1,,350118,,4,2026-02-01,
350,Desiro,1,,350119,,4,2026-02-01,
350,Desiro,1,,350120,,4,2026-02-01,
350,Desiro,1,,350121,,4,2026-02-01,
350,Desiro,1,,350122,,4,2026-02-01,
350,Desiro,1,,350123,,4,2026-02-01,
350,Desiro,1,,350124,,4,2026-02-01,
350,Desiro,1,,350125,,4,2026-02-01,
350,Desiro,1,,350126,,4,2026-02-01,
350,Desiro,1,,350127,,4,2026-02-01,
350,Desiro,1,,350128,,4,2026-02-01,
350,Desiro,1,,350129,,4,2026-02-01,
350,Desiro,1,,350130,,4,2026-02-01,
350,Desiro,3,,350368,,4,2026-02-01,
350,Desiro,3,,350369,,4,2026-02-01,
350,Desiro,3,,350370,,4,2026-02-01,
350,Desiro,3,,350371,,4,2026-02-01,
350,Desiro,3,,350372,,4,2026-02-01,
350,Desiro,3,,350373,,4,2026-02-01,
350,Desiro,3,,350374,,4,2026-02-01,
350,Desiro,3,,350375,,4,2026-02-01,
350,Desiro,3,,350376,,4,2026-02-01,
350,Desiro,3,,350377,,4,2026-02-01,
350,Desiro,4,,350401,,4,2026-02-01,
350,Desiro,4,,350402,,4,2026-02-01,
350,Desiro,4,,350403,,4,2026-02-01,
350,Desiro,4,,350404,,4,2026-02-01,
350,Desiro,4,,350405,,4,2026-02-01,
350,Desiro,4,,350406,,4,2026-02-01,
350,Desiro,4,,350407,,4,2026-02-01,
350,Desiro,4,,350408,,4,2026-02-01,
350,Desiro,4,,350409,,4,2026-02-01,
350,Desiro,4,,350410,,4,2026-02-01,
730,Aventra,2,,730201,,5,2026-02-01,
730,Aventra,2,,730202,,5,2026-02-01,
730,Aventra,2,,730203,,5,2026-02-01,
730,Aventra,2,,730204,,5,2026-02-01,
730,Aventra,2,,730205,,5,2026-02-01,
730,Aventra,2,,730206,,5,2026-02-01,
730,Aventra,2,,730207,,5,2026-02-01,
730,Aventra,2,,730208,,5,2026-02-01,
730,Aventra,2,,730209,,5,2026-02-01,
730,Aventra,2,,730210,,5,2026-02-01,
730,Aventra,2,,730211,,5,2026-02-01,
730,Aventra,2,,730212,,5,2026-02-01,
730,Aventra,2,,730213,,5,2026-02-01,
730,Aventra,2,,730214,,5,2026-02-01,
730,Aventra,2,,730215,,5,2026-02-01,
730,Aventra,2,,730216,,5,2026-02-01,
730,Aventra,2,,730217,,5,2026-02-01,
730,Aventra,2,,730218,,5,2026-02-01,
730,Aventra,2,,730219,,5,2026-02-01,
730,Aventra,2,,730220,,5,2026-02-01,
730,Aventra,2,,730221,,5,2026-02-01,
730,Aventra,2,,730222,,5,2026-02-01,
730,Aventra,2,,730223,,5,2026-02-01,
730,Aventra,2,,730224,,5,2026-02-01,
730,Aventra,2,,730225,,5,2026-02-01,
730,Aventra,2,,730226,,5,2026-02-01,
730,Aventra,2,,730227,,5,2026-02-01,
730,Aventra,2,,730228,,5,2026-02-01,
730,Aventra,2,,730229,,5,2026-02-01,
730,Aventra,2,,730230,,5,2026-02-01,
730,Aventra,2,,730231,,5,2026-02-01,
730,Aventra,2,,730232,,5,2026-02-01,
730,Aventra,2,,730233,,5,2026-02-01,
730,Aventra,2,,730234,,5,2026-02-01,
730,Aventra,2,,730235,,5,2026-02-01,
730,Aventra,2,,730236,,5,2026-02-01,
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
WHERE train_operator_id = 45
  AND train_brand_id IS NOT DISTINCT FROM 5;

INSERT INTO public.train_vehicle_operator (
    train_vehicle_id,
    train_operator_id,
    train_brand_id,
    dates)
SELECT
    train_vehicle.train_vehicle_id,
    45,
    5,
    daterange(
        staging_fleet.start_date,
        staging_fleet.end_date,
        '[)'
    )
FROM staging_fleet
INNER JOIN train_vehicle
ON train_vehicle.vehicle_no = staging_fleet.vehicle_no;

COMMIT;
