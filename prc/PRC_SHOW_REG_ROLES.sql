USE Kustom
GO
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
SET ANSI_WARNINGS ON
GO

PRINT '<<<<< START CREATING Stored Procedure - "Kustom. dbo.PRC_SHOW_REG_ROLES" >>>>>'
GO

IF EXISTS (SELECT * FROM sysobjects WHERE id = object_id(N'dbo.PRC_SHOW_REG_ROLES') AND OBJECTPROPERTY(id, N'IsProcedure') = 1)
    DROP PROCEDURE  dbo.PRC_SHOW_REG_ROLES
    PRINT '<<<<< DROP Stored Procedure - "Kustom. dbo.PRC_SHOW_REG_ROLES" >>>>>'
GO

CREATE PROCEDURE dbo.PRC_SHOW_REG_ROLES
AS
BEGIN

	SET NOCOUNT ON
/*
Descripcion :	
Autor		:	* Julian Diaz *
Fecha		:	2025/10
Empresa		:	TCM PARTNERS
Ejecucion	: 	
Ejemplo		:	
Nota		: 	Se excluyen los acentos dentro de este documento
******************************************************************************************************
Descripcion	:
Autor		:
Fecha		: 
Empresa		: 
*/

	IF EXISTS(SELECT * FROM TBL_REG_USU_ROL WITH (NOLOCK))
    BEGIN

       SELECT  _SHOW_ = 'ELIMINAR'
       SELECT   _SHOW_ = 'ACTUALIZAR'

    END
    ELSE
    BEGIN

		SELECT _HIDE_ = 'ELIMINAR'
		SELECT _HIDE_ = 'ACTUALIZAR'
		SELECT _READ_WRITE_ ='ROL'
		
    END
END
GO

GRANT EXECUTE ON  dbo.PRC_SHOW_REG_ROLES TO PUBLIC
GO
PRINT '<<<<< END CREATING Stored Procedure - "Kustom. dbo.PRC_SHOW_REG_ROLES" >>>>>'
GO
