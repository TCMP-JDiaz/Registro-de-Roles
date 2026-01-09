USE Kustom
GO
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
SET ANSI_WARNINGS ON
GO

PRINT '<<<<< START CREATING Stored Procedure - "Kustom.dbo.PRC_LISTAR_REG_ROL" >>>>>'
GO
IF  EXISTS (SELECT * FROM sysobjects where id = object_id(N'dbo.PRC_LISTAR_REG_ROL') and OBJECTPROPERTY(id, N'IsProcedure') = 1)
	DROP PROCEDURE dbo.PRC_LISTAR_REG_ROL
	PRINT '<<<<< DROP Stored Procedure - "Kustom.dbo.PRC_LISTAR_REG_ROL" >>>>>'
GO

CREATE PROC dbo.PRC_LISTAR_REG_ROL
AS
BEGIN

/*******************************************************************************************************************
Descripcion :	Procedimiento encargado de consultar la información del campo tipo Lista de la CW REG_ROL.
Autor		:	Julian Diaz
Fecha		:	2024-02
Empresa		:	TCM PARTNERS
Ejecucion	: 	EXEC dbo.PRC_LISTAR_REG_ROL;
Ejemplo		:	
Nota		: 	Se excluyen los acentos dentro de este documento.
*********************************************************************************************************************
Descripcion	: 
Autor		: 
Fecha		: 
Empresa		: 

*/

DECLARE @REG_USU_ROL TABLE(
[ID_ROL] INT,
[ROL] VARCHAR(50),
[ESTADO] CHAR(1),
[NOMBRE] VARCHAR(50)

)
INSERT INTO	@REG_USU_ROL(
[ID_ROL],
[ROL],
[ESTADO],
[NOMBRE] 
)
SELECT
R.[ID_ROL],
R.[ROL],
R.[ESTADO],
K.NOMBRE

FROM Kustom.dbo.TBL_REG_USU_ROL R
INNER JOIN  Kustom.dbo.TBL_KONDOR_APP K
	ON R.ID_KONDOR_APP = K.ID_KONDOR_APP


IF NOT EXISTS(SELECT 1 FROM @REG_USU_ROL)
BEGIN
	SELECT _MESSAGE_ = 'Mensaje','No hay Rol registrados'
	SELECT _PROCEDURE_ = 'Validar_Bonotes'
	RETURN;
END

SELECT _LIST_	= 'LISTAR_ROL', _LIST_CLEAR_ = ''
SELECT _LIST_	= 'LISTAR_ROL', _LIST_COLOR_COLUMN_ = 4,'Rol','Estado','ID_Kondor'


DECLARE	
		 @Data1		INT
		,@Data2		VARCHAR(50)
		,@Data3		CHAR(1)
		,@Data4		VARCHAR(50)
				
DECLARE	@x1			INT, 
		@Contador	INT

SELECT	@x1 = 1
SELECT	@Contador = COUNT(*) FROM @REG_USU_ROL

WHILE @x1 <= @Contador
BEGIN

	SET 
	ROWCOUNT	@x1
		
	SELECT
		 @Data1	= ID_ROL
		,@Data2	= ROL
		,@Data3	= ESTADO
		,@Data4	= NOMBRE
		
	
	FROM @REG_USU_ROL
	ORDER BY ID_ROL DESC
	
	SET 
	ROWCOUNT	0
	
	SELECT _LIST_	= 'LISTAR_ROL', _LIST_COLOR_INSERT_ = @Data1,'White','Black',4,@Data2,@Data3,@Data4
								
SET	@x1 = @x1 + 1
END
SELECT _PROCEDURE_ = 'Validar_Bonotes'
END

GO
GRANT EXECUTE ON Kustom.dbo.PRC_LISTAR_REG_ROL TO PUBLIC
GO
PRINT '<<<<< END CREATING Stored Procedure - "Kustom.dbo.PRC_LISTAR_REG_ROL" >>>>>'
GO
