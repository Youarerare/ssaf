INSERT OVERWRITE TABLE `${target.table}` PARTITION (dt='${now.datekey}')

SELECT
       `visual`.`ad_position_page_name`                                           AS `ad_position_page_name`,
       `visual`.`second_ad_position_id`                                           AS `second_ad_position_id`,
       `visual`.`second_ad_position_name`                                         AS `second_ad_position_name`,
       COALESCE(`visual`.`resource_b_subsidy_amount_0_0_0`, NULL)                 AS `resource_b_subsidy_amount`,
       COALESCE(`visual`.`resource_position_actual_gmv_0_0_5`, NULL)              AS `resource_position_actual_gmv`,
       COALESCE(`visual`.`resource_transaction_user_count_union_id_0_0_12`,
                NULL)                                                             AS `resource_transaction_user_count_union_id`,
       COALESCE(`visual`.`module_exposure_uv_0_0_6`, NULL)                        AS `module_exposure_uv`,
       COALESCE(`visual`.`module_click_pv_0_0_2`, NULL)                           AS `module_click_pv`,
       COALESCE(`visual`.`resource_pay_user_count_union_id_0_0_3`, NULL)          AS `resource_pay_user_count_union_id`,
       COALESCE(`visual`.`resource_pay_user_count_0_0_7`, NULL)                   AS `resource_pay_user_count`,
       COALESCE(`visual`.`resource_order_user_count_union_id_0_0_10`, NULL)       AS `resource_order_user_count_union_id`,
       COALESCE(`visual`.`module_exposure_pv_0_0_4`, NULL)                        AS `module_exposure_pv`,
       COALESCE(`visual`.`resource_order_users_0_0_13`, NULL)                     AS `resource_order_users`,
       COALESCE(`visual`.`ad_position_order_sub_vol_0_0_16`, NULL)                AS `ad_position_order_sub_vol`,
       COALESCE(`visual`.`resource_order_gmv_0_0_17`, NULL)                       AS `resource_order_gmv`,
       COALESCE(`visual`.`resource_c_subsidy_amt_0_0_15`, NULL)                   AS `resource_c_subsidy_amt`,
       COALESCE(`visual`.`module_click_uv_0_0_11`, NULL)                          AS `module_click_uv`,
       COALESCE(`visual`.`resource_transaction_users_0_0_14`, NULL)               AS `resource_transaction_users`,
       COALESCE(`visual`.`resource_mt_subsidy_amt_0_0_1`, NULL)                   AS `resource_mt_subsidy_amt`,
       COALESCE(`visual`.`add_to_cart_uv_0_0_8`, NULL)                            AS `add_to_cart_uv`,
       COALESCE(`visual`.`resource_payment_orders_0_0_9`, NULL)                   AS `resource_payment_orders`,
       region
FROM (SELECT `mam_0`.`second_ad_position_name`                              AS `second_ad_position_name`,
             `mam_0`.`ad_position_page_name`                                AS `ad_position_page_name`,
             `mam_0`.`dt`                                                   AS `dt`,
             `mam_0`.`second_ad_position_id`                                AS `second_ad_position_id`,
             MAX(`mam_0`.`resource_b_subsidy_amount_0_0_0`)                 AS `resource_b_subsidy_amount_0_0_0`,
             MAX(`mam_0`.`resource_mt_subsidy_amt_0_0_1`)                   AS `resource_mt_subsidy_amt_0_0_1`,
             SUM(`mam_0`.`module_click_pv_0_0_2`)                           AS `module_click_pv_0_0_2`,
             SUM(`mam_0`.`resource_pay_user_count_union_id_0_0_3`)          AS `resource_pay_user_count_union_id_0_0_3`,
             SUM(`mam_0`.`module_exposure_pv_0_0_4`)                        AS `module_exposure_pv_0_0_4`,
             MAX(`mam_0`.`resource_position_actual_gmv_0_0_5`)              AS `resource_position_actual_gmv_0_0_5`,
             SUM(`mam_0`.`module_exposure_uv_0_0_6`)                        AS `module_exposure_uv_0_0_6`,
             SUM(`mam_0`.`resource_pay_user_count_0_0_7`)                   AS `resource_pay_user_count_0_0_7`,
             SUM(`mam_0`.`add_to_cart_uv_0_0_8`)                            AS `add_to_cart_uv_0_0_8`,
             SUM(`mam_0`.`resource_payment_orders_0_0_9`)                   AS `resource_payment_orders_0_0_9`,
             SUM(`mam_0`.`resource_order_user_count_union_id_0_0_10`)       AS `resource_order_user_count_union_id_0_0_10`,
             SUM(`mam_0`.`module_click_uv_0_0_11`)                          AS `module_click_uv_0_0_11`,
             SUM(`mam_0`.`resource_transaction_user_count_union_id_0_0_12`) AS `resource_transaction_user_count_union_id_0_0_12`,
             SUM(`mam_0`.`resource_order_users_0_0_13`)                     AS `resource_order_users_0_0_13`,
             SUM(`mam_0`.`resource_transaction_users_0_0_14`)               AS `resource_transaction_users_0_0_14`,
             MAX(`mam_0`.`resource_c_subsidy_amt_0_0_15`)                   AS `resource_c_subsidy_amt_0_0_15`,
             SUM(`mam_0`.`ad_position_order_sub_vol_0_0_16`)                AS `ad_position_order_sub_vol_0_0_16`,
             SUM(`mam_0`.`resource_order_gmv_0_0_17`)                       AS `resource_order_gmv_0_0_17`
      FROM (SELECT `mam_0_0`.`second_ad_position_name` AS `second_ad_position_name`,
                   `mam_0_0`.`ad_position_page_name`   AS `ad_position_page_name`,
                   `mam_0_0`.`dt`                      AS `dt`,
                   `mam_0_0`.`second_ad_position_id`   AS `second_ad_position_id`,
                   NULL                                AS `resource_b_subsidy_amount_0_0_0`,
                   NULL                                AS `resource_mt_subsidy_amt_0_0_1`,
                   `mam_0_0`.`module_click_pv_0_0_2`   AS `module_click_pv_0_0_2`,
                   NULL                                AS `resource_pay_user_count_union_id_0_0_3`,
                   NULL                                AS `module_exposure_pv_0_0_4`,
                   NULL                                AS `resource_position_actual_gmv_0_0_5`,
                   NULL                                AS `module_exposure_uv_0_0_6`,
                   NULL                                AS `resource_pay_user_count_0_0_7`,
                   NULL                                AS `add_to_cart_uv_0_0_8`,
                   NULL                                AS `resource_payment_orders_0_0_9`,
                   NULL                                AS `resource_order_user_count_union_id_0_0_10`,
                   `mam_0_0`.`module_click_uv_0_0_11`  AS `module_click_uv_0_0_11`,
                   NULL                                AS `resource_transaction_user_count_union_id_0_0_12`,
                   NULL                                AS `resource_order_users_0_0_13`,
                   NULL                                AS `resource_transaction_users_0_0_14`,
                   NULL                                AS `resource_c_subsidy_amt_0_0_15`,
                   NULL                                AS `ad_position_order_sub_vol_0_0_16`,
                   NULL                                AS `resource_order_gmv_0_0_17`
            FROM (SELECT `click_d`.`second_ad_position_name`  AS `second_ad_position_name`,
                         `click_d`.`ad_position_page_name`    AS `ad_position_page_name`,
                         `click_d`.`dt`                       AS `dt`,
                         `click_d`.`second_ad_position_id`    AS `second_ad_position_id`,
                         COUNT(DISTINCT `click_d`.`union_id`) AS `module_click_uv_0_0_11`,
                         COUNT(1)                                         AS `module_click_pv_0_0_2`
                  FROM `mart_sailor_global`.`app_flow_gd_ad_position_click_d` AS `click_d`
                  WHERE (`click_d`.`ad_position_page_name` = '高达落地页' AND

                         `click_d`.`dt` ='${now.datekey}')
                  GROUP BY 1, 2, 3, 4) AS `mam_0_0`
            UNION ALL
            SELECT `mam_0_1`.`second_ad_position_name`                         AS `second_ad_position_name`,
                   `mam_0_1`.`ad_position_page_name`                           AS `ad_position_page_name`,
                   `mam_0_1`.`dt`                                              AS `dt`,
                   `mam_0_1`.`second_ad_position_id`                           AS `second_ad_position_id`,
                   NULL                                                        AS `resource_b_subsidy_amount_0_0_0`,
                   NULL                                                        AS `resource_mt_subsidy_amt_0_0_1`,
                   NULL                                                        AS `module_click_pv_0_0_2`,
                   `mam_0_1`.`resource_pay_user_count_union_id_0_0_3`          AS `resource_pay_user_count_union_id_0_0_3`,
                   NULL                                                        AS `module_exposure_pv_0_0_4`,
                   NULL                                                        AS `resource_position_actual_gmv_0_0_5`,
                   NULL                                                        AS `module_exposure_uv_0_0_6`,
                   `mam_0_1`.`resource_pay_user_count_0_0_7`                   AS `resource_pay_user_count_0_0_7`,
                   `mam_0_1`.`add_to_cart_uv_0_0_8`                            AS `add_to_cart_uv_0_0_8`,
                   `mam_0_1`.`resource_payment_orders_0_0_9`                   AS `resource_payment_orders_0_0_9`,
                   `mam_0_1`.`resource_order_user_count_union_id_0_0_10`       AS `resource_order_user_count_union_id_0_0_10`,
                   NULL                                                        AS `module_click_uv_0_0_11`,
                   `mam_0_1`.`resource_transaction_user_count_union_id_0_0_12` AS `resource_transaction_user_count_union_id_0_0_12`,
                   `mam_0_1`.`resource_order_users_0_0_13`                     AS `resource_order_users_0_0_13`,
                   `mam_0_1`.`resource_transaction_users_0_0_14`               AS `resource_transaction_users_0_0_14`,
                   NULL                                                        AS `resource_c_subsidy_amt_0_0_15`,
                   `mam_0_1`.`ad_position_order_sub_vol_0_0_16`                AS `ad_position_order_sub_vol_0_0_16`,
                   `mam_0_1`.`resource_order_gmv_0_0_17`                       AS `resource_order_gmv_0_0_17`
            FROM (SELECT `ord_d`.`second_ad_position_name`                        AS `second_ad_position_name`,
                         `ord_d`.`ad_position_page_name`                          AS `ad_position_page_name`,
                         `ord_d`.`dt`                                             AS `dt`,
                         `ord_d`.`second_ad_position_id`                          AS `second_ad_position_id`,
                         COUNT(DISTINCT CASE
                                            WHEN (ord_d.`status` > 20)
                                                THEN `ord_d`.`union_id` END)      AS `resource_pay_user_count_union_id_0_0_3`,
                         COUNT(DISTINCT CASE
                                            WHEN (ord_d.`status` > 20)
                                                THEN `ord_d`.`user_id` END)       AS `resource_pay_user_count_0_0_7`,
                         COUNT(DISTINCT `ord_d`.`add_car_union_id`)               AS `add_to_cart_uv_0_0_8`,
                         COUNT(DISTINCT CASE
                                            WHEN (ord_d.`status` > 20)
                                                THEN `ord_d`.`order_view_id` END) AS `resource_payment_orders_0_0_9`,
                         COUNT(DISTINCT `ord_d`.`union_id`)                       AS `resource_order_user_count_union_id_0_0_10`,
                         COUNT(DISTINCT CASE
                                            WHEN (ord_d.`is_arrange` = 1)
                                                THEN `ord_d`.`union_id` END)      AS `resource_transaction_user_count_union_id_0_0_12`,
                         COUNT(DISTINCT `ord_d`.`user_id`)                        AS `resource_order_users_0_0_13`,
                         COUNT(DISTINCT CASE
                                            WHEN (ord_d.`is_arrange` = 1)
                                                THEN `ord_d`.`user_id` END)       AS `resource_transaction_users_0_0_14`,
                         COUNT(DISTINCT `ord_d`.`order_view_id`)                  AS `ad_position_order_sub_vol_0_0_16`,
                         COUNT(DISTINCT CASE
                                            WHEN (ord_d.`is_arrange` = 1)
                                                THEN `ord_d`.`order_view_id` END) AS `resource_order_gmv_0_0_17`
                  FROM `mart_sailor_global`.`app_flow_gd_ad_position_ord_d` AS `ord_d`
                  WHERE (`ord_d`.`ad_position_page_name` = '高达落地页' AND

                         `ord_d`.`dt` = '${now.datekey}')
                  GROUP BY 1, 2, 3, 4) AS `mam_0_1`
            UNION ALL
            SELECT `mam_0_2`.`second_ad_position_name`         AS `second_ad_position_name`,
                   `mam_0_2`.`ad_position_page_name`           AS `ad_position_page_name`,
                   `mam_0_2`.`dt`                              AS `dt`,
                   `mam_0_2`.`second_ad_position_id`           AS `second_ad_position_id`,
                   `mam_0_2`.`resource_b_subsidy_amount_0_0_0` AS `resource_b_subsidy_amount_0_0_0`,
                   NULL                                        AS `resource_mt_subsidy_amt_0_0_1`,
                   NULL                                        AS `module_click_pv_0_0_2`,
                   NULL                                        AS `resource_pay_user_count_union_id_0_0_3`,
                   NULL                                        AS `module_exposure_pv_0_0_4`,
                   NULL                                        AS `resource_position_actual_gmv_0_0_5`,
                   NULL                                        AS `module_exposure_uv_0_0_6`,
                   NULL                                        AS `resource_pay_user_count_0_0_7`,
                   NULL                                        AS `add_to_cart_uv_0_0_8`,
                   NULL                                        AS `resource_payment_orders_0_0_9`,
                   NULL                                        AS `resource_order_user_count_union_id_0_0_10`,
                   NULL                                        AS `module_click_uv_0_0_11`,
                   NULL                                        AS `resource_transaction_user_count_union_id_0_0_12`,
                   NULL                                        AS `resource_order_users_0_0_13`,
                   NULL                                        AS `resource_transaction_users_0_0_14`,
                   NULL                                        AS `resource_c_subsidy_amt_0_0_15`,
                   NULL                                        AS `ad_position_order_sub_vol_0_0_16`,
                   NULL                                        AS `resource_order_gmv_0_0_17`
            FROM (SELECT `model_second_kpi`.`second_ad_position_name`,
                         `model_second_kpi`.`ad_position_page_name`,
                         `model_second_kpi`.`dt`,
                         `model_second_kpi`.`second_ad_position_id`,
                         SUM(`model_second_kpi`.`resource_b_subsidy_amount_0_0_0`) AS `resource_b_subsidy_amount_0_0_0`
                  FROM (SELECT `ord_d`.`second_ad_position_name`                AS `second_ad_position_name`,
                               `ord_d`.`ad_position_page_name`                  AS `ad_position_page_name`,
                               `ord_d`.`dt`                                     AS `dt`,
                               `ord_d`.`second_ad_position_id`                  AS `second_ad_position_id`,
                               `ord_d`.`order_view_id`                          AS `order_view_id`,
                               (MAX(`ord_d`.`ad_position_b_charge_fee`) * 0.01) AS `resource_b_subsidy_amount_0_0_0`
                        FROM `mart_sailor_global`.`app_flow_gd_ad_position_ord_d` AS `ord_d`
                        WHERE ((ord_d.`is_arrange` = 1) AND
                               `ord_d`.`ad_position_page_name` = '高达落地页' AND

                               `ord_d`.`dt` BETWEEN 20250410 AND 20250416)
                        GROUP BY 1, 2, 3, 4, 5) AS `model_second_kpi`
                  GROUP BY 1, 2, 3, 4) AS `mam_0_2`
            UNION ALL
            SELECT `mam_0_3`.`second_ad_position_name`       AS `second_ad_position_name`,
                   `mam_0_3`.`ad_position_page_name`         AS `ad_position_page_name`,
                   `mam_0_3`.`dt`                            AS `dt`,
                   `mam_0_3`.`second_ad_position_id`         AS `second_ad_position_id`,
                   NULL                                      AS `resource_b_subsidy_amount_0_0_0`,
                   `mam_0_3`.`resource_mt_subsidy_amt_0_0_1` AS `resource_mt_subsidy_amt_0_0_1`,
                   NULL                                      AS `module_click_pv_0_0_2`,
                   NULL                                      AS `resource_pay_user_count_union_id_0_0_3`,
                   NULL                                      AS `module_exposure_pv_0_0_4`,
                   NULL                                      AS `resource_position_actual_gmv_0_0_5`,
                   NULL                                      AS `module_exposure_uv_0_0_6`,
                   NULL                                      AS `resource_pay_user_count_0_0_7`,
                   NULL                                      AS `add_to_cart_uv_0_0_8`,
                   NULL                                      AS `resource_payment_orders_0_0_9`,
                   NULL                                      AS `resource_order_user_count_union_id_0_0_10`,
                   NULL                                      AS `module_click_uv_0_0_11`,
                   NULL                                      AS `resource_transaction_user_count_union_id_0_0_12`,
                   NULL                                      AS `resource_order_users_0_0_13`,
                   NULL                                      AS `resource_transaction_users_0_0_14`,
                   NULL                                      AS `resource_c_subsidy_amt_0_0_15`,
                   NULL                                      AS `ad_position_order_sub_vol_0_0_16`,
                   NULL                                      AS `resource_order_gmv_0_0_17`
            FROM (SELECT `model_second_kpi`.`second_ad_position_name`,
                         `model_second_kpi`.`ad_position_page_name`,
                         `model_second_kpi`.`dt`,
                         `model_second_kpi`.`second_ad_position_id`,
                         SUM(`model_second_kpi`.`resource_mt_subsidy_amt_0_0_1`) AS `resource_mt_subsidy_amt_0_0_1`
                  FROM (SELECT `ord_d`.`second_ad_position_name`                 AS `second_ad_position_name`,
                               `ord_d`.`ad_position_page_name`                   AS `ad_position_page_name`,
                               `ord_d`.`dt`                                      AS `dt`,
                               `ord_d`.`second_ad_position_id`                   AS `second_ad_position_id`,
                               `ord_d`.`order_view_id`                           AS `order_view_id`,
                               (MAX(`ord_d`.`ad_position_mt_charge_fee`) * 0.01) AS `resource_mt_subsidy_amt_0_0_1`
                        FROM `mart_sailor_global`.`app_flow_gd_ad_position_ord_d` AS `ord_d`
                        WHERE ((ord_d.`is_arrange` = 1) AND
                               `ord_d`.`ad_position_page_name` = '高达落地页' AND

                               `ord_d`.`dt` ='${now.datekey}')
                        GROUP BY 1, 2, 3, 4, 5) AS `model_second_kpi`
                  GROUP BY 1, 2, 3, 4) AS `mam_0_3`
            UNION ALL
            SELECT `mam_0_4`.`second_ad_position_name`            AS `second_ad_position_name`,
                   `mam_0_4`.`ad_position_page_name`              AS `ad_position_page_name`,
                   `mam_0_4`.`dt`                                 AS `dt`,
                   `mam_0_4`.`second_ad_position_id`              AS `second_ad_position_id`,
                   NULL                                           AS `resource_b_subsidy_amount_0_0_0`,
                   NULL                                           AS `resource_mt_subsidy_amt_0_0_1`,
                   NULL                                           AS `module_click_pv_0_0_2`,
                   NULL                                           AS `resource_pay_user_count_union_id_0_0_3`,
                   NULL                                           AS `module_exposure_pv_0_0_4`,
                   `mam_0_4`.`resource_position_actual_gmv_0_0_5` AS `resource_position_actual_gmv_0_0_5`,
                   NULL                                           AS `module_exposure_uv_0_0_6`,
                   NULL                                           AS `resource_pay_user_count_0_0_7`,
                   NULL                                           AS `add_to_cart_uv_0_0_8`,
                   NULL                                           AS `resource_payment_orders_0_0_9`,
                   NULL                                           AS `resource_order_user_count_union_id_0_0_10`,
                   NULL                                           AS `module_click_uv_0_0_11`,
                   NULL                                           AS `resource_transaction_user_count_union_id_0_0_12`,
                   NULL                                           AS `resource_order_users_0_0_13`,
                   NULL                                           AS `resource_transaction_users_0_0_14`,
                   NULL                                           AS `resource_c_subsidy_amt_0_0_15`,
                   NULL                                           AS `ad_position_order_sub_vol_0_0_16`,
                   NULL                                           AS `resource_order_gmv_0_0_17`
            FROM (SELECT `model_second_kpi`.`second_ad_position_name`,
                         `model_second_kpi`.`ad_position_page_name`,
                         `model_second_kpi`.`dt`,
                         `model_second_kpi`.`second_ad_position_id`,
                         SUM(`model_second_kpi`.`resource_position_actual_gmv_0_0_5`) AS `resource_position_actual_gmv_0_0_5`
                  FROM (SELECT `ord_d`.`second_ad_position_name`             AS `second_ad_position_name`,
                               `ord_d`.`ad_position_page_name`               AS `ad_position_page_name`,
                               `ord_d`.`dt`                                  AS `dt`,
                               `ord_d`.`second_ad_position_id`               AS `second_ad_position_id`,
                               `ord_d`.`order_view_id`                       AS `order_view_id`,
                               (MAX(`ord_d`.`actual_pay_no_tip_gmv`) * 0.01) AS `resource_position_actual_gmv_0_0_5`
                        FROM `mart_sailor_global`.`app_flow_gd_ad_position_ord_d` AS `ord_d`
                        WHERE ((ord_d.`is_arrange` = 1) AND
                               `ord_d`.`ad_position_page_name` = '高达落地页' AND

                               `ord_d`.`dt` BETWEEN 20250410 AND 20250416)
                        GROUP BY 1, 2, 3, 4, 5) AS `model_second_kpi`
                  GROUP BY 1, 2, 3, 4) AS `mam_0_4`
            UNION ALL
            SELECT `mam_0_5`.`second_ad_position_name`       AS `second_ad_position_name`,
                   `mam_0_5`.`ad_position_page_name`         AS `ad_position_page_name`,
                   `mam_0_5`.`dt`                            AS `dt`,
                   `mam_0_5`.`second_ad_position_id`         AS `second_ad_position_id`,
                   NULL                                      AS `resource_b_subsidy_amount_0_0_0`,
                   NULL                                      AS `resource_mt_subsidy_amt_0_0_1`,
                   NULL                                      AS `module_click_pv_0_0_2`,
                   NULL                                      AS `resource_pay_user_count_union_id_0_0_3`,
                   NULL                                      AS `module_exposure_pv_0_0_4`,
                   NULL                                      AS `resource_position_actual_gmv_0_0_5`,
                   NULL                                      AS `module_exposure_uv_0_0_6`,
                   NULL                                      AS `resource_pay_user_count_0_0_7`,
                   NULL                                      AS `add_to_cart_uv_0_0_8`,
                   NULL                                      AS `resource_payment_orders_0_0_9`,
                   NULL                                      AS `resource_order_user_count_union_id_0_0_10`,
                   NULL                                      AS `module_click_uv_0_0_11`,
                   NULL                                      AS `resource_transaction_user_count_union_id_0_0_12`,
                   NULL                                      AS `resource_order_users_0_0_13`,
                   NULL                                      AS `resource_transaction_users_0_0_14`,
                   `mam_0_5`.`resource_c_subsidy_amt_0_0_15` AS `resource_c_subsidy_amt_0_0_15`,
                   NULL                                      AS `ad_position_order_sub_vol_0_0_16`,
                   NULL                                      AS `resource_order_gmv_0_0_17`
            FROM (SELECT `model_second_kpi`.`second_ad_position_name`,
                         `model_second_kpi`.`ad_position_page_name`,
                         `model_second_kpi`.`dt`,
                         `model_second_kpi`.`second_ad_position_id`,
                         SUM(`model_second_kpi`.`resource_c_subsidy_amt_0_0_15`) AS `resource_c_subsidy_amt_0_0_15`
                  FROM (SELECT `ord_d`.`second_ad_position_name`                AS `second_ad_position_name`,
                               `ord_d`.`ad_position_page_name`                  AS `ad_position_page_name`,
                               `ord_d`.`dt`                                     AS `dt`,
                               `ord_d`.`second_ad_position_id`                  AS `second_ad_position_id`,
                               `ord_d`.`order_view_id`                          AS `order_view_id`,
                               (MAX(`ord_d`.`ad_position_c_charge_fee`) * 0.01) AS `resource_c_subsidy_amt_0_0_15`
                        FROM `mart_sailor_global`.`app_flow_gd_ad_position_ord_d` AS `ord_d`
                        WHERE ((ord_d.`is_arrange` = 1) AND
                               `ord_d`.`ad_position_page_name` = '高达落地页' AND

                               `ord_d`.`dt` ='${now.datekey}' )
                        GROUP BY 1, 2, 3, 4, 5) AS `model_second_kpi`
                  GROUP BY 1, 2, 3, 4) AS `mam_0_5`
            UNION ALL
            SELECT `mam_0_6`.`second_ad_position_name`  AS `second_ad_position_name`,
                   `mam_0_6`.`ad_position_page_name`    AS `ad_position_page_name`,
                   `mam_0_6`.`dt`                       AS `dt`,
                   `mam_0_6`.`second_ad_position_id`    AS `second_ad_position_id`,
                   NULL                                 AS `resource_b_subsidy_amount_0_0_0`,
                   NULL                                 AS `resource_mt_subsidy_amt_0_0_1`,
                   NULL                                 AS `module_click_pv_0_0_2`,
                   NULL                                 AS `resource_pay_user_count_union_id_0_0_3`,
                   `mam_0_6`.`module_exposure_pv_0_0_4` AS `module_exposure_pv_0_0_4`,
                   NULL                                 AS `resource_position_actual_gmv_0_0_5`,
                   `mam_0_6`.`module_exposure_uv_0_0_6` AS `module_exposure_uv_0_0_6`,
                   NULL                                 AS `resource_pay_user_count_0_0_7`,
                   NULL                                 AS `add_to_cart_uv_0_0_8`,
                   NULL                                 AS `resource_payment_orders_0_0_9`,
                   NULL                                 AS `resource_order_user_count_union_id_0_0_10`,
                   NULL                                 AS `module_click_uv_0_0_11`,
                   NULL                                 AS `resource_transaction_user_count_union_id_0_0_12`,
                   NULL                                 AS `resource_order_users_0_0_13`,
                   NULL                                 AS `resource_transaction_users_0_0_14`,
                   NULL                                 AS `resource_c_subsidy_amt_0_0_15`,
                   NULL                                 AS `ad_position_order_sub_vol_0_0_16`,
                   NULL                                 AS `resource_order_gmv_0_0_17`
            FROM (SELECT `expose_d`.`second_ad_position_name`  AS `second_ad_position_name`,
                         `expose_d`.`ad_position_page_name`    AS `ad_position_page_name`,
                         `expose_d`.`dt`                       AS `dt`,
                         `expose_d`.`second_ad_position_id`    AS `second_ad_position_id`,
                         COUNT(DISTINCT `expose_d`.`union_id`) AS `module_exposure_uv_0_0_6`,
                         COUNT(1)                                         AS `module_exposure_pv_0_0_4`
                  FROM `mart_sailor_global`.`app_flow_gd_ad_position_expose_d` AS `expose_d`
                  WHERE (`expose_d`.`ad_position_page_name` = '高达落地页' AND
                         `expose_d`.`dt`='${now.datekey}'
                        )
                  GROUP BY 1, 2, 3, 4) AS `mam_0_6`) AS `mam_0`
      GROUP BY 1, 2, 3, 4) AS `visual`

##TargetDDL##
## 填写目标表的表结构定义，用于目标表不存在的时候根据ddl建表。请确保sql中的字段和ddl中的字段的数量、顺序一致！！
CREATE TABLE IF NOT EXISTS `${target.table}`
(

    `ad_position_page_name`               STRING COMMENT '广告位页面名称',
    `second_ad_position_id`               STRING COMMENT '二级广告位ID',
    `second_ad_position_name`             STRING COMMENT '二级广告位名称',
    `resource_b_subsidy_amount`           DECIMAL(18,2) COMMENT 'B端补贴金额',
    `resource_position_actual_gmv`        DECIMAL(18,2) COMMENT '广告位实际GMV',
    `resource_transaction_user_count_union_id`  BIGINT COMMENT '去重交易用户数(union_id)',
    `module_exposure_uv`                  BIGINT COMMENT '模块曝光UV',
    `module_click_pv`                     BIGINT COMMENT '模块点击PV',
    `resource_pay_user_count_union_id`    BIGINT COMMENT '支付用户数(union_id)',
    `resource_pay_user_count`             BIGINT COMMENT '支付用户数',
    `resource_order_user_count_union_id`  BIGINT COMMENT '下单用户数(union_id)',
    `module_exposure_pv`                  BIGINT COMMENT '模块曝光PV',
    `resource_order_users`                BIGINT COMMENT '下单用户数',
    `ad_position_order_sub_vol`           BIGINT COMMENT '广告位订单提交量',
    `resource_order_gmv`                  DECIMAL(18,2) COMMENT '下单GMV',
    `resource_c_subsidy_amt`              DECIMAL(18,2) COMMENT 'C端补贴金额',
    `module_click_uv`                     BIGINT COMMENT '模块点击UV',
    `resource_transaction_users`          BIGINT COMMENT '成交用户数',
    `resource_mt_subsidy_amt`             DECIMAL(18,2) COMMENT '平台补贴金额',
    `add_to_cart_uv`                      BIGINT COMMENT '加购UV',
    `resource_payment_orders`             BIGINT COMMENT '支付订单数'

)
COMMENT ''
PARTITIONED BY (dt string COMMENT '日期分区字段，格式为datekey(yyyymmdd)')
STORED AS ORC
;