-- 1. Drop legacy tables safely
DROP TABLE IF EXISTS train_operator_stock CASCADE;
DROP TABLE IF EXISTS train_stock_formation CASCADE;

-- 2. Drop legacy foreign key constraint safely
ALTER TABLE train_stock_report
DROP CONSTRAINT IF EXISTS stockreport_stock_class_stock_subclass_fkey;

-- 3. Add normalized foreign key columns safely
ALTER TABLE train_stock_report
ADD COLUMN IF NOT EXISTS train_class_id BIGINT
REFERENCES train_class(train_class_id);

ALTER TABLE train_stock_report
ADD COLUMN IF NOT EXISTS train_subclass_id BIGINT
REFERENCES train_subclass(train_subclass_id);

ALTER TABLE train_stock_report
ADD COLUMN IF NOT EXISTS train_vehicle_id BIGINT
REFERENCES train_vehicle(train_vehicle_id);

-- 4. Backfill IDs only while the legacy columns still exist
DO $$
BEGIN
    IF EXISTS (
        SELECT 1
        FROM information_schema.columns
        WHERE table_schema = current_schema()
          AND table_name = 'train_stock_report'
          AND column_name = 'stock_class'
    ) THEN
        UPDATE train_stock_report tsr
        SET
            train_class_id = COALESCE(
                tsr.train_class_id,
                (
                    SELECT tc.train_class_id
                    FROM train_class tc
                    WHERE tc.class_no = tsr.stock_class
                )
            ),
            train_subclass_id = COALESCE(
                tsr.train_subclass_id,
                (
                    SELECT ts.train_subclass_id
                    FROM train_subclass ts
                    INNER JOIN train_class tc
                        ON ts.train_class_id = tc.train_class_id
                    WHERE ts.subclass_no = tsr.stock_subclass
                      AND tc.class_no = tsr.stock_class
                )
            ),
            train_vehicle_id = COALESCE(
                tsr.train_vehicle_id,
                (
                    SELECT tv.train_vehicle_id
                    FROM train_vehicle tv
                    WHERE tv.vehicle_no = tsr.stock_number
                )
            );
    END IF;
END
$$;

-- 5. Drop legacy columns safely
ALTER TABLE train_stock_report
DROP COLUMN IF EXISTS stock_class CASCADE;

ALTER TABLE train_stock_report
DROP COLUMN IF EXISTS stock_subclass CASCADE;

ALTER TABLE train_stock_report
DROP COLUMN IF EXISTS stock_number CASCADE;

DROP TABLE IF EXISTS train_stock_subclass;
DROP TABLE IF EXISTS train_stock;