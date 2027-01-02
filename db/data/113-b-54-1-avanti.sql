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
221,Super Voyager,1,,221101,,5,2019-12-08,2024-06-01
221,Super Voyager,1,,221102,,5,2019-12-08,2024-06-01
221,Super Voyager,1,,221103,,5,2019-12-08,2024-06-01
221,Super Voyager,1,,221104,,5,2019-12-08,2024-06-01
221,Super Voyager,1,,221105,,5,2019-12-08,2024-06-01
221,Super Voyager,1,,221106,,5,2019-12-08,2024-06-01
221,Super Voyager,1,,221107,,5,2019-12-08,2024-06-01
221,Super Voyager,1,,221108,,5,2019-12-08,2024-06-01
221,Super Voyager,1,,221109,,5,2019-12-08,2024-06-01
221,Super Voyager,1,,221110,,5,2019-12-08,2024-06-01
221,Super Voyager,1,,221111,,5,2019-12-08,2024-06-01
221,Super Voyager,1,,221112,,5,2019-12-08,2024-06-01
221,Super Voyager,1,,221113,,5,2019-12-08,2024-06-01
221,Super Voyager,1,,221114,,5,2019-12-08,2021-12-13
221,Super Voyager,1,,221114,,5,2022-05-14,2024-06-01
221,Super Voyager,1,,221115,,5,2019-12-08,2021-12-13
221,Super Voyager,1,,221115,,5,2022-05-14,2024-06-01
221,Super Voyager,1,,221116,,5,2019-12-08,2021-12-13
221,Super Voyager,1,,221116,,5,2022-05-14,2024-06-01
221,Super Voyager,1,,221117,,5,2019-12-08,2024-06-01
221,Super Voyager,1,,221118,,5,2019-12-08,2024-06-01
221,Super Voyager,1,,221142,,5,2019-12-08,2024-06-01
221,Super Voyager,1,,221143,,5,2019-12-08,2024-06-01
390,Pendolino,0,,390001,,9,2019-12-08,2027-03-07
390,Pendolino,0,,390002,,9,2019-12-08,2027-03-07
390,Pendolino,0,,390005,,9,2019-12-08,2027-03-07
390,Pendolino,0,,390006,,9,2019-12-08,2027-03-07
390,Pendolino,0,,390008,,9,2019-12-08,2027-03-07
390,Pendolino,0,,390009,,9,2019-12-08,2027-03-07
390,Pendolino,0,,390010,,9,2019-12-08,2027-03-07
390,Pendolino,0,,390011,,9,2019-12-08,2027-03-07
390,Pendolino,0,,390013,,9,2019-12-08,2027-03-07
390,Pendolino,0,,390016,,9,2019-12-08,2027-03-07
390,Pendolino,0,,390020,,9,2019-12-08,2027-03-07
390,Pendolino,0,,390039,,9,2019-12-08,2027-03-07
390,Pendolino,0,,390040,,9,2019-12-08,2027-03-07
390,Pendolino,0,,390042,,9,2019-12-08,2027-03-07
390,Pendolino,0,,390043,,9,2019-12-08,2027-03-07
390,Pendolino,0,,390044,,9,2019-12-08,2027-03-07
390,Pendolino,0,,390045,,9,2019-12-08,2027-03-07
390,Pendolino,0,,390046,,9,2019-12-08,2027-03-07
390,Pendolino,0,,390047,,9,2019-12-08,2027-03-07
390,Pendolino,0,,390049,,9,2019-12-08,2027-03-07
390,Pendolino,0,,390050,,9,2019-12-08,2027-03-07
390,Pendolino,1,,390103,,11,2019-12-08,2027-03-07
390,Pendolino,1,,390104,,11,2019-12-08,2027-03-07
390,Pendolino,1,,390107,,11,2019-12-08,2027-03-07
390,Pendolino,1,,390112,,11,2019-12-08,2027-03-07
390,Pendolino,1,,390114,,11,2019-12-08,2027-03-07
390,Pendolino,1,,390115,,11,2019-12-08,2027-03-07
390,Pendolino,1,,390117,,11,2019-12-08,2027-03-07
390,Pendolino,1,,390118,,11,2019-12-08,2027-03-07
390,Pendolino,1,,390119,,11,2019-12-08,2027-03-07
390,Pendolino,1,,390121,,11,2019-12-08,2027-03-07
390,Pendolino,1,,390122,,11,2019-12-08,2027-03-07
390,Pendolino,1,,390123,,11,2019-12-08,2027-03-07
390,Pendolino,1,,390124,,11,2019-12-08,2027-03-07
390,Pendolino,1,,390125,,11,2019-12-08,2027-03-07
390,Pendolino,1,,390126,,11,2019-12-08,2027-03-07
390,Pendolino,1,,390127,,11,2019-12-08,2027-03-07
390,Pendolino,1,,390128,,11,2019-12-08,2027-03-07
390,Pendolino,1,,390129,,11,2019-12-08,2027-03-07
390,Pendolino,1,,390130,,11,2019-12-08,2027-03-07
390,Pendolino,1,,390131,,11,2019-12-08,2027-03-07
390,Pendolino,1,,390132,,11,2019-12-08,2027-03-07
390,Pendolino,1,,390134,,11,2019-12-08,2027-03-07
390,Pendolino,1,,390135,,11,2019-12-08,2027-03-07
390,Pendolino,1,,390136,,11,2019-12-08,2027-03-07
390,Pendolino,1,,390137,,11,2019-12-08,2027-03-07
390,Pendolino,1,,390138,,11,2019-12-08,2027-03-07
390,Pendolino,1,,390141,,11,2019-12-08,2027-03-07
390,Pendolino,1,,390148,,11,2019-12-08,2027-03-07
390,Pendolino,1,,390151,,11,2019-12-08,2027-03-07
390,Pendolino,1,,390152,,11,2019-12-08,2027-03-07
390,Pendolino,1,,390153,,11,2019-12-08,2027-03-07
390,Pendolino,1,,390154,,11,2019-12-08,2027-03-07
390,Pendolino,1,,390155,,11,2019-12-08,2027-03-07
390,Pendolino,1,,390156,,11,2019-12-08,2027-03-07
390,Pendolino,1,,390157,,11,2019-12-08,2027-03-07
805,Evero,0,,805001,,5,2024-06-02,2027-03-07
805,Evero,0,,805002,,5,2024-06-02,2027-03-07
805,Evero,0,,805003,,5,2024-06-02,2027-03-07
805,Evero,0,,805004,,5,2024-06-02,2027-03-07
805,Evero,0,,805005,,5,2024-06-02,2027-03-07
805,Evero,0,,805006,,5,2024-06-02,2027-03-07
805,Evero,0,,805007,,5,2024-06-02,2027-03-07
805,Evero,0,,805008,,5,2024-06-02,2027-03-07
805,Evero,0,,805009,,5,2024-06-02,2027-03-07
805,Evero,0,,805010,,5,2024-06-02,2027-03-07
805,Evero,0,,805011,,5,2024-06-02,2027-03-07
805,Evero,0,,805012,,5,2024-06-02,2027-03-07
805,Evero,0,,805013,,5,2024-06-02,2027-03-07
807,Evero,0,,807001,,7,2024-11-11,2027-03-07
807,Evero,0,,807002,,7,2024-11-11,2027-03-07
807,Evero,0,,807003,,7,2024-11-11,2027-03-07
807,Evero,0,,807004,,7,2024-11-11,2027-03-07
807,Evero,0,,807005,,7,2024-11-11,2027-03-07
807,Evero,0,,807006,,7,2024-11-11,2027-03-07
807,Evero,0,,807007,,7,2024-11-11,2027-03-07
807,Evero,0,,807008,,7,2024-11-11,2027-03-07
807,Evero,0,,807009,,7,2024-11-11,2027-03-07
807,Evero,0,,807010,,7,2024-11-11,2027-03-07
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
WHERE train_operator_id = 1
  AND train_brand_id IS NOT DISTINCT FROM NULL;

INSERT INTO public.train_vehicle_operator (
    train_vehicle_id,
    train_operator_id,
    train_brand_id,
    dates)
SELECT
    train_vehicle.train_vehicle_id,
    1,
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
