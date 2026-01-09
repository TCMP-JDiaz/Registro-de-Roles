
USE Kustom
GO
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
SET ANSI_WARNINGS ON
GO

PRINT '<<<<< START CREATING Stored Procedure - "Kustom.dbo.PRC_SET_ROL_LISTA_ROL" >>>>>'
GO

IF EXISTS (SELECT * FROM sysobjects WHERE id = object_id(N'dbo.PRC_SET_ROL_LISTA_ROL') AND OBJECTPROPERTY(id, N'IsProcedure') = 1)
    DROP PROCEDURE dbo.PRC_SET_ROL_LISTA_ROL
    PRINT '<<<<< DROP Stored Procedure - "Kustom.dbo.PRC_SET_ROL_LISTA_ROL" >>>>>'
GO

CREATE PROCEDURE PRC_SET_ROL_LISTA_ROL @List NVARCHAR(MAX)
AS
BEGIN
/***************************************************************************************************************************************
Descripcion	: 	Setear en pantalla un rol apartir de la lista.
Autor		:	Julian Diaz
Fecha		:	2025-10
Empresa		:	TCM Partners
Ejecucion	: 	EXEC Kustom..PRC_SET_ROL_LISTA_ROL ''
Nota		: 	
***************************************************************************************************************************************/

DECLARE			@ID_ROL 	 INT
SELECT			@ID_ROL 	 = CONVERT(INT,(SELECT LEFT(@List,LEN(@List)-LEN(RIGHT(@List,LEN(@List)-CHARINDEX('[',@List)))-1)))

DECLARE	
		 		
		 @ROL 			VARCHAR(50)
		,@ESTADO		VARCHAR(50)
		,@ID_KONDOR_APP	INT	
											 
SELECT	
		 @ROL 			= ROL
		,@ESTADO		= ESTADO
		,@ID_KONDOR_APP	= ID_KONDOR_APP
		
FROM	Kustom.dbo.TBL_REG_USU_ROL WITH (NOLOCK)
WHERE	ID_ROL 	= @ID_ROL 

SELECT _VALUE_ = 'ROL'				    ,@ROL 
SELECT _READ_ONLY_ = 'ROL'	
SELECT _VALUE_ = 'ESTADO'				,@ESTADO
SELECT _VALUE_ = 'Id_Kondor_App'		,@ID_KONDOR_APP
 
END

GO

GRANT EXECUTE ON dbo.PRC_SET_ROL_LISTA_ROL TO PUBLIC
GO
PRINT '<<<<< END CREATING Stored Procedure - "Kustom.dbo.PRC_SET_ROL_LISTA_ROL" >>>>>'
GO

