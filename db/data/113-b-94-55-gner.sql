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
43,HST,0,,43006,,1,1996-04-28,2007-12-09
43,HST,0,,43007,,1,1996-04-28,2007-12-09
43,HST,0,,43008,Highland Chieftain,1,1996-04-28,2007-12-09
43,HST,0,,43030,,1,1996-04-28,2007-12-09
43,HST,0,,43065,Spirit of Robin Hood,1,1996-04-28,2007-12-09
43,HST,0,,43080,,1,1996-04-28,2007-12-09
43,HST,0,,43084,,1,1996-04-28,2007-12-09
43,HST,0,,43096,Queen Elizabeth The Queen Mother,1,1996-04-28,2000-10-17
43,HST,0,,43099,,1,1996-04-28,2007-12-09
43,HST,0,,43105,,1,1996-04-28,2007-12-09
43,HST,0,,43106,,1,1996-04-28,1999-07-01
43,HST,0,,43107,,1,1996-04-28,2007-12-09
43,HST,0,,43108,,1,1996-04-28,2007-12-09
43,HST,0,,43109,,1,1996-04-28,2007-12-09
43,HST,0,,43110,,1,1996-04-28,2007-12-09
43,HST,0,,43111,,1,1996-04-28,2007-12-09
43,HST,0,,43112,,1,1996-04-28,2007-12-09
43,HST,0,,43113,City of Newcastle upon Tyne,1,1996-04-28,2007-12-09
43,HST,0,,43114,,1,1996-04-28,2007-12-09
43,HST,0,,43115,,1,1996-04-28,2007-12-09
43,HST,0,,43116,,1,1996-04-28,2007-12-09
43,HST,0,,43117,,1,1996-04-28,2007-12-09
43,HST,0,,43118,,1,1996-04-28,2007-12-09
47,,7,,47739,Robin of Templecombe,1,1996-04-28,2004-06-01
47,,7,,47744,Saint Edwin,1,1996-04-28,2004-06-01
47,,7,,47747,Res Publica,1,1996-04-28,2004-06-01
47,,7,,47749,Demelza,1,1996-04-28,2004-06-01
47,,7,,47760,Ribblehead Viaduct,1,1996-04-28,2004-06-01
47,,7,,47771,Heaton Traincare Depot,1,1996-04-28,2004-06-01
47,,7,,47773,The Queen Mother,1,1996-04-28,2004-06-01
47,,7,,47785,Fiona Castle,1,1996-04-28,2004-06-01
47,,7,,47786,Roy Castle,1,1996-04-28,2004-06-01
47,,7,,47787,Windsor Castle,1,1996-04-28,2004-06-01
47,,7,,47790,Galloway Princess,1,1996-04-28,2004-06-01
47,,7,,47791,Venice Simplon Orient-Express,1,1996-04-28,2004-06-01
47,,7,,47798,Prince William,1,1996-04-28,2004-06-01
47,,7,,47799,Prince Henry,1,1996-04-28,2004-06-01
91,InterCity 225,0,,91001,Swallow,1,1996-04-28,2007-12-09
91,InterCity 225,0,,91002,Durham Cathedral,1,1996-04-28,2007-12-09
91,InterCity 225,0,,91003,City of Leeds,1,1996-04-28,2007-12-09
91,InterCity 225,0,,91004,Grantham,1,1996-04-28,2007-12-09
91,InterCity 225,0,,91005,The Samaritans,1,1996-04-28,2007-12-09
91,InterCity 225,0,,91006,Archangel,1,1996-04-28,2007-12-09
91,InterCity 225,0,,91007,Skyflier,1,1996-04-28,2007-12-09
91,InterCity 225,0,,91008,City of London,1,1996-04-28,2007-12-09
91,InterCity 225,0,,91009,Saint Nicholas,1,1996-04-28,2007-12-09
91,InterCity 225,0,,91010,Northern Rock,1,1996-04-28,2007-12-09
91,InterCity 225,0,,91011,Terence Cuneo,1,1996-04-28,2007-12-09
91,InterCity 225,0,,91012,County of North Yorkshire,1,1996-04-28,2007-12-09
91,InterCity 225,0,,91013,County of Lincolnshire,1,1996-04-28,2007-12-09
91,InterCity 225,0,,91014,Northern Electric,1,1996-04-28,2007-12-09
91,InterCity 225,0,,91015,Holyrood,1,1996-04-28,2007-12-09
91,InterCity 225,0,,91016,Robert Louis Stevenson,1,1996-04-28,2007-12-09
91,InterCity 225,0,,91017,Commonwealth Institute,1,1996-04-28,2007-12-09
91,InterCity 225,0,,91018,Bradford Film Festival,1,1996-04-28,2007-12-09
91,InterCity 225,0,,91019,Scottish Enterprise,1,1996-04-28,2007-12-09
91,InterCity 225,0,,91020,York Minster,1,1996-04-28,2007-12-09
91,InterCity 225,0,,91021,Archbishop Thomas Cranmer,1,1996-04-28,2007-12-09
91,InterCity 225,0,,91022,Double O Seven,1,1996-04-28,2007-12-09
91,InterCity 225,0,,91023,City of Durham,1,1996-04-28,2007-12-09
91,InterCity 225,0,,91024,Saint Aidan,1,1996-04-28,2007-12-09
91,InterCity 225,0,,91025,Berwick-upon-Tweed,1,1996-04-28,2007-12-09
91,InterCity 225,0,,91026,Voice of the North,1,1996-04-28,2007-12-09
91,InterCity 225,0,,91027,Scottish Enterprise,1,1996-04-28,2007-12-09
91,InterCity 225,0,,91028,Guide Dog,1,1996-04-28,2007-12-09
91,InterCity 225,0,,91029,Queen Elizabeth II,1,1996-04-28,2007-12-09
91,InterCity 225,0,,91030,Palace of Holyroodhouse,1,1996-04-28,2007-12-09
91,InterCity 225,0,,91031,Sir Henry Royce,1,1996-04-28,2007-12-09
373,e300,3,,373301,,8,2000-05-22,2005-12-10
373,e300,3,,373302,,8,2000-05-22,2005-12-10
373,e300,3,,373303,,8,2000-05-22,2005-12-10
373,e300,3,,373304,,8,2000-05-22,2005-12-10
373,e300,3,,373305,,8,2000-05-22,2005-12-10
373,e300,3,,373306,,8,2000-05-22,2005-12-10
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
WHERE train_operator_id = 55
  AND train_brand_id IS NOT DISTINCT FROM NULL;

INSERT INTO public.train_vehicle_operator (
    train_vehicle_id,
    train_operator_id,
    train_brand_id,
    dates)
SELECT
    train_vehicle.train_vehicle_id,
    55,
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
