
var $self : Pointer
Form.mycpb.abort()
HDI_CPBRestoreText
Form.mycpb.value(0)

$self:=OBJECT Get pointer(Object named;"runBarbershop_cb")

OBJECT SET TITLE($self->;"Launch BarberShop")
OBJECT SET RGB COLORS($self->;0x00FF;Background color none)