#!/bin/bash

# Define the SQL Server instance and credentials
server="localhost"
username="SA"
password='Crowd$trike123'

# Execute the SQL query to get the product level information
product_level=$(/opt/mssql-tools/bin/sqlcmd -S $server -U $username -P $password -Q "SET NOCOUNT ON; SELECT SERVERPROPERTY('ProductLevel');" -h -1 -W)

# Check if the query was successful and print the output
[ $? -eq 0 ] && echo " $product_level"
