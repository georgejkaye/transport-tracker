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
43,HST,0,,43002,Top of the Pops,1,1996-02-04,1998-12-01
43,HST,0,,43003,Isambard Kingdom Brunel,1,1996-02-04,1998-12-01
43,HST,0,,43004,Caerphilly Castle,1,1996-02-04,1998-12-01
43,HST,0,,43005,St Michael's Mount,1,1996-02-04,1998-12-01
43,HST,0,,43009,Nunney Castle,1,1996-02-04,1998-12-01
43,HST,0,,43010,Windsor Castle,1,1996-02-04,1998-12-01
43,HST,0,,43011,,1,1996-02-04,1998-12-01
43,HST,0,,43012,,1,1996-02-04,1998-12-01
43,HST,0,,43015,,1,1996-02-04,1998-12-01
43,HST,0,,43016,Powderham Castle,1,1996-02-04,1998-12-01
43,HST,0,,43017,,1,1996-02-04,1998-12-01
43,HST,0,,43018,,1,1996-02-04,1998-12-01
43,HST,0,,43019,,1,1996-02-04,1998-12-01
43,HST,0,,43020,,1,1996-02-04,1998-12-01
43,HST,0,,43021,David Weston,1,1996-02-04,1998-12-01
43,HST,0,,43022,Nether Stowey Castle,1,1996-02-04,1998-12-01
43,HST,0,,43023,,1,1996-02-04,1998-12-01
43,HST,0,,43024,,1,1996-02-04,1998-12-01
43,HST,0,,43025,Exeter,1,1996-02-04,1998-12-01
43,HST,0,,43026,City of Westminster,1,1996-02-04,1998-12-01
43,HST,0,,43027,Westminster Abbey,1,1996-02-04,1998-12-01
43,HST,0,,43028,,1,1996-02-04,1998-12-01
43,HST,0,,43029,Caldicot Castle,1,1996-02-04,1998-12-01
43,HST,0,,43031,,1,1996-02-04,1998-12-01
43,HST,0,,43032,,1,1996-02-04,1998-12-01
43,HST,0,,43033,Driver Brian Cooper 15 June 1947 - 5 October 1999,1,1996-02-04,1998-12-01
43,HST,0,,43034,The Black Death,1,1996-02-04,1998-12-01
43,HST,0,,43035,,1,1996-02-04,1998-12-01
43,HST,0,,43036,,1,1996-02-04,1998-12-01
43,HST,0,,43037,Penrice Castle,1,1996-02-04,1998-12-01
43,HST,0,,43038,,1,1996-02-04,1998-12-01
43,HST,0,,43039,,1,1996-02-04,1998-12-01
43,HST,0,,43040,Berry Pomeroy Castle,1,1996-02-04,1998-12-01
43,HST,0,,43041,,1,1996-02-04,1998-12-01
43,HST,0,,43042,,1,1996-02-04,1998-12-01
43,HST,0,,43053,,1,1996-02-04,1998-12-01
43,HST,0,,43063,,1,1996-02-04,1998-12-01
43,HST,0,,43069,,1,1996-02-04,1998-12-01
43,HST,0,,43070,,1,1996-02-04,1998-12-01
43,HST,0,,43071,,1,1996-02-04,1998-12-01
43,HST,0,,43079,,1,1996-02-04,1998-12-01
43,HST,0,,43087,,1,1996-02-04,1998-12-01
43,HST,0,,43091,,1,1996-02-04,1998-12-01
43,HST,0,,43124,,1,1996-02-04,1998-12-01
43,HST,0,,43125,,1,1996-02-04,1998-12-01
43,HST,0,,43126,City of Bristol,1,1996-02-04,1998-12-01
43,HST,0,,43127,,1,1996-02-04,1998-12-01
43,HST,0,,43128,,1,1996-02-04,1998-12-01
43,HST,0,,43129,,1,1996-02-04,1998-12-01
43,HST,0,,43130,City of Cardiff,1,1996-02-04,1998-12-01
43,HST,0,,43131,,1,1996-02-04,1998-12-01
43,HST,0,,43132,,1,1996-02-04,1998-12-01
43,HST,0,,43133,,1,1996-02-04,1998-12-01
43,HST,0,,43134,,1,1996-02-04,1998-12-01
43,HST,0,,43135,,1,1996-02-04,1998-12-01
43,HST,0,,43136,,1,1996-02-04,1998-12-01
43,HST,0,,43137,,1,1996-02-04,1998-12-01
43,HST,0,,43138,,1,1996-02-04,1998-12-01
43,HST,0,,43139,Driver Stan Martin 25 June 1950 - 5 October 1999,1,1996-02-04,1998-12-01
43,HST,0,,43140,Landore,1,1996-02-04,1998-12-01
43,HST,0,,43141,,1,1996-02-04,1998-12-01
43,HST,0,,43142,Bristol Evening Post,1,1996-02-04,1998-12-01
43,HST,0,,43143,,1,1996-02-04,1998-12-01
43,HST,0,,43144,,1,1996-02-04,1998-12-01
43,HST,0,,43145,,1,1996-02-04,1998-12-01
43,HST,0,,43146,,1,1996-02-04,1998-12-01
43,HST,0,,43147,,1,1996-02-04,1998-12-01
43,HST,0,,43148,,1,1996-02-04,1998-12-01
43,HST,0,,43149,,1,1996-02-04,1998-12-01
43,HST,0,,43150,,1,1996-02-04,1998-12-01
43,HST,0,,43151,Rio Tinto Zinc,1,1996-02-04,1998-12-01
43,HST,0,,43152,St Peter's School,1,1996-02-04,1998-12-01
43,HST,0,,43163,,1,1996-02-04,1998-12-01
43,HST,0,,43164,,1,1996-02-04,1998-12-01
43,HST,0,,43165,,1,1996-02-04,1998-12-01
43,HST,0,,43166,,1,1996-02-04,1998-12-01
43,HST,0,,43167,,1,1996-02-04,1998-12-01
43,HST,0,,43168,,1,1996-02-04,1998-12-01
43,HST,0,,43169,,1,1996-02-04,1998-12-01
43,HST,0,,43170,,1,1996-02-04,1998-12-01
43,HST,0,,43171,,1,1996-02-04,1998-12-01
43,HST,0,,43172,Harry Patch,1,1996-02-04,1998-12-01
43,HST,0,,43174,,1,1996-02-04,1998-12-01
43,HST,0,,43185,Great Western,1,1996-02-04,1998-12-01
47,,8,,47811,,1,1996-02-04,1998-12-01
47,,8,,47813,Johnathan Jones,1,1996-02-04,1998-12-01
47,,8,,47815,Abertawe Landore,1,1996-02-04,1998-12-01
47,,8,,47816,Bristol Bath Road Quality Approved,1,1996-02-04,1998-12-01
47,,8,,47830,Beeching's Legacy,1,1996-02-04,1998-12-01
47,,8,,47832,Tamar,1,1996-02-04,1998-12-01
47,,8,,47846,Thor,1,1996-02-04,1998-12-01
47,,8,,47848,Titan,1,1996-02-04,1998-12-01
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
WHERE train_operator_id = 103
  AND train_brand_id IS NOT DISTINCT FROM NULL;

INSERT INTO public.train_vehicle_operator (
    train_vehicle_id,
    train_operator_id,
    train_brand_id,
    dates)
SELECT
    train_vehicle.train_vehicle_id,
    103,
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
