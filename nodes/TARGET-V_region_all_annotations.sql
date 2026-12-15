@id("fd97015d-0cf0-410e-886a-e3e179bf9ee6")
@nodeType("SQLView")
@materializationType("view")
@description("view node with all annotations")
@tableExpiration("2026-12-31")
@tag("env", "dev")
@disableTests(false)
@tests("SELECT * FROM {{ ref('SRC', 'region') }} WHERE R_REGIONKEY IS NULL", true, "Before")
@tests("SELECT * FROM {{ ref_no_link('TARGET', 'V_region_all_annotations') }} WHERE R_NAME IS NULL", true, "After")
SELECT
     `R_REGIONKEY` AS `R_REGIONKEY` @description("region key") @inHash("GH_REGION", 1) @not_null @uniqueness @min_max("0", "4") @min_value("0") @max_value("4"),
     `R_NAME` AS `R_NAME` @description("region name") @inHash("GH_REGION", 2) @empty @accepted_values("'AFRICA'") @accepted_values("'AMERICA'") @accepted_values("'ASIA'") @accepted_values("'EUROPE'") @accepted_values("'MIDDLE EAST'") @rejected_values("'ANTARCTICA'"),
     `R_COMMENT` AS `R_COMMENT`,
     CURRENT_TIMESTAMP() AS `LOAD_TS` @freshness(1, "DAY") @relative_time("<=", "EXPIRY_TS"),
     TIMESTAMP_ADD(CURRENT_TIMESTAMP(), INTERVAL 30 DAY) AS `EXPIRY_TS`,
     CAST({{ get_hash("GH_REGION") }} AS STRING) AS `REGION_HASH`
FROM {{ ref('SRC', 'region') }} `region`
