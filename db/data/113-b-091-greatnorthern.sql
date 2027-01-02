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
379,Electrostar,0,,379001,,4,2026-06-01,
379,Electrostar,0,,379002,,4,2026-06-01,
379,Electrostar,0,,379003,,4,2026-06-01,
379,Electrostar,0,,379004,,4,2026-06-01,
379,Electrostar,0,,379005,,4,2026-06-01,
379,Electrostar,0,,379006,,4,2026-06-01,
379,Electrostar,0,,379007,,4,2026-06-01,
379,Electrostar,0,,379008,,4,2026-06-01,
379,Electrostar,0,,379009,,4,2026-06-01,
379,Electrostar,0,,379010,,4,2026-06-01,
379,Electrostar,0,,379011,,4,2026-06-01,
379,Electrostar,0,,379012,,4,2026-06-01,
379,Electrostar,0,,379013,,4,2026-06-01,
379,Electrostar,0,,379014,,4,2026-06-01,
379,Electrostar,0,,379015,,4,2026-06-01,
379,Electrostar,0,,379016,,4,2026-06-01,
379,Electrostar,0,,379017,,4,2026-06-01,
379,Electrostar,0,,379018,,4,2026-06-01,
379,Electrostar,0,,379019,,4,2026-06-01,
379,Electrostar,0,,379020,,4,2026-06-01,
379,Electrostar,0,,379021,,4,2026-06-01,
379,Electrostar,0,,379022,,4,2026-06-01,
379,Electrostar,0,,379023,,4,2026-06-01,
379,Electrostar,0,,379024,,4,2026-06-01,
379,Electrostar,0,,379025,,4,2026-06-01,
379,Electrostar,0,,379026,,4,2026-06-01,
379,Electrostar,0,,379027,,4,2026-06-01,
379,Electrostar,0,,379028,,4,2026-06-01,
379,Electrostar,0,,379029,,4,2026-06-01,
379,Electrostar,0,,379030,,4,2026-06-01,
387,Electrostar,1,,387101,,4,2026-06-01,
387,Electrostar,1,,387102,,4,2026-06-01,
387,Electrostar,1,,387103,,4,2026-06-01,
387,Electrostar,1,,387104,,4,2026-06-01,
387,Electrostar,1,,387105,,4,2026-06-01,
387,Electrostar,1,,387106,,4,2026-06-01,
387,Electrostar,1,,387107,,4,2026-06-01,
387,Electrostar,1,,387108,,4,2026-06-01,
387,Electrostar,1,,387109,,4,2026-06-01,
387,Electrostar,1,,387110,,4,2026-06-01,
387,Electrostar,1,,387111,,4,2026-06-01,
387,Electrostar,1,,387112,,4,2026-06-01,
387,Electrostar,1,,387113,,4,2026-06-01,
387,Electrostar,1,,387114,,4,2026-06-01,
387,Electrostar,1,,387115,,4,2026-06-01,
387,Electrostar,1,,387116,,4,2026-06-01,
387,Electrostar,1,,387117,,4,2026-06-01,
387,Electrostar,1,,387118,,4,2026-06-01,
387,Electrostar,1,,387119,,4,2026-06-01,
387,Electrostar,1,,387120,,4,2026-06-01,
387,Electrostar,1,,387121,,4,2026-06-01,
387,Electrostar,1,,387122,,4,2026-06-01,
387,Electrostar,1,,387123,,4,2026-06-01,
387,Electrostar,1,,387124,,4,2026-06-01,
387,Electrostar,1,,387125,,4,2026-06-01,
387,Electrostar,1,,387126,,4,2026-06-01,
387,Electrostar,1,,387127,,4,2026-06-01,
387,Electrostar,1,,387128,,4,2026-06-01,
387,Electrostar,1,,387129,,4,2026-06-01,
387,Electrostar,3,,387301,,4,2026-06-01,
387,Electrostar,3,,387302,,4,2026-06-01,
387,Electrostar,3,,387303,,4,2026-06-01,
387,Electrostar,3,,387304,,4,2026-06-01,
387,Electrostar,3,,387305,,4,2026-06-01,
387,Electrostar,3,,387306,,4,2026-06-01,
717,Desiro City,0,,717001,,6,2026-06-01,
717,Desiro City,0,,717002,,6,2026-06-01,
717,Desiro City,0,,717003,,6,2026-06-01,
717,Desiro City,0,,717004,,6,2026-06-01,
717,Desiro City,0,,717005,,6,2026-06-01,
717,Desiro City,0,,717006,,6,2026-06-01,
717,Desiro City,0,,717007,,6,2026-06-01,
717,Desiro City,0,,717008,,6,2026-06-01,
717,Desiro City,0,,717009,,6,2026-06-01,
717,Desiro City,0,,717010,,6,2026-06-01,
717,Desiro City,0,,717011,,6,2026-06-01,
717,Desiro City,0,,717012,,6,2026-06-01,
717,Desiro City,0,,717013,,6,2026-06-01,
717,Desiro City,0,,717014,,6,2026-06-01,
717,Desiro City,0,,717015,,6,2026-06-01,
717,Desiro City,0,,717016,,6,2026-06-01,
717,Desiro City,0,,717017,,6,2026-06-01,
717,Desiro City,0,,717018,,6,2026-06-01,
717,Desiro City,0,,717019,,6,2026-06-01,
717,Desiro City,0,,717020,,6,2026-06-01,
717,Desiro City,0,,717021,,6,2026-06-01,
717,Desiro City,0,,717022,,6,2026-06-01,
717,Desiro City,0,,717023,,6,2026-06-01,
717,Desiro City,0,,717024,,6,2026-06-01,
717,Desiro City,0,,717025,,6,2026-06-01,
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
WHERE train_operator_id = 92
  AND train_brand_id IS NOT DISTINCT FROM NULL;

INSERT INTO public.train_vehicle_operator (
    train_vehicle_id,
    train_operator_id,
    train_brand_id,
    dates)
SELECT
    train_vehicle.train_vehicle_id,
    92,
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
