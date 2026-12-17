@id("069a457e-a21f-4bbb-a731-b8a6b6991cbe")
@nodeType("SQLView")
@materializationType("view")
@tag("cost_center", "finance")
@tag("env", "dev")
SELECT
     `R_REGIONKEY` AS `R_REGIONKEY`,
     `R_NAME` AS `R_NAME`,
     `R_COMMENT` AS `R_COMMENT`
FROM {{ ref('SRC', 'region') }} `region`