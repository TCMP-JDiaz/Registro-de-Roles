USE Kustom
GO
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
SET ANSI_WARNINGS ON
GO

PRINT '<<<<< START CREATING Stored Procedure - "Kustom.dbo.PRC_REG_ROL_CLEAR" >>>>>'
GO
IF  EXISTS (SELECT * FROM sysobjects where id = object_id(N'dbo.PRC_REG_ROL_CLEAR') and OBJECTPROPERTY(id, N'IsProcedure') = 1)
	DROP PROCEDURE dbo.PRC_REG_ROL_CLEAR
	PRINT '<<<<< DROP Stored Procedure - "Kustom.dbo.PRC_REG_ROL_CLEAR" >>>>>'
GO

CREATE PROC dbo.PRC_REG_ROL_CLEAR(@Trigger VARCHAR(20))
AS
BEGIN
/*
Descripcion :	Clear Custom windows objects( Field , and List)
Autor		:	Julian Diaz
Fecha		:	2025-10
Empresa		:	TCM PARTNERS
Ejecucion	: 	EXEC Kustom..PRC_REG_ROL_CLEAR 
Ejemplo		:	
Nota		: 	Se excluyen los acentos dentro de este documento.
*/


	SELECT _VALUE_ = 'ROL'			,' '
	SELECT _READ_WRITE_ ='ROL'
	SELECT _VALUE_ = 'ESTADO'   		,' '
	SELECT _VALUE_ = 'Id_Kondor_App'  ,' '

	SELECT _LIST_	= 'LISTAR_ROL', _LIST_CLEAR_ = ''

	IF @Trigger IN ('INSERTAR', 'ACTUALIZAR')
    	   SELECT _PROCEDURE_ = 'Listar_Reg_Rol'
	ELSE IF @Trigger = 'ELIMINAR'
	BEGIN
	    IF EXISTS (SELECT 1 FROM Kustom.dbo.TBL_REG_USU_ROL WITH (NOLOCK))
	       BEGIN 		 
				SELECT _PROCEDURE_ = 'Listar_Reg_Rol' 
		   END
		   ELSE 
		   BEGIN
				SELECT _PROCEDURE_ = 'Validar_Botones'
		   END
	END
END

GO
GRANT EXECUTE ON Kustom.dbo.PRC_REG_ROL_CLEAR TO PUBLIC
GO
PRINT '<<<<< END CREATING Stored Procedure - "Kustom.dbo.PRC_REG_ROL_CLEAR" >>>>>'
GO