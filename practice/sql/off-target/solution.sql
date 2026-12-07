WITH ranked_models AS (
    SELECT
        model_id,
        mdl_name,
        DATE(train_at) as train_date,
        accuracy,
        ABS(accuracy - 0.95) as accuracy_gap,
        NTILE(10) OVER (
            ORDER BY
                ABS(accuracy - 0.95) ASC,
                model_id ASC
        ) AS tenth
    FROM ml_models
    WHERE train_at>= '2026-01-01'
      AND train_at< '2026-04-05'
      AND accuracy IS NOT NULL
)
SELECT *
FROM ranked_models;
