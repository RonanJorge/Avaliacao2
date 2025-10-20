USE [avaliacao2]
GO

/****** Object:  StoredProcedure [dbo].[sp_curiosidade_nintendo]    Script Date: 20/10/2025 04:28:23 ******/
SET ANSI_NULLS ON
GO

SET QUOTED_IDENTIFIER ON
GO

CREATE PROCEDURE [dbo].[sp_curiosidade_nintendo]
AS
BEGIN
    SELECT TOP 1 curiosidade 
    FROM nintendo 
    ORDER BY NEWID();
END
GO


