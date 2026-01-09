USE Kustom 
GO
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
SET ANSI_WARNINGS ON
GO
PRINT '<<<<< START CREATING TBL: kustom.dbo.TBL_KONDOR_APP " >>>>>' 
GO
IF  EXISTS (SELECT * FROM sysobjects where id = OBJECT_ID(N'dbo.TBL_KONDOR_APP ') and OBJECTPROPERTY(id, N'IsTable') = 1)
	DROP TABLE dbo.TBL_KONDOR_APP 
	PRINT '<<<<< DROP TBL - "Kustom.dbo.TBL_KONDOR_APP  >>>>>' 
	
/*
Descripcion :	Tabla encargada de almacenar información definida de Kondor_App
Autor		:	Julian Diaz
Fecha		:	2025/10
Empresa		:	TCM PARTNERS
Ejecucion	: 	SELECT * FROM dbo.TBL_KONDOR_APP 
Ejemplo		:	
Nota		: 	Se excluyen los acentos dentro de este documento.
*/

CREATE TABLE dbo.TBL_KONDOR_APP ( 

ID_KONDOR_APP INT IDENTITY(1, 1) PRIMARY KEY,
NOMBRE VARCHAR (50)

) 
GO


GRANT SELECT, INSERT, UPDATE, DELETE ON dbo.TBL_KONDOR_APP  TO PUBLIC 
GO
PRINT '<<<<< END CREATING TBL: Kustom.dbo.TBL_KONDOR_APP  >>>>>' 
GO