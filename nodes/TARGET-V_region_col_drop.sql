@id("345de960-5352-44c0-9189-4440f592e158")
@nodeType("SQLView")
@materializationType("view")
SELECT
     `R_REGIONKEY` AS `R_REGIONKEY`,
     `R_NAME` AS `R_NAME`
FROM {{ ref('SRC', 'region') }} `region`