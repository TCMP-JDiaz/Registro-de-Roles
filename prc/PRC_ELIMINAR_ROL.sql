USE Kustom
GO
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
SET ANSI_WARNINGS ON
GO

PRINT '<<<<< START CREATING Stored Procedure - "Kustom.dbo.PRC_ELIMINAR_ROL" >>>>>'
GO

IF EXISTS (SELECT * FROM sysobjects WHERE id = object_id(N'dbo.PRC_ELIMINAR_ROL') AND OBJECTPROPERTY(id, N'IsProcedure') = 1)
    DROP PROCEDURE dbo.PRC_ELIMINAR_ROL
    PRINT '<<<<< DROP Stored Procedure - "Kustom.dbo.PRC_ELIMINAR_ROL" >>>>>'
GO

CREATE PROCEDURE dbo.PRC_ELIMINAR_ROL
    @ROL VARCHAR(50)
AS
BEGIN
	 SET NOCOUNT ON;
	 
/*****************************************************************************************************
Descripcion :	Procedimiento encargado de eliminar roles de la tabla de REG_USU_ROL
Autor		:	Julian Diaz
Fecha		:	2025/10
Empresa		:	TCM PARTNERS
Ejecucion	: 	EXEC dbo.PRC_ELIMINAR_ROL
Ejemplo		:	
Nota		: 	Se excluyen los acentos dentro de este documento
******************************************************************************************************
Descripcion	:
Autor		:
Fecha		: 
Empresa		: 
*/

    BEGIN TRY
        IF EXISTS (SELECT 1 FROM dbo.TBL_REG_USU_ROL WITH (NOLOCK) WHERE ROL = ROL)
        BEGIN

            DELETE FROM dbo.TBL_REG_USU_ROL
            WHERE ROL = @ROL;

        END
		ELSE
		 BEGIN
			SELECT _MESSAGE_ = 'Mensaje','El Rol no existe.'
            RETURN;
        END
  
	IF (@@ROWCOUNT  = 0)
	BEGIN
		SELECT _MESSAGE_='Mensaje'  ,'Ocurrio un error al eliminar el Rol. Contacte al equipo de soporte.'
		
	END
	ELSE
	BEGIN
		SELECT  _MESSAGE_='Mensaje','El Rol se elimino correctamente.'
		--Limpiar pantalla
		SELECT _PROCEDURE_ = 'Limpiar_Pantalla'
		
	END 

	END TRY
	BEGIN CATCH
		SELECT _MESSAGE_ = 'Mensaje', 'Error en PRC_ELIMINAR_ROL: ' + ERROR_MESSAGE();
    END CATCH
	
	
END
GO


GRANT EXECUTE ON dbo.PRC_ELIMINAR_ROL TO PUBLIC
GO
PRINT '<<<<< END CREATING Stored Procedure - "Kustom.dbo.PRC_ELIMINAR_ROL" >>>>>'
GO
