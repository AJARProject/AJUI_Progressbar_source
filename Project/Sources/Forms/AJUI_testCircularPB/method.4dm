

var $evt : Integer
$evt:=Form event code
Case of 
		
	: ($evt=On Load)
		
		Form.mycpb:=New object
		
		Form.mycpb:=New AJUI_CircularProgressBar 
		Form.mycpb.CPBActivateAnimation(True)
		Form.mycpb.CPBPercentValue(50)
		Form.mycpb.CPBRadiusAutoSize(False)
		
		Form.mycpb.CPBPictFormObjName("circularPB_fo")
		
		HDI_drawItCircularPB 
		
	: ($evt=On Data Change)
		
		HDI_drawItCircularPB 
		
	: ($evt=On Close Box)
		
		
		Form.mycpb.StopCPBProcess()
		CANCEL
		
		
End case 


