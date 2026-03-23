# Capstone Design Justification

## Storage Systems

For this hospital network, I have implemented a multi-tiered storage strategy to optimize for performance, cost, and requirements across the four key goals:

1.  **Predicting Readmission Risk:** I chose a **Data Lakehouse (e.g., Delta Lake)**. Predicting readmission requires training machine learning models on vast amounts of historical, semi-structured treatment data. A Lakehouse provides the cost-effective storage of a Data Lake with the schema enforcement and ACID transactions of a Warehouse, making it ideal for the "ML-ready" datasets needed for predictive modeling.
2.  **Plain English History Queries:** I selected a **Vector Database (e.g., Pinecone)**. Patient history is often buried in unstructured clinical notes. By converting these notes into high-dimensional embeddings and storing them in a Vector DB, we can use a Retrieval-Augmented Generation (RAG) system. This allows doctors to query history semantically (e.g., "Has this patient had a cardiac event?") rather than relying on brittle keyword matches.
3.  **Monthly Management Reports:** I utilized a **Cloud Data Warehouse (e.g., Snowflake or BigQuery)**. Financial data and occupancy metrics are highly structured. A Data Warehouse is optimized for the complex analytical (OLAP) queries required to aggregate costs and bed-counts across different hospital departments with high performance.
4.  **Real-time ICU Vitals:** I chose a **Time-Series Database (e.g., InfluxDB)**. ICU monitors generate high-velocity, timestamped data. Traditional SQL databases struggle with this ingestion rate, but a time-series database is purpose-built to store, compress, and query millions of metrics per second with sub-second latency.

## OLTP vs OLAP Boundary

In this architecture, the **OLTP (Online Transactional Processing)** boundary exists within the hospital’s primary Operational systems, such as the Electronic Health Record (EHR) databases and the Billing systems (e.g., Oracle or SQL Server). These systems are optimized for fast, atomic updates by hospital staff.

The **boundary** itself is the **Ingestion Layer (Spark/Kafka)**. The moment data is extracted via Change Data Capture (CDC) or streamed from ICU devices and moved into our analytical storage layer (Lakehouse/Warehouse/Vector DB), it enters the **OLAP (Online Analytical Processing)** realm. Here, the data is no longer being updated individually but is instead being queried at scale for trends, predictions, and reporting.

## Trade-offs

A significant trade-off in this design is **Architectural Complexity**. Managing four distinct storage paradigms (Lakehouse, Vector, Time-Series, and Warehouse) increases the operational overhead for the hospital’s IT staff and requires a diverse set of engineering skills.

To **mitigate** this, I would implement a **Unified Orchestration Layer (e.g., Apache Airflow)** to manage data pipelines centrally. Furthermore, by using **Managed SaaS (Software as a Service)** versions of these databases, we shift the burden of server maintenance and scaling to cloud providers, allowing the hospital's data team to focus on clinical insights rather than infrastructure management.