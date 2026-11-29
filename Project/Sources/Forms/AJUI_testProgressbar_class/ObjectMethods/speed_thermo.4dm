

var $evt : Integer
$evt:=Form event code
Case of 
	: ($evt=On Clicked)
		If (Form.progressbar.bar.speed<=0)
			Form.progressbar.PBBarSpeed(1)
		End if 
		
		If (Form.progressbar.bar.speed>10)
			Form.progressbar.PBBarSpeed(10)
		End if 
End case 
