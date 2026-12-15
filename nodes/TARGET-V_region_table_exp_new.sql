@id("6479dd5e-f0ae-46df-995e-0850f5911c22")
@nodeType("SQLView")
@materializationType("view")
@tableExpiration("2026-12-30")
SELECT
     `R_REGIONKEY` AS `R_REGIONKEY`,
     `R_NAME` AS `R_NAME`,
     `R_COMMENT` AS `R_COMMENT`
FROM {{ ref('SRC', 'region') }} `region`