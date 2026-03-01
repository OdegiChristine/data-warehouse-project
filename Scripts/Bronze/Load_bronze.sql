CREATE OR REPLACE PROCEDURE bronze.load_bronze()
LANGUAGE plpgsql
AS $$
DECLARE
	start_time TIMESTAMP;
	end_time TIMESTAMP;
	batch_start_time TIMESTAMP;
	batch_end_time TIMESTAMP;
BEGIN
	batch_start_time := NOW();

	RAISE NOTICE '=========================================';
	RAISE NOTICE 'Loading Bronze Layer';
	RAISE NOTICE '=========================================';

	------------------------------------------------
	-- Load CRM Tables
	------------------------------------------------
	------------------------------------------------
	-- bronze.crm_cust_info
	------------------------------------------------
	
	start_time := NOW();
	RAISE NOTICE 'Truncating Table: bronze.crm_cust_info';
	TRUNCATE TABLE bronze.crm_cust_info;

	RAISE NOTICE 'Inserting data into: bronze.crm_cust_info';
	COPY bronze.crm_cust_info
	FROM 'D:/Downloads/sql-data-warehouse-project/sql-data-warehouse-project/datasets/source_crm/cust_info.csv'
	DELIMITER ','
	CSV HEADER;

	end_time := NOW();
	RAISE NOTICE 'Load Duration: % seconds',
		EXTRACT(EPOCH FROM (end_time - start_time));

	------------------------------------------------
	-- bronze.crm_prd_info
	------------------------------------------------
	
	start_time := NOW();
	RAISE NOTICE 'Truncating Table: bronze.crm_prd_info';
	TRUNCATE TABLE bronze.crm_prd_info;

	RAISE NOTICE 'Inserting data into: bronze.crm_prd_info';
	COPY bronze.crm_prd_info
	FROM 'D:/Downloads/sql-data-warehouse-project/sql-data-warehouse-project/datasets/source_crm/prd_info.csv'
	DELIMITER ','
	CSV HEADER;

	end_time := NOW();
	RAISE NOTICE 'Load Duration: % seconds',
		EXTRACT(EPOCH FROM (end_time - start_time));

	------------------------------------------------
	-- bronze.crm_sales_details
	------------------------------------------------
	
	start_time := NOW();
	RAISE NOTICE 'Truncating Table: bronze.crm_sales_details';
	TRUNCATE TABLE bronze.crm_sales_details;

	RAISE NOTICE 'Inserting data into: bronze.crm_sales_details';
	COPY bronze.crm_sales_details
	FROM 'D:/Downloads/sql-data-warehouse-project/sql-data-warehouse-project/datasets/source_crm/sales_details.csv'
	DELIMITER ','
	CSV HEADER;

	end_time := NOW();
	RAISE NOTICE 'Load Duration: % seconds',
		EXTRACT(EPOCH FROM (end_time - start_time));

	------------------------------------------------
	-- bronze.erp_cust_az12
	------------------------------------------------
	
	start_time := NOW();
	RAISE NOTICE 'Truncating Table: bronze.erp_cust_az12';
	TRUNCATE TABLE bronze.erp_cust_az12;

	RAISE NOTICE 'Inserting data into: bronze.erp_cust_az12';
	COPY bronze.erp_cust_az12
	FROM 'D:/Downloads/sql-data-warehouse-project/sql-data-warehouse-project/datasets/source_erp/CUST_AZ12.csv'
	DELIMITER ','
	CSV HEADER;

	end_time := NOW();
	RAISE NOTICE 'Load Duration: % seconds',
		EXTRACT(EPOCH FROM (end_time - start_time));

	------------------------------------------------
	-- bronze.erp_loc_a101
	------------------------------------------------
	
	start_time := NOW();
	RAISE NOTICE 'Truncating Table: bronze.erp_loc_a101';
	TRUNCATE TABLE bronze.erp_loc_a101;

	RAISE NOTICE 'Inserting data into: bronze.erp_loc_a101';
	COPY bronze.erp_loc_a101
	FROM 'D:/Downloads/sql-data-warehouse-project/sql-data-warehouse-project/datasets/source_erp/LOC_A101.csv'
	DELIMITER ','
	CSV HEADER;

	end_time := NOW();
	RAISE NOTICE 'Load Duration: % seconds',
		EXTRACT(EPOCH FROM (end_time - start_time));

	------------------------------------------------
	-- bronze.erp_px_cat_g1v2
	------------------------------------------------
	
	start_time := NOW();
	RAISE NOTICE 'Truncating Table: bronze.erp_px_cat_g1v2';
	TRUNCATE TABLE bronze.erp_px_cat_g1v2;

	RAISE NOTICE 'Inserting data into: bronze.erp_px_cat_g1v2';
	COPY bronze.erp_px_cat_g1v2
	FROM 'D:/Downloads/sql-data-warehouse-project/sql-data-warehouse-project/datasets/source_erp/PX_CAT_G1V2.csv'
	DELIMITER ','
	CSV HEADER;

	end_time := NOW();
	RAISE NOTICE 'Load Duration: % seconds',
		EXTRACT(EPOCH FROM (end_time - start_time));

	------------------------------------------------

	batch_end_time := NOW();

	RAISE NOTICE '=========================================';
	RAISE NOTICE 'Loading Completed';
	RAISE NOTICE 'Total Duration: % seconds',
		EXTRACT(EPOCH FROM (batch_end_time - batch_start_time));
	RAISE NOTICE '=========================================';

EXCEPTION
	WHEN OTHERS THEN
		RAISE NOTICE 'ERROR OCCURRED: %', SQLERRM;
END;
$$;

-- To execute the procedure:
-- CALL bronze.load_bronze();
