@id("997917b0-8df2-42d1-a128-ee93f91ddc82")
@nodeType("SQLWork")
@tag("cost_center", "finance")
@tag("env", "dev")
SELECT
     `R_REGIONKEY` AS `R_REGIONKEY`,
     `R_NAME` AS `R_NAME`,
     `R_COMMENT` AS `R_COMMENT`
FROM {{ ref('SRC', 'region') }} `region`