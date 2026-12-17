BACKUP DATABASE [foryoutube2] TO  DISK = N'E:\OneDrive\Pulpit\SQLTestDB.bak' WITH NOFORMAT, NOINIT,  NAME = N'foryoutube2-Full Database Backup', SKIP, NOREWIND, NOUNLOAD,  STATS = 10
GO
USE [master]
BACKUP LOG [foryoutube2] TO  DISK = N'C:\Program Files\Microsoft SQL Server\MSSQL15.MSSQLSERVER\MSSQL\Backup\foryoutube2_LogBackup_2026-12-17_12-51-20.bak' WITH NOFORMAT, NOINIT,  NAME = N'foryoutube2_LogBackup_2026-12-17_12-51-20', NOSKIP, NOREWIND, NOUNLOAD,  NORECOVERY ,  STATS = 5
RESTORE DATABASE [foryoutube2] FROM  DISK = N'E:\OneDrive\Pulpit\SQLTestDB.bak' WITH  FILE = 1,  NOUNLOAD,  STATS = 5

GO


USE [master]
BACKUP LOG [foryoutube2] TO  DISK = N'C:\Program Files\Microsoft SQL Server\MSSQL15.MSSQLSERVER\MSSQL\Backup\foryoutube2_LogBackup_2026-12-17_13-03-06.bak' WITH NOFORMAT, NOINIT,  NAME = N'foryoutube2_LogBackup_2026-12-17_13-03-06', NOSKIP, NOREWIND, NOUNLOAD,  NORECOVERY ,  STATS = 5
RESTORE DATABASE [foryoutube3] FROM  DISK = N'E:\OneDrive\Pulpit\SQLTestDB.bak' WITH  FILE = 1,  MOVE N'foryoutube2' TO N'C:\Program Files\Microsoft SQL Server\MSSQL15.MSSQLSERVER\MSSQL\DATA\foryoutube3.mdf',  MOVE N'foryoutube2_log' TO N'C:\Program Files\Microsoft SQL Server\MSSQL15.MSSQLSERVER\MSSQL\DATA\foryoutube3_log.ldf',  NORECOVERY,  NOUNLOAD,  STATS = 5
RESTORE LOG [foryoutube3] FROM  DISK = N'E:\OneDrive\Pulpit\SQLTestDB.bak' WITH  FILE = 2,  NOUNLOAD,  STATS = 5

GO

## new database
RESTORE DATABASE [databasename] FILE = N'AdventureWorks2014_Data' FROM  DISK = N'C:\Program Files\Microsoft SQL Server\MSSQL15.MSSQLSERVER\MSSQL\Backup\AdventureWorks2014.bak' WITH  FILE = 1,  MOVE N'AdventureWorks2014_Data' TO N'C:\Program Files\Microsoft SQL Server\MSSQL15.MSSQLSERVER\MSSQL\DATA\databasename.mdf',  MOVE N'AdventureWorks2014_Log' TO N'C:\Program Files\Microsoft SQL Server\MSSQL15.MSSQLSERVER\MSSQL\DATA\databasename_0.ldf',  NOUNLOAD,  STATS = 10
GO
