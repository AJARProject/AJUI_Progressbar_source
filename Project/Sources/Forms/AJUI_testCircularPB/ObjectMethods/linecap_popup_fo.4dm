// Lab: popup arrays handled through a pointer ($ptr->{$ptr->}). The compiler cannot
// type these through the pointer (warnings 518.5 and 533.3); disabled locally.
//%W-518.5
//%W-533.3
var $linecap_popup_fo_ptr; $cbpBarLinecap_fo_ptr : Pointer
var $evt : Integer
$linecap_popup_fo_ptr:=OBJECT Get pointer(Object named;"linecap_popup_fo")
$cbpBarLinecap_fo_ptr:=OBJECT Get pointer(Object named;"cbpBarLinecap_fo")
$evt:=Form event code
Case of 
	: ($evt=On Load)
		$linecap_popup_fo_ptr->:=1
	: ($evt=On Data Change)
		Form.mycpb.CPBBarLinecap($linecap_popup_fo_ptr->{$linecap_popup_fo_ptr->})
		HDI_drawItCircularPB 
End case
//%W+533.3
//%W+518.5
