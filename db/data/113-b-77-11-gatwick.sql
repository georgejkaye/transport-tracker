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
73,,2,,73201,Broadlands,1,1996-04-28,2001-06-01
73,,2,,73202,Dave Berry,1,1996-04-28,2005-07-28
73,,2,,73203,Jeanette,1,1996-04-28,2001-06-01
73,,2,,73204,Stewarts Lane 1860-1985,1,1996-04-28,2001-06-01
73,,2,,73205,London Chamber of Commerce,1,1996-04-28,2001-06-01
73,,2,,73206,Lisa,1,1996-04-28,2001-06-01
73,,2,,73207,County of East Sussex,1,1996-04-28,2001-06-01
73,,2,,73208,Kirsten,1,1996-04-28,2005-07-28
73,,2,,73209,Alison,1,1996-04-28,2001-06-01
73,,2,,73210,Selhurst,1,1996-04-28,2001-06-01
73,,2,,73211,County of West Sussex,1,1996-04-28,2001-06-01
73,,2,,73235,Borchester,1,1996-04-28,2001-06-01
387,Electrostar,2,,387201,,4,2016-02-29,2022-05-01
387,Electrostar,2,,387202,,4,2016-02-29,2022-05-01
387,Electrostar,2,,387203,,4,2016-02-29,2022-05-01
387,Electrostar,2,,387204,,4,2016-02-29,2022-05-01
387,Electrostar,2,,387205,,4,2016-02-29,2022-05-01
387,Electrostar,2,,387206,,4,2016-02-29,2022-05-01
387,Electrostar,2,,387207,,4,2016-02-29,2026-06-01
387,Electrostar,2,,387208,,4,2016-02-29,2026-06-01
387,Electrostar,2,,387209,,4,2016-02-29,2026-06-01
387,Electrostar,2,,387210,,4,2016-02-29,2026-06-01
387,Electrostar,2,,387211,,4,2016-02-29,2026-06-01
387,Electrostar,2,,387212,,4,2016-02-29,2026-06-01
387,Electrostar,2,,387213,,4,2016-02-29,2026-06-01
387,Electrostar,2,,387214,,4,2016-02-29,2026-06-01
387,Electrostar,2,,387215,,4,2016-02-29,2026-06-01
387,Electrostar,2,,387216,,4,2016-02-29,2026-06-01
387,Electrostar,2,,387217,,4,2016-02-29,2026-06-01
387,Electrostar,2,,387218,,4,2016-02-29,2026-06-01
387,Electrostar,2,,387219,,4,2016-02-29,2026-06-01
387,Electrostar,2,,387220,,4,2016-02-29,2026-06-01
387,Electrostar,2,,387221,,4,2016-02-29,2026-06-01
387,Electrostar,2,,387222,,4,2016-02-29,2026-06-01
387,Electrostar,2,,387223,,4,2016-02-29,2026-06-01
387,Electrostar,2,,387224,,4,2016-02-29,2026-06-01
387,Electrostar,2,,387225,,4,2016-02-29,2026-06-01
387,Electrostar,2,,387226,,4,2016-02-29,2026-06-01
387,Electrostar,2,,387227,,4,2016-02-29,2026-06-01
442,Wessex Electric,0,,442401,,5,2008-12-15,2017-03-01
442,Wessex Electric,0,,442402,,5,2008-12-15,2017-03-01
442,Wessex Electric,0,,442403,,5,2008-12-15,2017-03-01
442,Wessex Electric,0,,442404,,5,2008-12-15,2017-03-01
442,Wessex Electric,0,,442405,,5,2008-12-15,2017-03-01
442,Wessex Electric,0,,442406,,5,2008-12-15,2017-03-01
442,Wessex Electric,0,,442407,,5,2008-12-15,2017-03-01
442,Wessex Electric,0,,442408,,5,2008-12-15,2017-03-01
442,Wessex Electric,0,,442409,,5,2008-12-15,2017-03-01
442,Wessex Electric,0,,442410,,5,2008-12-15,2017-03-01
442,Wessex Electric,0,,442411,,5,2008-12-15,2017-03-01
442,Wessex Electric,0,,442412,,5,2008-12-15,2017-03-01
442,Wessex Electric,0,,442413,,5,2008-12-15,2017-03-01
442,Wessex Electric,0,,442414,,5,2008-12-15,2017-03-01
442,Wessex Electric,0,,442415,,5,2008-12-15,2017-03-01
442,Wessex Electric,0,,442416,,5,2008-12-15,2017-03-01
442,Wessex Electric,0,,442417,,5,2008-12-15,2017-03-01
442,Wessex Electric,0,,442418,,5,2011-05-01,2017-03-01
442,Wessex Electric,0,,442419,,5,2011-05-01,2017-03-01
442,Wessex Electric,0,,442420,,5,2011-05-01,2017-03-01
442,Wessex Electric,0,,442421,,5,2011-05-01,2017-03-01
442,Wessex Electric,0,,442422,Operation Overlord,5,2011-05-01,2016-03-25
442,Wessex Electric,0,,442423,County of Surrey,5,2011-05-01,2016-07-07
442,Wessex Electric,0,,442424,Gerry Newson,5,2011-05-01,2017-03-01
460,Juniper,0,,460001,,8,2000-06-01,2012-09-25
460,Juniper,0,,460002,,8,2000-06-01,2012-09-25
460,Juniper,0,,460003,,8,2000-06-01,2012-09-25
460,Juniper,0,,460004,,8,2000-06-01,2012-09-25
460,Juniper,0,,460005,,8,2000-06-01,2012-09-25
460,Juniper,0,,460006,,8,2000-06-01,2012-09-25
460,Juniper,0,,460007,,8,2000-06-01,2012-09-25
460,Juniper,0,,460008,,8,2000-06-01,2012-09-25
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
WHERE train_operator_id = 11
  AND train_brand_id IS NOT DISTINCT FROM NULL;

INSERT INTO public.train_vehicle_operator (
    train_vehicle_id,
    train_operator_id,
    train_brand_id,
    dates)
SELECT
    train_vehicle.train_vehicle_id,
    11,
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
