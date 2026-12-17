USE [AdventureWorks2014]
GO
ALTER INDEX [IX_NewTable_ID] ON [dbo] [NewTable] REBUILD WITH ONLINE = ON
GO
ALTER INDEX [IX_NewTable_ID] ON [dbo]. [NewTable] REORGANIZE
GO