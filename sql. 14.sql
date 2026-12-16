USE for_pt;

SELECT 'sales_orders' AS table_name, COUNT(*) AS total_rows FROM sales_orders
UNION ALL SELECT 'sales_order_details', COUNT(*) FROM sales_order_details
UNION ALL SELECT 'products', COUNT(*) FROM products
UNION ALL SELECT 'customers', COUNT(*) FROM customers
UNION ALL SELECT 'suppliers', COUNT(*) FROM suppliers
UNION ALL SELECT 'payments', COUNT(*) FROM payments
UNION ALL SELECT 'categories', COUNT(*) FROM categories
UNION ALL SELECT 'inventory', COUNT(*) FROM inventory
UNION ALL SELECT 'warehouses', COUNT(*) FROM warehouses
UNION ALL SELECT 'employees', COUNT(*) FROM employees
UNION ALL SELECT 'purchase_orders', COUNT(*) FROM purchase_orders
UNION ALL SELECT 'purchase_order_details', COUNT(*) FROM purchase_order_details
UNION ALL SELECT 'inventory_transactions', COUNT(*) FROM inventory_transactions
UNION ALL SELECT 'returns', COUNT(*) FROM returns
UNION ALL SELECT 'return_details', COUNT(*) FROM return_details
UNION ALL SELECT 'regions', COUNT(*) FROM regions
UNION ALL SELECT 'departments', COUNT(*) FROM departments
UNION ALL SELECT 'payroll', COUNT(*) FROM payroll
UNION ALL SELECT 'attendance', COUNT(*) FROM attendance
UNION ALL SELECT 'payment_details', COUNT(*) FROM payment_details;