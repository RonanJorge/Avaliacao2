USE [avaliacao2]
GO

/****** Object:  StoredProcedure [dbo].[validarLogin]    Script Date: 20/10/2025 04:33:49 ******/
SET ANSI_NULLS ON
GO

SET QUOTED_IDENTIFIER ON
GO

CREATE   PROCEDURE [dbo].[validarLogin]
    @login NVARCHAR(50),
    @senha NVARCHAR(50)
AS
BEGIN
    SET NOCOUNT ON;

    SELECT CASE 
        WHEN EXISTS (SELECT 1 FROM Usuario WHERE login = @login AND senha = @senha)
        THEN 1 ELSE 0 END AS valido;
END
GO


