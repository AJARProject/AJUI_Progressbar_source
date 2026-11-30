
var $self : Pointer
Form.mycpb.StopCPBProcess()
HDI_CPBRestoreText
Form.mycpb.CPBPercentValue(0)

$self:=OBJECT Get pointer(Object named;"runBarbershop_cb")

OBJECT SET TITLE($self->;"Launch BarberShop")
OBJECT SET RGB COLORS($self->;0x00FF;Background color none)