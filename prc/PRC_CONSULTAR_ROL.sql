USE Kustom
GO
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
SET ANSI_WARNINGS ON
GO

PRINT '<<<<< START CREATING Stored Procedure - "Kustom.dbo.PRC_CONSULTAR_ROL" >>>>>'
GO

IF EXISTS (SELECT * FROM sysobjects WHERE id = object_id(N'dbo.PRC_CONSULTAR_ROL') AND OBJECTPROPERTY(id, N'IsProcedure') = 1)
    DROP PROCEDURE dbo.PRC_CONSULTAR_ROL
    PRINT '<<<<< DROP Stored Procedure - "Kustom.dbo.PRC_CONSULTAR_ROL" >>>>>'
GO

CREATE PROCEDURE dbo.PRC_CONSULTAR_ROL
    @ROL VARCHAR(50)
AS
BEGIN
    SET NOCOUNT ON;


/****************************************************************************************************
Descripcion :	Procedimiento encargado de consultar la informacion guardada en la cw de REG_ROL
Autor		:	Julian Diaz
Fecha		:	2025/10
Empresa		:	TCM PARTNERS
Ejecucion	: 	EXEC dbo.PRC_CONSULTAR_ROL = ' '
Ejemplo		:	
Nota		: 	Se excluyen los acentos dentro de este documento
******************************************************************************************************
Descripcion	:
Autor		:
Fecha		: 
Empresa		: 
*/

	DECLARE	
		 
		 @ESTADO CHAR(1)
		 ,@ID_KONDOR_APP INT

	 BEGIN TRY
			IF EXISTS (SELECT 1 FROM dbo.TBL_REG_USU_ROL WITH (NOLOCK) WHERE ROL = @ROL)
			BEGIN
				SELECT 
					@ROL = R.ROL,
					@ESTADO = R.ESTADO,
					@ID_KONDOR_APP = R.ID_KONDOR_APP				
				FROM dbo.TBL_REG_USU_ROL R WITH (NOLOCK)
				WHERE R.ROL = @ROL;
     
				SELECT _VALUE_ = 'ROL' , @ROL
				SELECT _VALUE_ = 'ESTADO' , @ESTADO
				SELECT _VALUE_ = 'ID_KONDOR_APP', @ID_KONDOR_APP
                	
			END
			ELSE
			BEGIN
				SELECT _MESSAGE_ = 'Mensaje','El Rol a consultar no se encuentra registrado'
				RETURN;
			END
		END TRY
		BEGIN CATCH
			
			SELECT _MESSAGE_ = 'Mensaje', 'Error en PRC_CONSULTAR_ROL: ' + ERROR_MESSAGE();
	END CATCH
END
GO

GRANT EXECUTE ON dbo.PRC_CONSULTAR_ROL TO PUBLIC
GO
PRINT '<<<<< END CREATING Stored Procedure - "Kustom.dbo.PRC_CONSULTAR_ROL" >>>>>'
GO
