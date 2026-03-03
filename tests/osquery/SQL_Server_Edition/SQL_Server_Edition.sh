#!/bin/bash

# Define the SQL Server instance and credentials
server="localhost"
username="SA"
password='Crowd$trike123'

# Execute the SQL query to get the edition information
edition_info=$(/opt/mssql-tools/bin/sqlcmd -S $server -U $username -P $password -Q "SET NOCOUNT ON; SELECT SERVERPROPERTY('Edition');" -h -1 -W -r1)

# Check if the query was successful and output the edition information
if [ $? -eq 0 ] && [ -n "$edition_info" ]; then
    echo "$edition_info"
fi
