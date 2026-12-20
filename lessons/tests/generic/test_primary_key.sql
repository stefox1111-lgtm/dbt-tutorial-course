{% test primary_key(model, column_name) %}

WITH validation AS (
    SELECT {{column_name}} AS primary_key,
    count(1) as occurrences

    FROM {{ model }}
    GROUP BY 1
)

SELECT * 

FROM validation
WHERE primary_key is NULL 
   OR occurrences > 1

{% endtest %}