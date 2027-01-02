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
158,Express Sprinter,0,,158752,,2,2004-02-01,2007-05-01
158,Express Sprinter,0,,158753,,2,2004-02-01,2007-05-01
158,Express Sprinter,0,,158754,,2,2004-02-01,2007-05-01
158,Express Sprinter,0,,158755,,2,2004-02-01,2007-05-01
158,Express Sprinter,0,,158756,,2,2004-02-01,2007-05-01
158,Express Sprinter,0,,158757,,2,2004-02-01,2007-05-01
158,Express Sprinter,0,,158758,,2,2004-02-01,2007-05-01
158,Express Sprinter,0,,158759,,2,2004-02-01,2007-05-01
158,Express Sprinter,0,,158760,,2,2004-02-01,2006-04-01
158,Express Sprinter,0,,158761,,2,2004-02-01,2007-05-01
158,Express Sprinter,0,,158762,,2,2004-02-01,2006-04-01
158,Express Sprinter,0,,158763,,2,2004-02-01,2006-04-01
158,Express Sprinter,0,,158764,,2,2004-02-01,2006-04-01
158,Express Sprinter,0,,158765,,2,2004-02-01,2006-04-01
158,Express Sprinter,0,,158766,,2,2004-02-01,2006-04-01
158,Express Sprinter,0,,158767,,2,2004-02-01,2006-04-01
158,Express Sprinter,0,,158768,,2,2004-02-01,2006-04-01
158,Express Sprinter,0,,158769,,2,2004-02-01,2006-04-01
158,Express Sprinter,0,,158770,,2,2004-02-01,2007-05-01
158,Express Sprinter,0,,158771,,2,2004-02-01,2007-05-01
158,Express Sprinter,0,,158772,,2,2004-02-01,2007-05-01
158,Express Sprinter,0,,158773,,2,2004-02-01,2007-05-01
158,Express Sprinter,0,,158774,,2,2004-02-01,2007-05-01
158,Express Sprinter,0,,158775,,2,2004-02-01,2007-05-01
158,Express Sprinter,0,,158776,,2,2004-02-01,2007-05-01
158,Express Sprinter,0,,158777,,2,2004-02-01,2007-05-01
158,Express Sprinter,0,,158778,,2,2004-02-01,2007-05-01
158,Express Sprinter,0,,158779,,2,2004-02-01,2007-05-01
158,Express Sprinter,0,,158780,,2,2004-02-01,2007-05-01
158,Express Sprinter,0,,158781,,2,2004-02-01,2007-05-01
158,Express Sprinter,0,,158794,,2,2004-02-01,2007-05-01
158,Express Sprinter,0,,158795,,2,2004-02-01,2007-05-01
158,Express Sprinter,0,,158796,,2,2004-02-01,2007-05-01
158,Express Sprinter,0,,158797,,2,2004-02-01,2007-05-01
158,Express Sprinter,0,,158798,,2,2004-02-01,2006-04-01
158,Express Sprinter,0,,158799,,2,2004-02-01,2007-05-01
158,Express Sprinter,0,,158800,,2,2004-02-01,2007-05-01
158,Express Sprinter,0,,158801,,2,2004-02-01,2007-05-01
158,Express Sprinter,0,,158802,,2,2004-02-01,2007-05-01
158,Express Sprinter,0,,158803,,2,2004-02-01,2007-05-01
158,Express Sprinter,0,,158804,,2,2004-02-01,2007-05-01
158,Express Sprinter,0,,158805,,2,2004-02-01,2007-05-01
158,Express Sprinter,0,,158806,,2,2004-02-01,2007-05-01
158,Express Sprinter,0,,158807,,2,2004-02-01,2007-05-01
158,Express Sprinter,0,,158808,,2,2004-02-01,2007-05-01
158,Express Sprinter,0,,158809,,2,2004-02-01,2007-05-01
158,Express Sprinter,0,,158810,,2,2004-02-01,2007-05-01
158,Express Sprinter,0,,158811,,2,2004-02-01,2007-05-01
158,Express Sprinter,0,,158812,,2,2004-02-01,2007-05-01
158,Express Sprinter,0,,158813,,2,2004-02-01,2007-05-01
158,Express Sprinter,0,,158814,,2,2004-02-01,2007-05-01
170,Turbostar,3,,170301,,2,2006-12-01,2015-05-01
170,Turbostar,3,,170302,,2,2006-12-01,2015-05-01
170,Turbostar,3,,170303,,2,2006-12-01,2015-05-01
170,Turbostar,3,,170304,,2,2006-12-01,2015-05-01
170,Turbostar,3,,170305,,2,2006-12-01,2015-05-01
170,Turbostar,3,,170306,,2,2006-12-01,2015-05-01
170,Turbostar,3,,170307,,2,2006-12-01,2015-05-01
170,Turbostar,3,,170308,,2,2006-12-01,2015-05-01
170,Turbostar,3,,170309,,2,2006-12-01,2015-05-01
175,Coradia,0,,175001,,2,2004-02-01,2006-12-01
175,Coradia,0,,175002,,2,2004-02-01,2006-12-01
175,Coradia,0,,175003,,2,2004-02-01,2006-12-01
175,Coradia,0,,175004,,2,2004-02-01,2006-12-01
175,Coradia,0,,175005,,2,2004-02-01,2006-12-01
175,Coradia,0,,175006,,2,2004-02-01,2006-12-01
175,Coradia,0,,175007,,2,2004-02-01,2006-12-01
175,Coradia,0,,175008,,2,2004-02-01,2006-12-01
175,Coradia,1,,175101,,3,2004-02-01,2006-12-01
175,Coradia,1,,175102,,3,2004-02-01,2006-12-01
175,Coradia,1,,175103,,3,2004-02-01,2006-12-01
185,Desiro,1,,185101,,3,2006-03-01,2016-04-01
185,Desiro,1,,185102,,3,2006-03-01,2016-04-01
185,Desiro,1,,185103,,3,2006-03-01,2016-04-01
185,Desiro,1,,185104,,3,2006-03-01,2016-04-01
185,Desiro,1,,185105,,3,2006-03-01,2016-04-01
185,Desiro,1,,185106,,3,2006-03-01,2016-04-01
185,Desiro,1,,185107,,3,2006-03-01,2016-04-01
185,Desiro,1,,185108,,3,2006-03-01,2016-04-01
185,Desiro,1,,185109,,3,2006-03-01,2016-04-01
185,Desiro,1,,185110,,3,2006-03-01,2016-04-01
185,Desiro,1,,185111,,3,2006-03-01,2016-04-01
185,Desiro,1,,185112,,3,2006-03-01,2016-04-01
185,Desiro,1,,185113,,3,2006-03-01,2016-04-01
185,Desiro,1,,185114,,3,2006-03-01,2016-04-01
185,Desiro,1,,185115,,3,2006-03-01,2016-04-01
185,Desiro,1,,185116,,3,2006-03-01,2016-04-01
185,Desiro,1,,185117,,3,2006-03-01,2016-04-01
185,Desiro,1,,185118,,3,2006-03-01,2016-04-01
185,Desiro,1,,185119,,3,2006-03-01,2016-04-01
185,Desiro,1,,185120,,3,2006-03-01,2016-04-01
185,Desiro,1,,185121,,3,2006-03-01,2016-04-01
185,Desiro,1,,185122,,3,2006-03-01,2016-04-01
185,Desiro,1,,185123,,3,2006-03-01,2016-04-01
185,Desiro,1,,185124,,3,2006-03-01,2016-04-01
185,Desiro,1,,185125,,3,2006-03-01,2016-04-01
185,Desiro,1,,185126,,3,2006-03-01,2016-04-01
185,Desiro,1,,185127,,3,2006-03-01,2016-04-01
185,Desiro,1,,185128,,3,2006-03-01,2016-04-01
185,Desiro,1,,185129,,3,2006-03-01,2016-04-01
185,Desiro,1,,185130,,3,2006-03-01,2016-04-01
185,Desiro,1,,185131,,3,2006-03-01,2016-04-01
185,Desiro,1,,185132,,3,2006-03-01,2016-04-01
185,Desiro,1,,185133,,3,2006-03-01,2016-04-01
185,Desiro,1,,185134,,3,2006-03-01,2016-04-01
185,Desiro,1,,185135,,3,2006-03-01,2016-04-01
185,Desiro,1,,185136,,3,2006-03-01,2016-04-01
185,Desiro,1,,185137,,3,2006-03-01,2016-04-01
185,Desiro,1,,185138,,3,2006-03-01,2016-04-01
185,Desiro,1,,185139,,3,2006-03-01,2016-04-01
185,Desiro,1,,185140,,3,2006-03-01,2016-04-01
185,Desiro,1,,185141,,3,2006-03-01,2016-04-01
185,Desiro,1,,185142,,3,2006-03-01,2016-04-01
185,Desiro,1,,185143,,3,2006-03-01,2016-04-01
185,Desiro,1,,185144,,3,2006-03-01,2016-04-01
185,Desiro,1,,185145,,3,2006-03-01,2016-04-01
185,Desiro,1,,185146,,3,2006-03-01,2016-04-01
185,Desiro,1,,185147,,3,2006-03-01,2016-04-01
185,Desiro,1,,185148,,3,2006-03-01,2016-04-01
185,Desiro,1,,185149,,3,2006-03-01,2016-04-01
185,Desiro,1,,185150,,3,2006-03-01,2016-04-01
185,Desiro,1,,185151,,3,2006-03-01,2016-04-01
350,Desiro,4,,350401,,4,2013-12-30,2016-04-01
350,Desiro,4,,350402,,4,2013-12-30,2016-04-01
350,Desiro,4,,350403,,4,2013-12-30,2016-04-01
350,Desiro,4,,350404,,4,2013-12-30,2016-04-01
350,Desiro,4,,350405,,4,2013-12-30,2016-04-01
350,Desiro,4,,350406,,4,2013-12-30,2016-04-01
350,Desiro,4,,350407,,4,2013-12-30,2016-04-01
350,Desiro,4,,350408,,4,2013-12-30,2016-04-01
350,Desiro,4,,350409,,4,2013-12-30,2016-04-01
350,Desiro,4,,350410,,4,2013-12-30,2016-04-01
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
WHERE train_operator_id = 84
  AND train_brand_id IS NOT DISTINCT FROM NULL;

INSERT INTO public.train_vehicle_operator (
    train_vehicle_id,
    train_operator_id,
    train_brand_id,
    dates)
SELECT
    train_vehicle.train_vehicle_id,
    84,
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
