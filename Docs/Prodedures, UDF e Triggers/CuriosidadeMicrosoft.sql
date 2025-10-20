USE [avaliacao2]
GO

/****** Object:  StoredProcedure [dbo].[sp_curiosidade_microsoft]    Script Date: 20/10/2025 04:24:27 ******/
SET ANSI_NULLS ON
GO

SET QUOTED_IDENTIFIER ON
GO

CREATE PROCEDURE [dbo].[sp_curiosidade_microsoft]
AS
BEGIN
    SELECT TOP 1 curiosidade 
    FROM microsoft 
    ORDER BY NEWID();
END
GO


