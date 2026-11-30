//%attributes = {"invisible":true}
// HDI_CPBRestoreText ( )
//
// Lab (AJUI_testCircularPB and AJUI_testCircularPB_class): the barbershop button
// replaces the title/subtitle with "Please"/"Wait". This method puts back the
// texts saved in Form.cpbTextBeforeBarberShop ("$value_l" / "%" by default),
// otherwise the percentage is no longer displayed by the next "Launch CPB".
// It also resets the barbershop button.

var $self : Pointer

If (Form.cpbTextBeforeBarberShop#Null)
	Form.mycpb.cpb.text.title:=Form.cpbTextBeforeBarberShop.title
	Form.mycpb.cpb.text.subtitle:=Form.cpbTextBeforeBarberShop.subtitle
	Form.cpbTextBeforeBarberShop:=Null
End if 

$self:=OBJECT Get pointer(Object named; "runBarbershop_cb")
OBJECT SET TITLE($self->; "Launch BarberShop")
OBJECT SET RGB COLORS($self->; 0x00FF; Background color none)
