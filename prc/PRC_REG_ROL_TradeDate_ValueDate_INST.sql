USE Kustom
GO
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
SET ANSI_WARNINGS ON
GO

PRINT '<<<<< START CREATING Stored Procedure - "Kustom.dbo.PRC_REG_ROL_TradeDate_ValueDate_INST" >>>>>'
GO
IF  EXISTS (SELECT * FROM sysobjects where id = object_id(N'dbo.PRC_REG_ROL_TradeDate_ValueDate_INST') and OBJECTPROPERTY(id, N'IsProcedure') = 1)
	DROP PROCEDURE dbo.PRC_REG_ROL_TradeDate_ValueDate_INST
	PRINT '<<<<< DROP Stored Procedure - "Kustom.dbo.PRC_REG_ROL_TradeDate_ValueDate_INST" >>>>>'
GO

CREATE PROC dbo.PRC_REG_ROL_TradeDate_ValueDate_INST(
	@Trade_id	 DATE
   ,@Value_id    DATE
 )
AS
BEGIN
/*
Descripcion :	Eventos
Autor		:	Julian Diaz
Fecha		:	2025-10
Empresa		:	TCM PARTNERS
Ejecucion	: 	
Ejemplo		:	
Nota		: 	Se excluyen los acentos dentro de este documento.
*/


   IF @Trade_id  IS NOT NULL AND @Value_id IS NULL
    BEGIN     
        SELECT  _VALUE_ = 'ForwardDeals-ValueDate', CONVERT(VARCHAR(20),@Trade_id,  103)
	
    END

   IF @Value_id IS NOT NULL
    BEGIN
        SELECT _VALUE_ = 'ForwardDeals-TradeDate', CONVERT(VARCHAR(20),@Value_id, 103)
	
    END

END
GO

GRANT EXECUTE ON Kustom.dbo.PRC_REG_ROL_TradeDate_ValueDate_INST TO PUBLIC
GO
PRINT '<<<<< END CREATING Stored Procedure - "Kustom.dbo.PRC_REG_ROL_TradeDate_ValueDate_INST" >>>>>'
GO

