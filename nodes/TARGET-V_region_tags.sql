@id("13614711-f662-4d8a-b895-b8a1cc58a5c4")
@nodeType("SQLView")
@materializationType("view")
@tag("env", "prod")
SELECT
     `R_REGIONKEY` AS `R_REGIONKEY`,
     `R_NAME` AS `R_NAME`,
     `R_COMMENT` AS `R_COMMENT`
FROM {{ ref('SRC', 'region') }} `region`