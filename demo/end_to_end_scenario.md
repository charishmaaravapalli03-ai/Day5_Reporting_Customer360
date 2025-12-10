1. I upload a new ATM CSV file to the RAW container.
2. Event Grid triggers an Azure Function automatically.
3. The Function validates and pushes each transaction to Service Bus.
4. Another Function reads from Service Bus and loads data into Cosmos DB.
5. The PySpark pipeline reads from Cosmos DB and loads Bronze → Silver → Gold layers.
6. Gold layer is loaded into SQL Data Warehouse.
7. Power BI refreshes automatically and updates:
   - Daily Transaction Dashboard
   - Channel Analysis
8. Finally, I inject a suspicious transaction to trigger a real-time fraud alert.
9. The alert appears in Cosmos DB and in the Fraud Analytics Dashboard.
