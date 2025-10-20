USE [avaliacao2]
GO

/****** Object:  StoredProcedure [dbo].[sp_curiosidade_sega]    Script Date: 20/10/2025 04:31:11 ******/
SET ANSI_NULLS ON
GO

SET QUOTED_IDENTIFIER ON
GO

CREATE PROCEDURE [dbo].[sp_curiosidade_sega]
AS
BEGIN
    SELECT TOP 1 curiosidade 
    FROM sega
    ORDER BY NEWID();
END
GO


