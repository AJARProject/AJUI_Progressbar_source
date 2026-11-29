var $self : Pointer
var $evt : Integer
$self:=OBJECT Get pointer(Object current)

$evt:=Form event code
Case of 
		
	: ($evt=On Load)
		
		ARRAY TEXT($self->;0)
		APPEND TO ARRAY($self->;"top")
		APPEND TO ARRAY($self->;"middle")
		APPEND TO ARRAY($self->;"bottom")
		
		$self->:=2
		
	: ($evt=On Data Change)
		Form.progressbar.textPosition($self->{$self->})
		HDI_setPB_percent
		
	: ($evt=On Clicked)
		Form.progressbar.textPosition($self->{$self->})
		HDI_setPB_percent
		
End case 
