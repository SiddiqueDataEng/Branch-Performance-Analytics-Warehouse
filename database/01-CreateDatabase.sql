/*
 * Branch Performance Analytics Warehouse
 * Project #43 - Complete Database Implementation
 * SQL Server 2008/2012
 * Technology: MSSQL, SSRS
 * Created: 2013
 */

USE master;
GO

IF EXISTS (SELECT name FROM sys.databases WHERE name = 'BranchDW')
BEGIN
    ALTER DATABASE BranchDW SET SINGLE_USER WITH ROLLBACK IMMEDIATE;
    DROP DATABASE BranchDW;
END
GO

CREATE DATABASE BranchDW
ON PRIMARY
(
    NAME = 'BranchDW_Data',
    FILENAME = 'C:\SQLData\BranchDW_Data.mdf',
    SIZE = 100MB,
    MAXSIZE = 5GB,
    FILEGROWTH = 10MB
)
LOG ON
(
    NAME = 'BranchDW_Log',
    FILENAME = 'C:\SQLData\BranchDW_Log.ldf',
    SIZE = 50MB,
    MAXSIZE = 1GB,
    FILEGROWTH = 5MB
);
GO

ALTER DATABASE BranchDW SET RECOVERY SIMPLE;
ALTER DATABASE BranchDW SET AUTO_UPDATE_STATISTICS ON;
GO

USE BranchDW;
GO

PRINT 'Database BranchDW created successfully';
PRINT 'Project: Branch Performance Analytics Warehouse';
PRINT 'Description: Regional KPI comparison';
GO
