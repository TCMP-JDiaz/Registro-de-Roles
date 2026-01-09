/*-------------------------------------------------*/
/*--- Initialization Part -------------------------*/
/*-------------------------------------------------*/

USE kplus
go

/*-------------------------------------------------*/
/*--- Boxes export --------------------------------*/
/*-------------------------------------------------*/

/*------------------------------------------------- 
		REG_ROL.DealManager
---------------------------------------------------*/

/*
Descripcion :	Parte grafica Custom windows REG_ROL
Autor		:	Julian Diaz
Fecha		:	2025-10
Empresa		:	TCM PARTNERS
******************************************************************
Descripcion	: 
Autor		: 
Fecha		: 
Empresa		:
Tag			: 
*/

DECLARE @Codifiers_Id     int, 
  @ModuleId_ETOD         int, 
	@ETOD_Id  int, 
	@KdbTables_Id_ETOD     int 

IF NOT EXISTS 
(
	SELECT Codifiers_Id 
	FROM kplus..Codifiers
	WHERE  Codifiers_ShortName = 'REG_ROL' 
)
BEGIN 

	/* Search Next Id */ 
	BEGIN  TRAN 
		UPDATE kplus..GlobalDataId SET GlobalDataId = GlobalDataId + 1
		SELECT @Codifiers_Id = GlobalDataId FROM kplus..GlobalDataId 
	COMMIT TRAN 

	/* Insert new Codifiers in this DataBase */ 
	INSERT kplus..Codifiers VALUES ( 
		@Codifiers_Id,
		'REG_ROL',
		'REGISTRO DE ROLES'
	)

END 


SELECT @Codifiers_Id = Codifiers_Id 
FROM kplus..Codifiers 
WHERE  Codifiers_ShortName = 'REG_ROL' 


SELECT @ModuleId_ETOD = -1 
SELECT @ETOD_Id = @ModuleId_ETOD 
IF EXISTS 
(
	SELECT Codifiers_Id 
	FROM kplus..CustomWindow 
	WHERE  Codifiers_Id = @Codifiers_Id AND KdbTables_Id = @ETOD_Id AND TypeOfDealsOrigin = 'M' 
)
	DELETE kplus..CustomWindow 
	WHERE  Codifiers_Id = @Codifiers_Id AND KdbTables_Id = @ETOD_Id AND TypeOfDealsOrigin = 'M'


INSERT kplus..CustomWindow VALUES ( @Codifiers_Id, @ETOD_Id, 'M', 'Y', 'Kustom', 
'NEXT_Client:0
Name:REG_ROL
Action:@KdbTables_Id_ETOD
TOD_origin:M
Scrollbars:0
Width:500
Height:420
Order:0
ViewableWidth:800
ViewableHeight:498
Store:1
SendMsg:0
Seconds:0
Prolong:0
ReadOnly:0
Mandatory:0
TextCoherency:0
Color1:0
Color2:1
Color3:0
Display:0
NewHelpNaming:0
Size:1
Pricing:0
Hidden:0
ShareData:0
START_Inquiry:5
X:20
Y:375
Name:INSERTAR
Label:INSERTAR
Action:0
Procedure:Insertar_Rol
SendMsg:0
Color1:0
Color2:-1
Color3:0
CaretNumber:1
Panel:0
Size:8
Square:0
NEXT_Inquiry:0
X:114
Y:375
Name:ELIMINAR
Label:ELIMINAR
Action:0
Procedure:Eliminar_Rol
SendMsg:0
Color1:0
Color2:-1
Color3:0
CaretNumber:2
Panel:0
Size:8
Square:0
NEXT_Inquiry:0
X:210
Y:375
Name:CONSULTAR
Label:CONSULTAR
Action:0
Procedure:Consultar_Rol
SendMsg:0
Color1:0
Color2:-1
Color3:0
CaretNumber:3
Panel:0
Size:8
Square:0
NEXT_Inquiry:0
X:315
Y:375
Name:ACTUALIZAR
Label:ACTUALIZAR
Action:0
Procedure:Actualizar_Rol
SendMsg:0
Color1:0
Color2:-1
Color3:0
CaretNumber:4
Panel:0
Size:8
Square:0
NEXT_Inquiry:0
X:430
Y:375
Name:LISTAR
Label:LISTAR
Action:0
Procedure:Listar_Reg_Rol
SendMsg:0
Color1:0
Color2:-1
Color3:0
CaretNumber:5
Panel:0
Size:8
Square:0
START_Input:3
X:165
Y:31
Action:T
Width:20
Name:ROL
Label:Rol
SendMsg:0
Display:0
Sent:0
ReadOnly:0
Mandatory:0
AlignOnBox:1
Hidden:0
UpperCase:0
Color2:0
CaretNumber:6
Foreign:0
Panel:0
Size:8
Square:0
Selector:0
PanelHeight:0
NEXT_Input:0
X:165
Y:80
Action:S
Width:1
Name:ESTADO
Label:Estado
SendMsg:0
Display:0
Sent:0
ReadOnly:0
Mandatory:0
AlignOnBox:1
Hidden:0
UpperCase:-1
Color2:0
CaretNumber:7
Foreign:1
Length:2
Default:Y
Default:N
ChoiceDisp:0
ChoiceReplace:1
Panel:0
Size:8
Square:0
Selector:0
PanelHeight:0
NEXT_Input:0
X:463
Y:13
Action:T
Width:1
Name:Mensaje
SendMsg:0
Display:1
Sent:0
ReadOnly:0
Mandatory:0
AlignOnBox:0
Hidden:1
UpperCase:0
Color2:0
CaretNumber:9
Foreign:0
Panel:0
Size:8
Square:0
Selector:0
PanelHeight:0
START_Square:1
X:5
Y:5
Width:490
Height:180
Name:GE
Label:Gestion De Roles
Panel:0
Size:8
START_Help:1
X:103
Y:131
Procedure4:LISTAR_KONDOR_APP
Name:Kustom.dbo.TBL_KONDOR_APP
Label:Kondor_App
SendMsg:0
Selector:0
Procedure2:Listar_Kondor_App
Length:2
ReadOnly:0
Mandatory:0
AlignOnBox:0
Hidden:0
CaretNumber:8
PersList:0
Procedure5:Id_Kondor_App
Default:ID_KONDOR_APP
Action:I
Width:10
Display:0
Store:1
Sent:0
Foreign:0
UpperCase:0
Seconds:9999999999
Procedure5:Nombre_Kondor_App
Default:NOMBRE
Action:T
Width:10
Display:1
Store:0
Sent:0
Foreign:0
UpperCase:0
Panel:0
Size:8
Square:0
RiskSource:1
IndexType:I
START_List:1
X:11
Y:210
Procedure4:LISTAR_ROL
Label:Listar_Rol
Procedure:Listar_Reg_Rol
SendMsg:0
ReadOnly:0
CaretNumber:10
Height:130
Width:480
Name:LISTAR_ROL
Size:8
Panel:0
Square:0
START_Foreign:1
Name:ESTADO
START_Notify:0
START_Proc:6
Name:PRC_INSERTAR_ROL
Label:Insertar_Rol
Action:D
Length:3
Default:ROL
Default:ESTADO
Default:Id_Kondor_App
NEXT_Proc:0
Name:PRC_ELIMINAR_ROL
Label:Eliminar_Rol
Action:D
Length:1
Default:ROL
NEXT_Proc:0
Name:PRC_ACTUALIZAR_ROL
Label:Actualizar_Rol
Action:D
Length:3
Default:ROL
Default:ESTADO
Default:Id_Kondor_App
NEXT_Proc:0
Name:PRC_CONSULTAR_ROL
Label:Consultar_Rol
Action:D
Length:1
Default:ROL
NEXT_Proc:0
Name:PRC_LISTAR_KONDOR
Label:Listar_Kondor_App
Action:H
NEXT_Proc:0
Name:PRC_LISTAR_REG_ROL
Label:Listar_Reg_Rol
Action:D
', DEFAULT)


go

