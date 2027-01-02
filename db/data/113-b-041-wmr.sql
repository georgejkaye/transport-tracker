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
139,Parry People Mover,0,,139001,,1,2026-02-01,
139,Parry People Mover,0,,139002,,1,2026-02-01,
172,Turbostar,0,,172001,,2,2026-02-01,
172,Turbostar,0,,172002,,2,2026-02-01,
172,Turbostar,0,,172003,,2,2026-02-01,
172,Turbostar,0,,172004,,2,2026-02-01,
172,Turbostar,0,,172005,,2,2026-02-01,
172,Turbostar,0,,172006,,2,2026-02-01,
172,Turbostar,0,,172007,,2,2026-02-01,
172,Turbostar,0,,172008,,2,2026-02-01,
172,Turbostar,2,,172211,,2,2026-02-01,
172,Turbostar,2,,172212,,2,2026-02-01,
172,Turbostar,2,,172213,,2,2026-02-01,
172,Turbostar,2,,172214,,2,2026-02-01,
172,Turbostar,2,,172215,,2,2026-02-01,
172,Turbostar,2,,172216,,2,2026-02-01,
172,Turbostar,2,,172217,,2,2026-02-01,
172,Turbostar,2,,172218,,2,2026-02-01,
172,Turbostar,2,,172219,,2,2026-02-01,
172,Turbostar,2,,172220,,2,2026-02-01,
172,Turbostar,2,,172221,,2,2026-02-01,
172,Turbostar,2,,172222,,2,2026-02-01,
172,Turbostar,3,,172331,,3,2026-02-01,
172,Turbostar,3,,172332,,3,2026-02-01,
172,Turbostar,3,,172333,,3,2026-02-01,
172,Turbostar,3,,172334,,3,2026-02-01,
172,Turbostar,3,,172335,,3,2026-02-01,
172,Turbostar,3,,172336,,3,2026-02-01,
172,Turbostar,3,,172337,,3,2026-02-01,
172,Turbostar,3,,172338,,3,2026-02-01,
172,Turbostar,3,,172339,,3,2026-02-01,
172,Turbostar,3,,172340,,3,2026-02-01,
172,Turbostar,3,,172341,,3,2026-02-01,
172,Turbostar,3,,172342,,3,2026-02-01,
172,Turbostar,3,,172343,,3,2026-02-01,
172,Turbostar,3,,172344,,3,2026-02-01,
172,Turbostar,3,,172345,,3,2026-02-01,
196,Civity,0,,196001,,2,2026-02-01,
196,Civity,0,,196002,,2,2026-02-01,
196,Civity,0,,196003,,2,2026-02-01,
196,Civity,0,,196004,,2,2026-02-01,
196,Civity,0,,196005,,2,2026-02-01,
196,Civity,0,,196006,,2,2026-02-01,
196,Civity,0,,196007,,2,2026-02-01,
196,Civity,0,,196008,,2,2026-02-01,
196,Civity,0,,196009,,2,2026-02-01,
196,Civity,0,,196010,,2,2026-02-01,
196,Civity,0,,196011,,2,2026-02-01,
196,Civity,0,,196012,,2,2026-02-01,
196,Civity,1,,196101,,4,2026-02-01,
196,Civity,1,,196102,,4,2026-02-01,
196,Civity,1,,196103,,4,2026-02-01,
196,Civity,1,,196104,,4,2026-02-01,
196,Civity,1,,196105,,4,2026-02-01,
196,Civity,1,,196106,,4,2026-02-01,
196,Civity,1,,196107,,4,2026-02-01,
196,Civity,1,,196108,,4,2026-02-01,
196,Civity,1,,196109,,4,2026-02-01,
196,Civity,1,,196110,,4,2026-02-01,
196,Civity,1,,196111,,4,2026-02-01,
196,Civity,1,,196112,,4,2026-02-01,
196,Civity,1,,196113,,4,2026-02-01,
196,Civity,1,,196114,,4,2026-02-01,
730,Aventra,0,,730001,,3,2026-02-01,
730,Aventra,0,,730002,,3,2026-02-01,
730,Aventra,0,,730003,,3,2026-02-01,
730,Aventra,0,,730004,,3,2026-02-01,
730,Aventra,0,,730005,,3,2026-02-01,
730,Aventra,0,,730006,,3,2026-02-01,
730,Aventra,0,,730007,,3,2026-02-01,
730,Aventra,0,,730008,,3,2026-02-01,
730,Aventra,0,,730009,,3,2026-02-01,
730,Aventra,0,,730010,,3,2026-02-01,
730,Aventra,0,,730011,,3,2026-02-01,
730,Aventra,0,,730012,,3,2026-02-01,
730,Aventra,0,,730013,,3,2026-02-01,
730,Aventra,0,,730014,,3,2026-02-01,
730,Aventra,0,,730015,,3,2026-02-01,
730,Aventra,0,,730016,,3,2026-02-01,
730,Aventra,0,,730017,,3,2026-02-01,
730,Aventra,0,,730018,,3,2026-02-01,
730,Aventra,0,,730019,,3,2026-02-01,
730,Aventra,0,,730020,,3,2026-02-01,
730,Aventra,0,,730021,,3,2026-02-01,
730,Aventra,0,,730022,,3,2026-02-01,
730,Aventra,0,,730023,,3,2026-02-01,
730,Aventra,0,,730024,,3,2026-02-01,
730,Aventra,0,,730025,,3,2026-02-01,
730,Aventra,0,,730026,,3,2026-02-01,
730,Aventra,0,,730027,,3,2026-02-01,
730,Aventra,0,,730028,,3,2026-02-01,
730,Aventra,0,,730029,,3,2026-02-01,
730,Aventra,0,,730030,,3,2026-02-01,
730,Aventra,0,,730031,,3,2026-02-01,
730,Aventra,0,,730032,,3,2026-02-01,
730,Aventra,0,,730033,,3,2026-02-01,
730,Aventra,0,,730034,,3,2026-02-01,
730,Aventra,0,,730035,,3,2026-02-01,
730,Aventra,0,,730036,,3,2026-02-01,
730,Aventra,0,,730037,,3,2026-02-01,
730,Aventra,0,,730038,,3,2026-02-01,
730,Aventra,0,,730039,,3,2026-02-01,
730,Aventra,0,,730040,,3,2026-02-01,
730,Aventra,0,,730041,,3,2026-02-01,
730,Aventra,0,,730042,,3,2026-02-01,
730,Aventra,0,,730043,,3,2026-02-01,
730,Aventra,0,,730044,,3,2026-02-01,
730,Aventra,0,,730045,,3,2026-02-01,
730,Aventra,0,,730046,,3,2026-02-01,
730,Aventra,0,,730047,,3,2026-02-01,
730,Aventra,0,,730048,,3,2026-02-01,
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
  AND train_brand_id IS NOT DISTINCT FROM 4;

INSERT INTO public.train_vehicle_operator (
    train_vehicle_id,
    train_operator_id,
    train_brand_id,
    dates)
SELECT
    train_vehicle.train_vehicle_id,
    45,
    4,
    daterange(
        staging_fleet.start_date,
        staging_fleet.end_date,
        '[)'
    )
FROM staging_fleet
INNER JOIN train_vehicle
ON train_vehicle.vehicle_no = staging_fleet.vehicle_no;

COMMIT;
