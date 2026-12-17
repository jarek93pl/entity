BACKUP DATABASE [foryoutube2] TO  DISK = N'E:\OneDrive\Pulpit\SQLTestDB.bak' WITH NOFORMAT, NOINIT,  NAME = N'foryoutube2-Full Database Backup', SKIP, NOREWIND, NOUNLOAD,  STATS = 10
GO
USE [master]
BACKUP LOG [foryoutube2] TO  DISK = N'C:\Program Files\Microsoft SQL Server\MSSQL15.MSSQLSERVER\MSSQL\Backup\foryoutube2_LogBackup_2026-12-17_12-51-20.bak' WITH NOFORMAT, NOINIT,  NAME = N'foryoutube2_LogBackup_2026-12-17_12-51-20', NOSKIP, NOREWIND, NOUNLOAD,  NORECOVERY ,  STATS = 5
RESTORE DATABASE [foryoutube2] FROM  DISK = N'E:\OneDrive\Pulpit\SQLTestDB.bak' WITH  FILE = 1,  NOUNLOAD,  STATS = 5

GO


BACKUP DATABASE [foryoutube2] TO  DISK = N'E:\OneDrive\Pulpit\SQLTestDB.bak' WITH  DIFFERENTIAL , NOFORMAT, NOINIT,  NAME = N'foryoutube2-Full Database Backup', SKIP, NOREWIND, NOUNLOAD,  STATS = 10
GO
BACKUP LOG [foryoutube2] TO  DISK = N'E:\OneDrive\Pulpit\SQLTestDB.bak' WITH NOFORMAT, NOINIT,  NAME = N'foryoutube2-Full Database Backup', SKIP, NOREWIND, NOUNLOAD,  STATS = 10
GO
# you can restore in all moment