@id("b007f6d1-7769-41b3-b933-54fb352fa5b2")
@nodeType("SQLDimension")
@materializationType("view")
@tag("cost_center", "finance")
@tag("env", "prod")
SELECT
    CAST("0" AS STRING)                      AS `DIM_region_KEY`      @id("5f32f8") @isSurrogateKey @defaultValue("GENERATE_UUID()"),
    `R_REGIONKEY`                            AS `R_REGIONKEY`         @id("98ec02") @isBusinessKey,
    `R_NAME`                                 AS `R_NAME`              @id("5c1ddb"),
    `R_COMMENT`                              AS `R_COMMENT`           @id("a1f895"),
    1                                        AS `SYSTEM_VERSION`      @id("c78f93") @isSystemVersion,
    CAST('Y' AS STRING)                      AS `SYSTEM_CURRENT_FLAG` @id("0fe3de") @isSystemCurrentFlag,
    CAST(CURRENT_TIMESTAMP AS TIMESTAMP)     AS `SYSTEM_CREATE_DATE`  @id("bf9684") @isSystemCreateDate,
    CAST(CURRENT_TIMESTAMP AS TIMESTAMP)     AS `SYSTEM_UPDATE_DATE`  @id("3ea0fa") @isSystemUpdateDate,
    CAST('2999-12-31 00:00:00' AS TIMESTAMP) AS `SYSTEM_END_DATE`     @id("a41a77") @isSystemEndDate
FROM {{ ref('SRC', 'region') }} `region`