@id("f542b45b-65c8-4e9c-ace8-f9788ed3001b")
@nodeType("SQLWork")
@materializationType("view")
@tag("cost_center", "finance")
@tag("env", "dev")
SELECT
     `R_REGIONKEY` AS `R_REGIONKEY`,
     `R_NAME` AS `R_NAME`,
     `R_COMMENT` AS `R_COMMENT`
FROM {{ ref('SRC', 'region') }} `region`