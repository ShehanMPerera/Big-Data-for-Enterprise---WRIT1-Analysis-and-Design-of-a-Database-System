Task 1 – SQL Server: Hospital Management System Database

Project Overview

This project contains the SQL Server implementation for Task 1 – SQL Server of the Hospital Management System database assignment. The system is designed to manage key hospital operations such as departments, doctors, patients, appointments, admissions, prescriptions, and billing.

The database design is based on the Hospital Management System ERD developed during the database analysis and design stage. The implementation includes table creation, primary keys, foreign keys, constraints, sample data insertion, and SQL queries for data retrieval and analysis.

Scenario
The selected scenario is a **Hospital Management System** for a medium-sized private hospital. The system supports structured data management for daily hospital operations, including:

- Patient registration
- Doctor and department management
- Appointment scheduling
- Patient admission records
- Prescription handling
- Billing and payment tracking

A relational database approach is used because hospital data contains clear relationships and requires data accuracy, consistency, and integrity.

Repository Files
Task 1 – SQL Server.sql | SQL Server script containing database creation, table creation, constraints, sample data insertion, and SQL queries 
Task 1 – SQL Server - Sample_Dataset.xlsx Sa



------------------------------------------------------------------------------------------------
Task 2 – MongoDB: Pokémon Dataset NoSQL Implementation

Project Overview

This repository contains the MongoDB implementation for Task 2 – MongoDB of the Big Data for Enterprise practical assignment. The task demonstrates how a CSV dataset can be loaded into a NoSQL database using Python, pandas, and pymongo.

The dataset used for this task is pokemon_data.csv. The data is imported into a MongoDB Atlas cloud database and stored in a MongoDB collection. The project also demonstrates MongoDB’s flexible schema by inserting additional documents with different structures.

Task Requirements
This project covers the following MongoDB task requirements:

- Setup MongoDB Atlas cloud cluster
- Connect Python to MongoDB Atlas using pymongo
- Load pokemon_data.csv using pandas
- Insert CSV records into a MongoDB collection
- Insert additional flexible-schema documents
- Perform MongoDB CRUD operations:
  - Find query
  - Projection query
  - Update query
  - Delete query

Repository Files
Task 2 MongoDB Final.ipynb - Final Jupyter Notebook containing MongoDB connection, data loading, insertion, and CRUD queries 
pokemon_data.csv - Dataset used for the MongoDB implementation 
Database Name - HospitalManagementDB
