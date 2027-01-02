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
720,Aventra,1,,720101,,5,2025-10-13,
720,Aventra,1,,720102,,5,2025-10-13,
720,Aventra,1,,720103,,5,2025-10-13,
720,Aventra,1,,720104,,5,2025-10-13,
720,Aventra,1,,720105,,5,2025-10-13,
720,Aventra,1,,720106,,5,2025-10-13,
720,Aventra,1,,720107,,5,2025-10-13,
720,Aventra,1,,720108,,5,2025-10-13,
720,Aventra,1,,720109,,5,2025-10-13,
720,Aventra,1,,720110,,5,2025-10-13,
720,Aventra,1,,720111,,5,2025-10-13,
720,Aventra,1,,720112,,5,2025-10-13,
720,Aventra,1,,720113,,5,2025-10-13,
720,Aventra,1,,720114,,5,2025-10-13,
720,Aventra,1,,720115,,5,2025-10-13,
720,Aventra,1,,720116,,5,2025-10-13,
720,Aventra,1,,720117,,5,2025-10-13,
720,Aventra,1,,720118,,5,2025-10-13,
720,Aventra,1,,720119,,5,2025-10-13,
720,Aventra,1,,720120,,5,2025-10-13,
720,Aventra,1,,720121,,5,2025-10-13,
720,Aventra,1,,720122,,5,2025-10-13,
720,Aventra,1,,720123,,5,2025-10-13,
720,Aventra,1,,720124,,5,2025-10-13,
720,Aventra,1,,720125,,5,2025-10-13,
720,Aventra,1,,720126,,5,2025-10-13,
720,Aventra,1,,720127,,5,2025-10-13,
720,Aventra,1,,720128,,5,2025-10-13,
720,Aventra,1,,720129,,5,2025-10-13,
720,Aventra,1,,720130,,5,2025-10-13,
720,Aventra,1,,720131,,5,2025-10-13,
720,Aventra,1,,720132,,5,2025-10-13,
720,Aventra,1,,720133,,5,2025-10-13,
720,Aventra,1,,720134,,5,2025-10-13,
720,Aventra,1,,720135,,5,2025-10-13,
720,Aventra,1,,720136,,5,2025-10-13,
720,Aventra,1,,720137,,5,2025-10-13,
720,Aventra,1,,720138,,5,2025-10-13,
720,Aventra,1,,720139,,5,2025-10-13,
720,Aventra,1,,720140,,5,2025-10-13,
720,Aventra,1,,720141,,5,2025-10-13,
720,Aventra,1,,720142,,5,2025-10-13,
720,Aventra,1,,720143,,5,2025-10-13,
720,Aventra,1,,720144,,5,2025-10-13,
720,Aventra,5,,720501,,5,2025-10-13,
720,Aventra,5,,720502,,5,2025-10-13,
720,Aventra,5,,720503,,5,2025-10-13,
720,Aventra,5,,720504,,5,2025-10-13,
720,Aventra,5,,720505,,5,2025-10-13,
720,Aventra,5,,720506,,5,2025-10-13,
720,Aventra,5,,720507,,5,2025-10-13,
720,Aventra,5,,720508,,5,2025-10-13,
720,Aventra,5,,720509,,5,2025-10-13,
720,Aventra,5,,720510,,5,2025-10-13,
720,Aventra,5,,720511,,5,2025-10-13,
720,Aventra,5,,720512,,5,2025-10-13,
720,Aventra,5,,720513,,5,2025-10-13,
720,Aventra,5,,720514,,5,2025-10-13,
720,Aventra,5,,720515,,5,2025-10-13,
720,Aventra,5,,720516,,5,2025-10-13,
720,Aventra,5,,720517,,5,2025-10-13,
720,Aventra,5,,720518,,5,2025-10-13,
720,Aventra,5,,720519,,5,2025-10-13,
720,Aventra,5,,720520,,5,2025-10-13,
720,Aventra,5,,720521,,5,2025-10-13,
720,Aventra,5,,720522,,5,2025-10-13,
720,Aventra,5,,720523,,5,2025-10-13,
720,Aventra,5,,720524,,5,2025-10-13,
720,Aventra,5,,720525,,5,2025-10-13,
720,Aventra,5,,720526,,5,2025-10-13,
720,Aventra,5,,720527,,5,2025-10-13,
720,Aventra,5,,720528,,5,2025-10-13,
720,Aventra,5,,720529,,5,2025-10-13,
720,Aventra,5,,720530,,5,2025-10-13,
720,Aventra,5,,720531,,5,2025-10-13,
720,Aventra,5,,720532,,5,2025-10-13,
720,Aventra,5,,720533,,5,2025-10-13,
720,Aventra,5,,720534,,5,2025-10-13,
720,Aventra,5,,720535,,5,2025-10-13,
720,Aventra,5,,720536,,5,2025-10-13,
720,Aventra,5,,720537,,5,2025-10-13,
720,Aventra,5,,720538,,5,2025-10-13,
720,Aventra,5,,720539,,5,2025-10-13,
720,Aventra,5,,720540,,5,2025-10-13,
720,Aventra,5,,720541,,5,2025-10-13,
720,Aventra,5,,720542,,5,2025-10-13,
720,Aventra,5,,720543,,5,2025-10-13,
720,Aventra,5,,720544,,5,2025-10-13,
720,Aventra,5,,720545,,5,2025-10-13,
720,Aventra,5,,720546,,5,2025-10-13,
720,Aventra,5,,720547,,5,2025-10-13,
720,Aventra,5,,720548,,5,2025-10-13,
720,Aventra,5,,720549,,5,2025-10-13,
720,Aventra,5,,720550,,5,2025-10-13,
720,Aventra,5,,720551,,5,2025-10-13,
720,Aventra,5,,720552,,5,2025-10-13,
720,Aventra,5,,720553,,5,2025-10-13,
720,Aventra,5,,720554,,5,2025-10-13,
720,Aventra,5,,720555,,5,2025-10-13,
720,Aventra,5,,720556,,5,2025-10-13,
720,Aventra,5,,720557,,5,2025-10-13,
720,Aventra,5,,720558,,5,2025-10-13,
720,Aventra,5,,720559,,5,2025-10-13,
720,Aventra,5,,720560,,5,2025-10-13,
720,Aventra,5,,720561,,5,2025-10-13,
720,Aventra,5,,720562,,5,2025-10-13,
720,Aventra,5,,720563,,5,2025-10-13,
720,Aventra,5,,720564,,5,2025-10-13,
720,Aventra,5,,720565,,5,2025-10-13,
720,Aventra,5,,720566,,5,2025-10-13,
720,Aventra,5,,720567,,5,2025-10-13,
720,Aventra,5,,720568,,5,2025-10-13,
720,Aventra,5,,720569,,5,2025-10-13,
720,Aventra,5,,720570,,5,2025-10-13,
720,Aventra,5,,720571,,5,2025-10-13,
720,Aventra,5,,720572,,5,2025-10-13,
720,Aventra,5,,720573,,5,2025-10-13,
720,Aventra,5,,720574,,5,2025-10-13,
720,Aventra,5,,720575,,5,2025-10-13,
720,Aventra,5,,720576,,5,2025-10-13,
720,Aventra,5,,720577,,5,2025-10-13,
720,Aventra,5,,720578,,5,2025-10-13,
720,Aventra,5,,720579,,5,2025-10-13,
720,Aventra,5,,720580,,5,2025-10-13,
720,Aventra,5,,720581,,5,2025-10-13,
720,Aventra,5,,720582,,5,2025-10-13,
720,Aventra,5,,720583,,5,2025-10-13,
720,Aventra,5,,720584,,5,2025-10-13,
720,Aventra,5,,720585,,5,2025-10-13,
720,Aventra,5,,720586,,5,2025-10-13,
720,Aventra,5,,720587,,5,2025-10-13,
720,Aventra,5,,720588,,5,2025-10-13,
720,Aventra,5,,720589,,5,2025-10-13,
745,FLIRT,0,,745001,,12,2025-10-13,
745,FLIRT,0,,745002,,12,2025-10-13,
745,FLIRT,0,,745003,,12,2025-10-13,
745,FLIRT,0,,745004,,12,2025-10-13,
745,FLIRT,0,,745005,,12,2025-10-13,
745,FLIRT,0,,745006,,12,2025-10-13,
745,FLIRT,0,,745007,,12,2025-10-13,
745,FLIRT,0,,745008,,12,2025-10-13,
745,FLIRT,0,,745009,,12,2025-10-13,
745,FLIRT,0,,745010,,12,2025-10-13,
755,FLIRT,3,,755325,,3,2025-10-13,
755,FLIRT,3,,755326,,3,2025-10-13,
755,FLIRT,3,,755327,,3,2025-10-13,
755,FLIRT,3,,755328,,3,2025-10-13,
755,FLIRT,3,,755329,,3,2025-10-13,
755,FLIRT,3,,755330,,3,2025-10-13,
755,FLIRT,3,,755331,,3,2025-10-13,
755,FLIRT,3,,755332,,3,2025-10-13,
755,FLIRT,3,,755333,,3,2025-10-13,
755,FLIRT,3,,755334,,3,2025-10-13,
755,FLIRT,3,,755335,,3,2025-10-13,
755,FLIRT,3,,755336,,3,2025-10-13,
755,FLIRT,3,,755337,,3,2025-10-13,
755,FLIRT,3,,755338,,3,2025-10-13,
755,FLIRT,4,,755401,,4,2025-10-13,
755,FLIRT,4,,755402,,4,2025-10-13,
755,FLIRT,4,,755403,,4,2025-10-13,
755,FLIRT,4,,755404,,4,2025-10-13,
755,FLIRT,4,,755405,,4,2025-10-13,
755,FLIRT,4,,755406,,4,2025-10-13,
755,FLIRT,4,,755407,,4,2025-10-13,
755,FLIRT,4,,755408,,4,2025-10-13,
755,FLIRT,4,,755409,,4,2025-10-13,
755,FLIRT,4,,755410,,4,2025-10-13,
755,FLIRT,4,,755411,,4,2025-10-13,
755,FLIRT,4,,755412,,4,2025-10-13,
755,FLIRT,4,,755413,,4,2025-10-13,
755,FLIRT,4,,755414,,4,2025-10-13,
755,FLIRT,4,,755415,,4,2025-10-13,
755,FLIRT,4,,755416,,4,2025-10-13,
755,FLIRT,4,,755417,,4,2025-10-13,
755,FLIRT,4,,755418,,4,2025-10-13,
755,FLIRT,4,,755419,,4,2025-10-13,
755,FLIRT,4,,755420,,4,2025-10-13,
755,FLIRT,4,,755421,,4,2025-10-13,
755,FLIRT,4,,755422,,4,2025-10-13,
755,FLIRT,4,,755423,,4,2025-10-13,
755,FLIRT,4,,755424,,4,2025-10-13,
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
WHERE train_operator_id = 95
  AND train_brand_id IS NOT DISTINCT FROM 8;

INSERT INTO public.train_vehicle_operator (
    train_vehicle_id,
    train_operator_id,
    train_brand_id,
    dates)
SELECT
    train_vehicle.train_vehicle_id,
    95,
    8,
    daterange(
        staging_fleet.start_date,
        staging_fleet.end_date,
        '[)'
    )
FROM staging_fleet
INNER JOIN train_vehicle
ON train_vehicle.vehicle_no = staging_fleet.vehicle_no;

COMMIT;
