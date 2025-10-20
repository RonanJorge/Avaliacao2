USE [avaliacao2]
GO

/****** Object:  StoredProcedure [dbo].[sp_curiosidade_sony]    Script Date: 20/10/2025 04:32:41 ******/
SET ANSI_NULLS ON
GO

SET QUOTED_IDENTIFIER ON
GO

CREATE PROCEDURE [dbo].[sp_curiosidade_sony]
AS
BEGIN
    SELECT TOP 1 curiosidade 
    FROM sony 
    ORDER BY NEWID();
END
GO


