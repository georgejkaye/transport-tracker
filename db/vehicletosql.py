import os
import sys
from os.path import isfile, join
from pathlib import Path


def _remove_previous_sql_files(output_folder: Path) -> None:
    for candidate_file_to_remove in os.listdir(output_folder):
        if script_prefix in candidate_file_to_remove:
            full_path_to_remove = join(output_folder, candidate_file_to_remove)
            print(f"Removing {full_path_to_remove}...")
            os.remove(full_path_to_remove)


def _wrap_in_sql(csv_string: str, operator_id: str, brand_id: str) -> str:
    return """BEGIN;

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
{csv_string}
\\.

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
WHERE train_operator_id = {operator_id}
  AND train_brand_id IS NOT DISTINCT FROM {brand_id};

INSERT INTO public.train_vehicle_operator (
    train_vehicle_id,
    train_operator_id,
    train_brand_id,
    dates)
SELECT
    train_vehicle.train_vehicle_id,
    {operator_id},
    {brand_id},
    daterange(
        staging_fleet.start_date,
        staging_fleet.end_date,
        '[)'
    )
FROM staging_fleet
INNER JOIN train_vehicle
ON train_vehicle.vehicle_no = staging_fleet.vehicle_no;

COMMIT;
""".format(csv_string=csv_string, operator_id=operator_id, brand_id=brand_id)


def _generate_sql_for_csv(i: int, full_path: Path) -> None:
    print(f"Processing {full_path}...")

    file_name = full_path.name.split(".")[0]
    file_parts = file_name.split("-")
    if len(file_parts) == 2:
        operator_id = file_parts[0]
        brand_id = "NULL"
        script_name = file_parts[1]
    elif len(file_parts) == 3:
        operator_id = file_parts[0]
        brand_id = file_parts[1]
        script_name = file_parts[2]
    else:
        print(f"Could not parse {candidate_file_to_remove}, skipping..")
        return

    with open(full_path, encoding="utf-8") as f:
        next(f, None)
        csv_string = "\n".join(
            line for line in f.read().splitlines() if line.strip()
        )

    output_string = _wrap_in_sql(csv_string, operator_id, brand_id)

    output_file_name = f"{script_prefix}-{i:03d}-{script_name}.sql"
    full_output_path = join(output_folder, output_file_name)

    print(f"Writing to {full_output_path}...")

    with open(full_output_path, "w") as f:
        f.write(output_string)


def _write_new_sql_files(input_folder: Path) -> None:
    for i, csv_file in enumerate(os.listdir(input_folder)):
        full_csv_path = Path(input_folder) / csv_file

        if not isfile(full_csv_path):
            print(f"Skipping {full_csv_path}, is directory")
        else:
            _generate_sql_for_csv(i, full_csv_path)


if __name__ == "__main__":
    input_folder = Path(sys.argv[1])
    output_folder = Path(sys.argv[2])
    script_prefix = sys.argv[3]

    _remove_previous_sql_files(output_folder)
    _write_new_sql_files(input_folder)
