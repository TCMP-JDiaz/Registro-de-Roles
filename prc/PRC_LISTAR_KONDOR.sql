USE Kustom
GO
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
SET ANSI_WARNINGS ON
GO

PRINT '<<<<< START CREATING Stored Procedure - "Kustom.dbo.PRC_LISTAR_KONDOR" >>>>>'
GO
IF  EXISTS (SELECT * FROM sysobjects where id = object_id(N'dbo.PRC_LISTAR_KONDOR') and OBJECTPROPERTY(id, N'IsProcedure') = 1)
	DROP PROCEDURE dbo.PRC_LISTAR_KONDOR
	PRINT '<<<<< DROP Stored Procedure - "Kustom.dbo.PRC_LISTAR_KONDOR" >>>>>'
GO

CREATE PROCEDURE dbo.PRC_LISTAR_KONDOR
AS
BEGIN
    SET NOCOUNT ON;

/**************************************************************************************************************
Descripcion :	Procedimiento encargado de consultar la información del campo tipo Help de la CW REG_ROL.
Autor		:	Julian Diaz
Fecha		:	2025/01
Empresa		:	TCM PARTNERS
Ejecucion	: 	EXEC Kustom.dbo.PRC_LISTAR_KONDOR;
Ejemplo		:	
Nota		: 	Se excluyen los acentos dentro de este documento
***************************************************************************************************************
Descripcion	: 
Autor		: 
Fecha		: 
Empresa		: 

*/

	SELECT 
		  NOMBRE
		 ,ID_KONDOR_APP
		
	FROM dbo.TBL_KONDOR_APP WITH (NOLOCK)
	ORDER BY NOMBRE;
		
END

GO
GRANT EXECUTE ON Kustom.dbo.PRC_LISTAR_KONDOR TO PUBLIC
GO
PRINT '<<<<< END CREATING Stored Procedure - "Kustom.dbo.PRC_LISTAR_KONDOR" >>>>>'
GO