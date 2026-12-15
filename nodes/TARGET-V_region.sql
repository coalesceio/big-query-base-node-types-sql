@id("0d76e0a5-022c-4bfb-93d1-5d9a0f0c473c")
@nodeType("SQLView")
@materializationType("view")
@description("view test node")
SELECT
     `R_REGIONKEY` AS `R_REGIONKEY`,
     `R_NAME` AS `R_NAME` @description("name column"),
     `R_COMMENT` AS `R_COMMENT`
FROM {{ ref('SRC', 'region') }} `region`