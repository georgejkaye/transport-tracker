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
47,,7,,47703,The Queen Mother,1,2000-05-01,2004-04-01
47,,7,,47709,The Lord Provost,1,2000-05-01,2004-04-01
47,,7,,47712,Lady Diana Spencer,1,2000-05-01,2004-04-01
47,,7,,47714,,1,2000-05-01,2004-04-01
86,,2,,86214,Sans Pareil,1,1997-01-05,2004-04-01
86,,2,,86215,Joseph Chamberlain,1,1997-01-05,2004-04-01
86,,2,,86217,Halley's Comet,1,1997-01-05,2004-04-01
86,,2,,86218,NHS 50,1,1997-01-05,2004-04-01
86,,2,,86220,The Round Tabler,1,1997-01-05,2004-04-01
86,,2,,86221,Vesta Tilley,1,1997-01-05,2004-04-01
86,,2,,86223,Norwich Union,1,1997-01-05,2004-04-01
86,,2,,86227,Golden Jubilee,1,1997-01-05,2004-04-01
86,,2,,86230,The Duke of Wellington,1,1997-01-05,2004-04-01
86,,2,,86232,Norfolk and Norwich Festival,1,1997-01-05,2004-04-01
86,,2,,86235,Crown Point,1,1997-01-05,2004-04-01
86,,2,,86237,University of East Anglia,1,1997-01-05,2004-04-01
86,,2,,86238,European Community,1,1997-01-05,2004-04-01
86,,2,,86246,Royal Anglian Regiment,1,1997-01-05,2004-04-01
86,,2,,86260,Driver Wallace Oakes GC,1,1997-01-05,2004-04-01
150,Sprinter,2,,150218,,2,1997-01-05,2004-04-01
150,Sprinter,2,,150223,,2,1997-01-05,2004-04-01
150,Sprinter,2,,150225,,2,1997-01-05,2004-04-01
150,Sprinter,2,,150229,,2,1997-01-05,2004-04-01
150,Sprinter,2,,150231,,2,1997-01-05,2004-04-01
150,Sprinter,2,,150235,,2,1997-01-05,2004-04-01
150,Sprinter,2,,150237,,2,1997-01-05,2004-04-01
150,Sprinter,2,,150245,,2,1997-01-05,2004-04-01
150,Sprinter,2,,150255,,2,2001-05-01,2004-04-01
150,Sprinter,2,,150257,,2,2001-05-01,2004-04-01
153,Super Sprinter,0,,153304,,1,1997-01-05,2004-04-01
153,Super Sprinter,0,,153306,,1,1997-01-05,2004-04-01
153,Super Sprinter,0,,153309,,1,1997-01-05,2004-04-01
153,Super Sprinter,0,,153314,,1,1997-01-05,2004-04-01
153,Super Sprinter,0,,153322,,1,1997-01-05,2004-04-01
153,Super Sprinter,0,,153326,,1,1997-01-05,2004-04-01
153,Super Sprinter,0,,153335,,1,1997-01-05,2004-04-01
156,Super Sprinter,0,,156402,,2,2001-05-01,2004-04-01
156,Super Sprinter,0,,156407,,2,2001-05-01,2004-04-01
156,Super Sprinter,0,,156409,,2,2001-05-01,2004-04-01
156,Super Sprinter,0,,156412,,2,2001-05-01,2004-04-01
156,Super Sprinter,0,,156415,,2,2001-05-01,2004-04-01
156,Super Sprinter,0,,156416,,2,2001-05-01,2004-04-01
156,Super Sprinter,0,,156417,,2,2001-05-01,2004-04-01
156,Super Sprinter,0,,156418,,2,2001-05-01,2004-04-01
156,Super Sprinter,0,,156419,,2,2001-05-01,2004-04-01
156,Super Sprinter,0,,156422,,2,2001-05-01,2004-04-01
170,Turbostar,2,,170201,,3,1999-07-01,2004-04-01
170,Turbostar,2,,170202,,3,1999-07-01,2004-04-01
170,Turbostar,2,,170203,,3,1999-07-01,2004-04-01
170,Turbostar,2,,170204,,3,1999-07-01,2004-04-01
170,Turbostar,2,,170205,,3,1999-07-01,2004-04-01
170,Turbostar,2,,170206,,3,1999-07-01,2004-04-01
170,Turbostar,2,,170207,,3,1999-07-01,2004-04-01
170,Turbostar,2,,170208,,3,1999-07-01,2004-04-01
170,Turbostar,2,,170270,,2,2002-05-01,2004-04-01
170,Turbostar,2,,170271,,2,2002-05-01,2004-04-01
170,Turbostar,2,,170272,,2,2002-05-01,2004-04-01
170,Turbostar,2,,170273,,2,2002-05-01,2004-04-01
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
WHERE train_operator_id = 73
  AND train_brand_id IS NOT DISTINCT FROM NULL;

INSERT INTO public.train_vehicle_operator (
    train_vehicle_id,
    train_operator_id,
    train_brand_id,
    dates)
SELECT
    train_vehicle.train_vehicle_id,
    73,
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
