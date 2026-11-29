

var $evt : Integer
$evt:=Form event code
Case of 
		
	: ($evt=On Load)
		
		Form.mycpb:=New object
		
		Form.mycpb:=AJUI_CircularProgressBar.new()
		Form.mycpb.animated(True)
		Form.mycpb.value(50)
		Form.mycpb.sizeAuto(False)
		
		Form.mycpb.name("circularPB_fo")
		
		HDI_drawItCircularPB
		
	: ($evt=On Data Change)
		
		HDI_drawItCircularPB
		
	: ($evt=On Close Box)
		
		
		Form.mycpb.abort()
		CANCEL
		
		
End case 


