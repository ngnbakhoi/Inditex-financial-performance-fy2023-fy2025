-- 1. Confirm data
SELECT *
FROM 
	inditex.annual_financials
ORDER BY 
	fiscal_year;

-- 2. Source reconciliation (expected differences: +1, -1, 0)
SELECT
    fiscal_year,
    net_sales_eur_m,
    cost_of_sales_eur_m,
    gross_profit_eur_m,
    net_sales_eur_m + cost_of_sales_eur_m
        AS calculated_gross_profit_eur_m,
    gross_profit_eur_m - (net_sales_eur_m + cost_of_sales_eur_m)
        AS gross_profit_difference_eur_m
FROM 
	inditex.annual_financials
ORDER BY 
	fiscal_year;

-- 3. Margins, 2 decimals to confirm Excel's displayed values
SELECT
    fiscal_year,
    ROUND(gross_profit_eur_m / net_sales_eur_m * 100, 2)
        AS gross_margin_pct,
    ROUND(ebit_eur_m / net_sales_eur_m * 100, 2)
        AS ebit_margin_pct,
    ROUND(net_profit_parent_eur_m / net_sales_eur_m * 100, 2)
        AS net_margin_parent_pct
FROM 
	inditex.annual_financials
ORDER BY 
	fiscal_year;

-- 4. Margins, 4 decimals to confirm the percentage point changes
SELECT
    fiscal_year,
    ROUND(gross_profit_eur_m / net_sales_eur_m * 100, 4)
        AS gross_margin_pct,
    ROUND(ebit_eur_m / net_sales_eur_m * 100, 4)
        AS ebit_margin_pct,
    ROUND(net_profit_parent_eur_m / net_sales_eur_m * 100, 4)
        AS net_margin_parent_pct
FROM 
	inditex.annual_financials
ORDER BY 
	fiscal_year;

-- 5. Tableau export: amounts and margins
SELECT 
	fiscal_year, 
	net_sales_eur_m, 
	gross_profit_eur_m, 
	ebit_eur_m, 
	net_profit_parent_eur_m, 
	ROUND(gross_profit_eur_m / net_sales_eur_m * 100, 4)
        AS gross_margin_pct,
    ROUND(ebit_eur_m / net_sales_eur_m * 100, 4)
        AS ebit_margin_pct,
    ROUND(net_profit_parent_eur_m / net_sales_eur_m * 100, 4)
        AS net_margin_parent_pct
FROM 
	inditex.annual_financials
ORDER BY 
	fiscal_year;