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
700,Desiro City,0,,700001,,8,2026-06-01,
700,Desiro City,0,,700002,,8,2026-06-01,
700,Desiro City,0,,700003,,8,2026-06-01,
700,Desiro City,0,,700004,,8,2026-06-01,
700,Desiro City,0,,700005,,8,2026-06-01,
700,Desiro City,0,,700006,,8,2026-06-01,
700,Desiro City,0,,700007,,8,2026-06-01,
700,Desiro City,0,,700008,,8,2026-06-01,
700,Desiro City,0,,700009,,8,2026-06-01,
700,Desiro City,0,,700010,,8,2026-06-01,
700,Desiro City,0,,700011,,8,2026-06-01,
700,Desiro City,0,,700012,,8,2026-06-01,
700,Desiro City,0,,700013,,8,2026-06-01,
700,Desiro City,0,,700014,,8,2026-06-01,
700,Desiro City,0,,700015,,8,2026-06-01,
700,Desiro City,0,,700016,,8,2026-06-01,
700,Desiro City,0,,700017,,8,2026-06-01,
700,Desiro City,0,,700018,,8,2026-06-01,
700,Desiro City,0,,700019,,8,2026-06-01,
700,Desiro City,0,,700020,,8,2026-06-01,
700,Desiro City,0,,700021,,8,2026-06-01,
700,Desiro City,0,,700022,,8,2026-06-01,
700,Desiro City,0,,700023,,8,2026-06-01,
700,Desiro City,0,,700024,,8,2026-06-01,
700,Desiro City,0,,700025,,8,2026-06-01,
700,Desiro City,0,,700026,,8,2026-06-01,
700,Desiro City,0,,700027,,8,2026-06-01,
700,Desiro City,0,,700028,,8,2026-06-01,
700,Desiro City,0,,700029,,8,2026-06-01,
700,Desiro City,0,,700030,,8,2026-06-01,
700,Desiro City,0,,700031,,8,2026-06-01,
700,Desiro City,0,,700032,,8,2026-06-01,
700,Desiro City,0,,700033,,8,2026-06-01,
700,Desiro City,0,,700034,,8,2026-06-01,
700,Desiro City,0,,700035,,8,2026-06-01,
700,Desiro City,0,,700036,,8,2026-06-01,
700,Desiro City,0,,700037,,8,2026-06-01,
700,Desiro City,0,,700038,,8,2026-06-01,
700,Desiro City,0,,700039,,8,2026-06-01,
700,Desiro City,0,,700040,,8,2026-06-01,
700,Desiro City,0,,700041,,8,2026-06-01,
700,Desiro City,0,,700042,,8,2026-06-01,
700,Desiro City,0,,700043,,8,2026-06-01,
700,Desiro City,0,,700044,,8,2026-06-01,
700,Desiro City,0,,700045,,8,2026-06-01,
700,Desiro City,0,,700046,,8,2026-06-01,
700,Desiro City,0,,700047,,8,2026-06-01,
700,Desiro City,0,,700048,,8,2026-06-01,
700,Desiro City,0,,700049,,8,2026-06-01,
700,Desiro City,0,,700050,,8,2026-06-01,
700,Desiro City,0,,700051,,8,2026-06-01,
700,Desiro City,0,,700052,,8,2026-06-01,
700,Desiro City,0,,700053,,8,2026-06-01,
700,Desiro City,0,,700054,,8,2026-06-01,
700,Desiro City,0,,700055,,8,2026-06-01,
700,Desiro City,0,,700056,,8,2026-06-01,
700,Desiro City,0,,700057,,8,2026-06-01,
700,Desiro City,0,,700058,,8,2026-06-01,
700,Desiro City,0,,700059,,8,2026-06-01,
700,Desiro City,0,,700060,,8,2026-06-01,
700,Desiro City,1,,700101,,12,2026-06-01,
700,Desiro City,1,,700102,,12,2026-06-01,
700,Desiro City,1,,700103,,12,2026-06-01,
700,Desiro City,1,,700104,,12,2026-06-01,
700,Desiro City,1,,700105,,12,2026-06-01,
700,Desiro City,1,,700106,,12,2026-06-01,
700,Desiro City,1,,700107,,12,2026-06-01,
700,Desiro City,1,,700108,,12,2026-06-01,
700,Desiro City,1,,700109,,12,2026-06-01,
700,Desiro City,1,,700110,,12,2026-06-01,
700,Desiro City,1,,700111,,12,2026-06-01,
700,Desiro City,1,,700112,,12,2026-06-01,
700,Desiro City,1,,700113,,12,2026-06-01,
700,Desiro City,1,,700114,,12,2026-06-01,
700,Desiro City,1,,700115,,12,2026-06-01,
700,Desiro City,1,,700116,,12,2026-06-01,
700,Desiro City,1,,700117,,12,2026-06-01,
700,Desiro City,1,,700118,,12,2026-06-01,
700,Desiro City,1,,700119,,12,2026-06-01,
700,Desiro City,1,,700120,,12,2026-06-01,
700,Desiro City,1,,700121,,12,2026-06-01,
700,Desiro City,1,,700122,,12,2026-06-01,
700,Desiro City,1,,700123,,12,2026-06-01,
700,Desiro City,1,,700124,,12,2026-06-01,
700,Desiro City,1,,700125,,12,2026-06-01,
700,Desiro City,1,,700126,,12,2026-06-01,
700,Desiro City,1,,700127,,12,2026-06-01,
700,Desiro City,1,,700128,,12,2026-06-01,
700,Desiro City,1,,700129,,12,2026-06-01,
700,Desiro City,1,,700130,,12,2026-06-01,
700,Desiro City,1,,700131,,12,2026-06-01,
700,Desiro City,1,,700132,,12,2026-06-01,
700,Desiro City,1,,700133,,12,2026-06-01,
700,Desiro City,1,,700134,,12,2026-06-01,
700,Desiro City,1,,700135,,12,2026-06-01,
700,Desiro City,1,,700136,,12,2026-06-01,
700,Desiro City,1,,700137,,12,2026-06-01,
700,Desiro City,1,,700138,,12,2026-06-01,
700,Desiro City,1,,700139,,12,2026-06-01,
700,Desiro City,1,,700140,,12,2026-06-01,
700,Desiro City,1,,700141,,12,2026-06-01,
700,Desiro City,1,,700142,,12,2026-06-01,
700,Desiro City,1,,700143,,12,2026-06-01,
700,Desiro City,1,,700144,,12,2026-06-01,
700,Desiro City,1,,700145,,12,2026-06-01,
700,Desiro City,1,,700146,,12,2026-06-01,
700,Desiro City,1,,700147,,12,2026-06-01,
700,Desiro City,1,,700148,,12,2026-06-01,
700,Desiro City,1,,700149,,12,2026-06-01,
700,Desiro City,1,,700150,,12,2026-06-01,
700,Desiro City,1,,700151,,12,2026-06-01,
700,Desiro City,1,,700152,,12,2026-06-01,
700,Desiro City,1,,700153,,12,2026-06-01,
700,Desiro City,1,,700154,,12,2026-06-01,
700,Desiro City,1,,700155,,12,2026-06-01,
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
WHERE train_operator_id = 93
  AND train_brand_id IS NOT DISTINCT FROM NULL;

INSERT INTO public.train_vehicle_operator (
    train_vehicle_id,
    train_operator_id,
    train_brand_id,
    dates)
SELECT
    train_vehicle.train_vehicle_id,
    93,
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
