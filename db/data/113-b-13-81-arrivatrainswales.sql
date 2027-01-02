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
37,,4,,37405,,1,2003-12-07,2006-05-01
37,,4,,37407,,1,2003-12-07,2006-05-01
37,,4,,37408,,1,2003-12-07,2006-05-01
37,,4,,37411,,1,2003-12-07,2006-05-01
37,,4,,37419,,1,2003-12-07,2004-05-22
57,Bodysnatcher,3,,57313,,1,2008-12-15,2012-03-01
57,Bodysnatcher,3,,57314,,1,2008-12-15,2012-03-01
57,Bodysnatcher,3,,57315,,1,2008-12-15,2012-03-01
57,Bodysnatcher,3,,57316,,1,2008-12-15,2012-03-01
67,,0,,67001,,1,2016-06-01,2018-10-14
67,,0,,67002,,1,2016-06-01,2018-10-14
67,,0,,67003,,1,2016-06-01,2018-10-14
67,,0,,67013,,1,2012-03-01,2018-10-14
67,,0,,67014,,1,2012-03-01,2018-10-14
67,,0,,67015,,1,2012-03-01,2018-10-14
121,Bubble Car,0,,121020,,1,2017-05-20,2018-10-14
121,Bubble Car,0,,121032,,1,2003-12-07,2013-05-01
142,Pacer,0,,142002,,2,2003-12-07,2018-10-14
142,Pacer,0,,142006,,2,2003-12-07,2018-10-14
142,Pacer,0,,142010,,2,2003-12-07,2018-10-14
142,Pacer,0,,142069,,2,2003-12-07,2018-10-14
142,Pacer,0,,142072,,2,2003-12-07,2018-10-14
142,Pacer,0,,142073,,2,2003-12-07,2018-10-14
142,Pacer,0,,142074,,2,2003-12-07,2018-10-14
142,Pacer,0,,142075,,2,2003-12-07,2018-10-14
142,Pacer,0,,142076,,2,2003-12-07,2018-10-14
142,Pacer,0,,142077,,2,2003-12-07,2018-10-14
142,Pacer,0,,142080,,2,2003-12-07,2018-10-14
142,Pacer,0,,142081,,2,2003-12-07,2018-10-14
142,Pacer,0,,142082,,2,2003-12-07,2018-10-14
142,Pacer,0,,142083,,2,2003-12-07,2018-10-14
142,Pacer,0,,142085,,2,2003-12-07,2018-10-14
143,Pacer,0,,143601,,2,2003-12-07,2018-10-14
143,Pacer,0,,143602,,2,2003-12-07,2018-10-14
143,Pacer,0,,143604,,2,2003-12-07,2018-10-14
143,Pacer,0,,143605,,2,2003-12-07,2018-10-14
143,Pacer,0,,143606,,2,2003-12-07,2018-10-14
143,Pacer,0,,143607,,2,2003-12-07,2018-10-14
143,Pacer,0,,143608,,2,2003-12-07,2018-10-14
143,Pacer,0,,143609,,2,2003-12-07,2018-10-14
143,Pacer,0,,143610,,2,2003-12-07,2018-10-14
143,Pacer,0,,143614,,2,2003-12-07,2018-10-14
143,Pacer,0,,143615,,2,2006-04-01,2018-10-14
143,Pacer,0,,143616,,2,2006-04-01,2018-10-14
143,Pacer,0,,143622,,2,2006-04-01,2018-10-14
143,Pacer,0,,143623,,2,2006-04-01,2018-10-14
143,Pacer,0,,143624,,2,2006-04-01,2018-10-14
143,Pacer,0,,143625,,2,2006-04-01,2018-10-14
150,Sprinter,2,,150208,,2,2003-12-07,2018-10-14
150,Sprinter,2,,150213,,2,2003-12-07,2018-10-14
150,Sprinter,2,,150217,,2,2003-12-07,2018-10-14
150,Sprinter,2,,150227,,2,2003-12-07,2018-10-14
150,Sprinter,2,,150230,,2,2003-12-07,2018-10-14
150,Sprinter,2,,150236,,2,2003-12-07,2018-10-14
150,Sprinter,2,,150240,,2,2018-05-01,2018-10-14
150,Sprinter,2,,150242,,2,2018-05-01,2018-10-14
150,Sprinter,2,,150250,,2,2003-12-07,2018-10-14
150,Sprinter,2,,150251,,2,2003-12-07,2018-10-14
150,Sprinter,2,,150252,,2,2003-12-07,2018-10-14
150,Sprinter,2,,150253,,2,2003-12-07,2018-10-14
150,Sprinter,2,,150254,,2,2003-12-07,2018-10-14
150,Sprinter,2,,150256,,2,2003-12-07,2018-10-14
150,Sprinter,2,,150258,,2,2003-12-07,2018-10-14
150,Sprinter,2,,150259,,2,2003-12-07,2018-10-14
150,Sprinter,2,,150260,,2,2003-12-07,2018-10-14
150,Sprinter,2,,150262,,2,2003-12-07,2018-10-14
150,Sprinter,2,,150264,,2,2003-12-07,2018-10-14
150,Sprinter,2,,150267,,2,2018-05-01,2018-10-14
150,Sprinter,2,,150278,,2,2003-12-07,2018-10-14
150,Sprinter,2,,150279,,2,2003-12-07,2018-10-14
150,Sprinter,2,,150280,,2,2003-12-07,2018-10-14
150,Sprinter,2,,150281,,2,2003-12-07,2018-10-14
150,Sprinter,2,,150282,,2,2003-12-07,2018-10-14
150,Sprinter,2,,150283,,2,2003-12-07,2018-10-14
150,Sprinter,2,,150284,,2,2003-12-07,2018-10-14
150,Sprinter,2,,150285,,2,2003-12-07,2018-10-14
153,Super Sprinter,0,,153303,,1,2003-12-07,2018-10-14
153,Super Sprinter,0,,153312,,1,2003-12-07,2018-10-14
153,Super Sprinter,0,,153320,,1,2003-12-07,2018-10-14
153,Super Sprinter,0,,153323,,1,2003-12-07,2018-10-14
153,Super Sprinter,0,,153327,,1,2003-12-07,2018-10-14
153,Super Sprinter,0,,153353,,1,2003-12-07,2018-10-14
153,Super Sprinter,0,,153362,,1,2003-12-07,2018-10-14
153,Super Sprinter,0,,153367,,1,2003-12-07,2018-10-14
158,Express Sprinter,0,,158818,,2,2003-12-07,2018-10-14
158,Express Sprinter,0,,158819,,2,2003-12-07,2018-10-14
158,Express Sprinter,0,,158820,,2,2003-12-07,2018-10-14
158,Express Sprinter,0,,158821,,2,2003-12-07,2018-10-14
158,Express Sprinter,0,,158822,,2,2003-12-07,2018-10-14
158,Express Sprinter,0,,158823,,2,2003-12-07,2018-10-14
158,Express Sprinter,0,,158824,,2,2003-12-07,2018-10-14
158,Express Sprinter,0,,158825,,2,2003-12-07,2018-10-14
158,Express Sprinter,0,,158826,,2,2003-12-07,2018-10-14
158,Express Sprinter,0,,158827,,2,2003-12-07,2018-10-14
158,Express Sprinter,0,,158828,,2,2003-12-07,2018-10-14
158,Express Sprinter,0,,158829,,2,2003-12-07,2018-10-14
158,Express Sprinter,0,,158830,,2,2003-12-07,2018-10-14
158,Express Sprinter,0,,158831,,2,2003-12-07,2018-10-14
158,Express Sprinter,0,,158832,,2,2003-12-07,2018-10-14
158,Express Sprinter,0,,158833,,2,2003-12-07,2018-10-14
158,Express Sprinter,0,,158834,,2,2003-12-07,2018-10-14
158,Express Sprinter,0,,158835,,2,2003-12-07,2018-10-14
158,Express Sprinter,0,,158836,,2,2003-12-07,2018-10-14
158,Express Sprinter,0,,158837,,2,2003-12-07,2018-10-14
158,Express Sprinter,0,,158838,,2,2003-12-07,2018-10-14
158,Express Sprinter,0,,158839,,2,2003-12-07,2018-10-14
158,Express Sprinter,0,,158840,,2,2003-12-07,2018-10-14
158,Express Sprinter,0,,158841,,2,2003-12-07,2018-10-14
175,Coradia,0,,175001,,2,2006-12-01,2018-10-14
175,Coradia,0,,175002,,2,2006-12-01,2018-10-14
175,Coradia,0,,175003,,2,2006-12-01,2018-10-14
175,Coradia,0,,175004,,2,2006-12-01,2018-10-14
175,Coradia,0,,175005,,2,2006-12-01,2018-10-14
175,Coradia,0,,175006,,2,2006-12-01,2018-10-14
175,Coradia,0,,175007,,2,2006-12-01,2018-10-14
175,Coradia,0,,175008,,2,2006-12-01,2018-10-14
175,Coradia,0,,175009,,2,2003-12-07,2018-10-14
175,Coradia,0,,175010,,2,2003-12-07,2018-10-14
175,Coradia,0,,175011,,2,2003-12-07,2018-10-14
175,Coradia,1,,175101,,3,2006-12-01,2018-10-14
175,Coradia,1,,175102,,3,2006-12-01,2018-10-14
175,Coradia,1,,175103,,3,2006-12-01,2018-10-14
175,Coradia,1,,175104,,3,2003-12-07,2018-10-14
175,Coradia,1,,175105,,3,2003-12-07,2018-10-14
175,Coradia,1,,175106,,3,2003-12-07,2018-10-14
175,Coradia,1,,175107,,3,2003-12-07,2018-10-14
175,Coradia,1,,175108,,3,2003-12-07,2018-10-14
175,Coradia,1,,175109,,3,2003-12-07,2018-10-14
175,Coradia,1,,175110,,3,2003-12-07,2018-10-14
175,Coradia,1,,175111,,3,2003-12-07,2018-10-14
175,Coradia,1,,175112,,3,2003-12-07,2018-10-14
175,Coradia,1,,175113,,3,2003-12-07,2018-10-14
175,Coradia,1,,175114,,3,2003-12-07,2018-10-14
175,Coradia,1,,175115,,3,2003-12-07,2018-10-14
175,Coradia,1,,175116,,3,2003-12-07,2018-10-14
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
WHERE train_operator_id = 81
  AND train_brand_id IS NOT DISTINCT FROM NULL;

INSERT INTO public.train_vehicle_operator (
    train_vehicle_id,
    train_operator_id,
    train_brand_id,
    dates)
SELECT
    train_vehicle.train_vehicle_id,
    81,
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
