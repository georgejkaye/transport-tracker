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
67,,0,,67010,,1,2010-12-13,2014-12-14
67,,0,,67012,,1,2010-12-13,2014-12-14
67,,0,,67013,,1,2010-12-13,2012-03-01
67,,0,,67014,,1,2010-12-13,2012-03-01
67,,0,,67015,,1,2010-12-13,2012-03-01
67,,0,,67016,,1,2010-12-13,2014-12-14
67,,0,,67017,,1,2010-12-13,2014-12-14
67,,0,,67018,,1,2010-12-13,2014-12-14
68,,0,,68008,,1,2014-12-14,2026-03-27
68,,0,,68009,,1,2014-12-14,2026-03-27
68,,0,,68010,,1,2014-12-14,2026-03-27
68,,0,,68011,,1,2014-12-14,2026-03-27
68,,0,,68012,,1,2014-12-14,2026-03-27
68,,0,,68013,,1,2014-12-14,2026-03-27
68,,0,,68014,,1,2014-12-14,2026-03-27
68,,0,,68015,,1,2014-12-14,2026-03-27
68,,0,,68019,,1,2026-03-30,2026-09-21
68,,0,,68020,,1,2026-03-30,2026-09-21
68,,0,,68021,,1,2026-03-30,2026-09-21
68,,0,,68022,,1,2026-03-30,2026-09-21
68,,0,,68023,,1,2026-03-30,2026-09-21
68,,0,,68024,,1,2026-03-30,2026-09-21
68,,0,,68025,,1,2026-03-30,2026-09-21
68,,0,,68026,,1,2026-03-30,2026-09-21
68,,0,,68027,,1,2026-03-30,2026-09-21
68,,0,,68028,,1,2026-03-30,2026-09-21
68,,0,,68029,,1,2026-03-30,2026-09-21
68,,0,,68030,,1,2026-03-30,2026-09-21
68,,0,,68031,,1,2026-03-30,2026-09-21
68,,0,,68032,,1,2026-03-30,2026-09-21
115,,0,,115001,,4,1996-07-21,1999-05-01
115,,0,,115002,,4,1996-07-21,1999-05-01
115,,0,,115003,,4,1996-07-21,1999-05-01
115,,0,,115004,,4,1996-07-21,1999-05-01
115,,0,,115005,,4,1996-07-21,1999-05-01
115,,0,,115006,,4,1996-07-21,1999-05-01
115,,0,,115007,,4,1996-07-21,1999-05-01
115,,0,,115008,,4,1996-07-21,1999-05-01
115,,0,,115009,,4,1996-07-21,1999-05-01
115,,0,,115010,,4,1996-07-21,1999-05-01
115,,0,,115011,,4,1996-07-21,1999-05-01
115,,0,,115012,,4,1996-07-21,1999-05-01
117,,0,,117301,,3,1996-07-21,1999-06-01
117,,0,,117304,,3,1996-07-21,1999-06-01
117,,0,,117306,,3,1996-07-21,1999-06-01
117,,0,,117313,,3,1996-07-21,1999-06-01
121,Bubble Car,0,,121020,,1,1996-07-21,2002-05-01
121,Bubble Car,0,,121020,,1,2003-07-01,2017-05-19
121,Bubble Car,0,,121032,,1,1996-07-21,2000-05-01
121,Bubble Car,0,,121032,,1,2001-09-01,2002-05-01
121,Bubble Car,0,,121034,,1,2003-07-01,2017-05-19
165,Networker Turbo,0,,165001,,2,1996-07-21,2026-09-21
165,Networker Turbo,0,,165002,,2,1996-07-21,2026-09-21
165,Networker Turbo,0,,165003,,2,1996-07-21,2026-09-21
165,Networker Turbo,0,,165004,,2,1996-07-21,2026-09-21
165,Networker Turbo,0,,165005,,2,1996-07-21,2026-09-21
165,Networker Turbo,0,,165006,,2,1996-07-21,2026-09-21
165,Networker Turbo,0,,165007,,2,1996-07-21,2026-09-21
165,Networker Turbo,0,,165008,,2,1996-07-21,2026-09-21
165,Networker Turbo,0,,165009,,2,1996-07-21,2026-09-21
165,Networker Turbo,0,,165010,,2,1996-07-21,2026-09-21
165,Networker Turbo,0,,165011,,2,1996-07-21,2026-09-21
165,Networker Turbo,0,,165012,,2,1996-07-21,2026-09-21
165,Networker Turbo,0,,165013,,2,1996-07-21,2026-09-21
165,Networker Turbo,0,,165014,,2,1996-07-21,2026-09-21
165,Networker Turbo,0,,165015,,2,1996-07-21,2026-09-21
165,Networker Turbo,0,,165016,,2,1996-07-21,2026-09-21
165,Networker Turbo,0,,165017,,2,1996-07-21,2026-09-21
165,Networker Turbo,0,,165018,,2,1996-07-21,2026-09-21
165,Networker Turbo,0,,165019,,2,1996-07-21,2026-09-21
165,Networker Turbo,0,,165020,,2,1996-07-21,2026-09-21
165,Networker Turbo,0,,165021,,2,1996-07-21,2026-09-21
165,Networker Turbo,0,,165022,,2,1996-07-21,2026-09-21
165,Networker Turbo,0,,165023,,2,1996-07-21,2026-09-21
165,Networker Turbo,0,,165024,,2,1996-07-21,2026-09-21
165,Networker Turbo,0,,165025,,2,1996-07-21,2026-09-21
165,Networker Turbo,0,,165026,,2,1996-07-21,2026-09-21
165,Networker Turbo,0,,165027,,2,1996-07-21,2026-09-21
165,Networker Turbo,0,,165028,,2,1996-07-21,2026-09-21
165,Networker Turbo,0,,165029,,3,1996-07-21,2026-09-21
165,Networker Turbo,0,,165030,,3,1996-07-21,2026-09-21
165,Networker Turbo,0,,165031,,3,1996-07-21,2026-09-21
165,Networker Turbo,0,,165032,,3,1996-07-21,2026-09-21
165,Networker Turbo,0,,165033,,3,1996-07-21,2026-09-21
165,Networker Turbo,0,,165034,,3,1996-07-21,2026-09-21
165,Networker Turbo,0,,165035,,3,1996-07-21,2026-09-21
165,Networker Turbo,0,,165036,,3,1996-07-21,2026-09-21
165,Networker Turbo,0,,165037,,3,1996-07-21,2026-09-21
165,Networker Turbo,0,,165038,,3,1996-07-21,2026-09-21
165,Networker Turbo,0,,165039,,3,1996-07-21,2026-09-21
168,Clubman,0,,168001,,4,1998-05-01,2026-09-21
168,Clubman,0,,168002,,4,1998-05-01,2026-09-21
168,Clubman,0,,168003,,4,1998-05-01,2026-09-21
168,Clubman,0,,168004,,4,1998-05-01,2026-09-21
168,Clubman,0,,168005,,4,1998-05-01,2026-09-21
168,Clubman,1,,168106,,4,2000-07-01,2026-09-21
168,Clubman,1,,168107,,4,2000-07-01,2026-09-21
168,Clubman,1,,168108,,4,2000-07-01,2026-09-21
168,Clubman,1,,168109,,3,2000-07-01,2026-09-21
168,Clubman,1,,168110,,3,2000-07-01,2026-09-21
168,Clubman,1,,168111,,3,2000-07-01,2026-09-21
168,Clubman,1,,168112,,3,2000-07-01,2026-09-21
168,Clubman,1,,168113,,3,2000-07-01,2026-09-21
168,Clubman,2,,168214,,3,2004-06-01,2026-09-21
168,Clubman,2,,168215,,3,2004-06-01,2026-09-21
168,Clubman,2,,168216,,3,2004-06-01,2026-09-21
168,Clubman,2,,168217,,3,2004-06-01,2026-09-21
168,Clubman,2,,168218,,3,2004-06-01,2026-09-21
168,Clubman,2,,168219,,3,2004-06-01,2026-09-21
168,Clubman,3,,168321,,2,2015-10-01,2026-09-21
168,Clubman,3,,168322,,2,2015-10-01,2026-09-21
168,Clubman,3,,168323,,2,2015-10-01,2026-09-21
168,Clubman,3,,168324,,2,2015-10-01,2026-09-21
168,Clubman,3,,168325,,2,2015-10-01,2026-09-21
168,Clubman,3,,168326,,2,2015-10-01,2026-09-21
168,Clubman,3,,168327,,2,2015-10-01,2026-09-21
168,Clubman,3,,168328,,2,2015-10-01,2026-09-21
168,Clubman,3,,168329,,2,2015-10-01,2026-09-21
170,Turbostar,3,,170301,,2,2015-05-01,2016-05-01
170,Turbostar,3,,170302,,2,2015-05-01,2016-05-01
170,Turbostar,3,,170303,,2,2015-05-01,2016-05-01
170,Turbostar,3,,170304,,2,2015-05-01,2016-05-01
170,Turbostar,3,,170305,,2,2015-05-01,2016-05-01
170,Turbostar,3,,170306,,2,2015-05-01,2016-05-01
170,Turbostar,3,,170307,,2,2015-05-01,2016-05-01
170,Turbostar,3,,170308,,2,2015-05-01,2016-05-01
170,Turbostar,3,,170309,,2,2015-05-01,2016-05-01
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
WHERE train_operator_id = 5
  AND train_brand_id IS NOT DISTINCT FROM NULL;

INSERT INTO public.train_vehicle_operator (
    train_vehicle_id,
    train_operator_id,
    train_brand_id,
    dates)
SELECT
    train_vehicle.train_vehicle_id,
    5,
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
