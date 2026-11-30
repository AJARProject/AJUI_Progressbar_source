
var $self : Pointer
var $instanceName_t : Text
var $evt : Integer
$self:=OBJECT Get pointer(Object current)
$evt:=Form event code
Case of 
	: ($evt=On Load)
		$self->:=1
		OBJECT SET TITLE($self->;"Launch BarberShop")
		OBJECT SET RGB COLORS($self->;0x00FF;Background color none)
		
	: ($evt=On Clicked)
		$instanceName_t:=Form.mycpb.CPBPictFormObjName()
		
		If (Storage.barbershop.run[$instanceName_t])
			OBJECT SET TITLE($self->;"Launch BarberShop")
			OBJECT SET RGB COLORS($self->;0x00FF;Background color none)
			Form.mycpb.StopCPBProcess()
			HDI_CPBRestoreText
		Else 
			OBJECT SET TITLE($self->;"Stop BarberShop")
			OBJECT SET RGB COLORS($self->;0x00FF0000;Background color none)
			If (Form.cpbTextBeforeBarberShop=Null)
				Form.cpbTextBeforeBarberShop:=New object("title"; Form.mycpb.CPBTitle(); "subtitle"; Form.mycpb.CPBSubtitle())
			End if 
			Form.mycpb.CPBTitle("Please")
			Form.mycpb.CPBSubtitle("Wait")
			Form.mycpb.LaunchCircularBarberShop()
		End if 
		
End case 

