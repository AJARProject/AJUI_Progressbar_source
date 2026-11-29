var $self : Pointer
var $evt : Integer
$self:=OBJECT Get pointer(Object current)

$evt:=Form event code
Case of 
		
	: ($evt=On Load)
		
		ARRAY TEXT($self->;0)
		APPEND TO ARRAY($self->;"none")
		APPEND TO ARRAY($self->;"Bold")
		APPEND TO ARRAY($self->;"Italic")
		APPEND TO ARRAY($self->;"Underline")
		APPEND TO ARRAY($self->;"Strikethrough")
		$self->:=2
		
	: ($evt=On Data Change)
		Form.mycpb.CPBFontStyle($self->{$self->})
		HDI_drawItCircularPB 
		
	: ($evt=On Clicked)
		Form.mycpb.CPBFontStyle($self->{$self->})
		HDI_drawItCircularPB 
		
End case 
