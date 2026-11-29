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
		Form.progressbar.fontStyle($self->{$self->})
		HDI_setPB_percent
		
	: ($evt=On Clicked)
		Form.progressbar.fontStyle($self->{$self->})
		HDI_setPB_percent
		
End case 
