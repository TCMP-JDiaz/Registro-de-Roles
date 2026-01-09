USE Kustom
GO
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
SET ANSI_WARNINGS ON
GO

PRINT '<<<<< START CREATING Stored Procedure - "Kustom.dbo.PRC_ACTUALIZAR_ROL" >>>>>'
GO

IF EXISTS (SELECT * FROM sysobjects WHERE id = object_id(N'dbo.PRC_ACTUALIZAR_ROL') AND OBJECTPROPERTY(id, N'IsProcedure') = 1)
    DROP PROCEDURE dbo.PRC_ACTUALIZAR_ROL
    PRINT '<<<<< DROP Stored Procedure - "Kustom.dbo.PRC_ACTUALIZAR_ROL" >>>>>'
GO

CREATE PROCEDURE dbo.PRC_ACTUALIZAR_ROL
    @ROL VARCHAR(50),
    @ESTADO CHAR(1),
	@ID_KONDOR_APP INT 
AS
BEGIN
	SET NOCOUNT ON;
/*****************************************************************************************************
Descripcion :	Procedimiento encargado de actualizar los roles de la tabla de TBL_REG_USU_ROL
Autor		:	Julian Diaz 
Fecha		:	2025/10
Empresa		:	TCM PARTNERS
Ejecucion	: 	EXEC dbo.PRC_ACTUALIZAR_ROL		 
Ejemplo		:	
Nota		: 	Se excluyen los acentos dentro de este documento
*******************************************************************************************************
Descripcion	:
Autor		:
Fecha		: 
Empresa		: 
*/

	DECLARE @MENSAJE VARCHAR(1000)

    BEGIN TRY
        IF NOT EXISTS (SELECT 1 FROM dbo.TBL_REG_USU_ROL WITH (NOLOCK) WHERE ROL = @ROL )
        BEGIN
			SELECT _MESSAGE_ = 'Mensaje','El Rol no se encuentra registrado.'
            RETURN;
        END


		  UPDATE dbo.TBL_REG_USU_ROL
            SET 
                ESTADO = @ESTADO,           
				ID_KONDOR_APP = @ID_KONDOR_APP
            WHERE ROL = @ROL;

	IF (@@ROWCOUNT  = 0)
	BEGIN
		SELECT _MESSAGE_='Mensaje'  ,'Ocurrio un error al actualizar el Rol. Contacte al equipo de soporte.'
		
	END
	ELSE
	BEGIN
		SELECT  _MESSAGE_='Mensaje','El Rol se actualizo correctamente.'
		--Limpiar pantalla
		SELECT _PROCEDURE_ = 'Limpiar_Pantalla' 
	
	END

	END TRY
	BEGIN CATCH
		SELECT _MESSAGE_ = 'Mensaje', 'Error en PRC_ACTUALIZAR_ROL: ' + ERROR_MESSAGE();
    END CATCH

END
GO

GRANT EXECUTE ON dbo.PRC_ACTUALIZAR_ROL TO PUBLIC
GO
PRINT '<<<<< END CREATING Stored Procedure - "Kustom.dbo.PRC_ACTUALIZAR_ROL" >>>>>'
GO

