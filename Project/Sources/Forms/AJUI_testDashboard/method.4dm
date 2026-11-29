var $evt : Integer
$evt:=Form event code
Case of 
		
	: ($evt=On Load)
		
		Form.mypb1:=New object
		Form.mypb1:=New AJUI_ProgressBar 
		Form.mypb1.PBAreaHeight(20)
		Form.mypb1.PBAreaWidth(400)
		Form.mypb1.PBPercentValue(0)
		Form.mypb1.PBTitle("Step 0/3")
		Form.mypb1.PBActivateAnimation(False)
		Form.mypb1.PBPictFormObjName("PB_fo1")
		Form.mypb1.LaunchProgressBar()
		
		Form.mycpb1:=New object
		Form.mycpb1:=New AJUI_CircularProgressBar 
		  //Form.mycpb1.CPBExternalRadius(70)
		Form.mycpb1.CPBPercentValue(0)
		Form.mycpb1.CPBActivateAnimation(True)
		Form.mycpb1.CPBPictFormObjName("circularPB_fo1")
		Form.mycpb1.LaunchCircularProgressBar()
		
		Form.mycpb2:=New object
		Form.mycpb2:=New AJUI_CircularProgressBar 
		  //Form.mycpb2.CPBExternalRadius(70)
		Form.mycpb1.CPBActivateAnimation(True)
		Form.mycpb2.CPBPercentValue(0)
		Form.mycpb2.CPBActivateAnimation(True)
		Form.mycpb2.CPBPictFormObjName("circularPB_fo2")
		Form.mycpb2.LaunchCircularProgressBar()
		
		Form.mycpb3:=New object
		Form.mycpb3:=New AJUI_CircularProgressBar 
		  //Form.mycpb3.CPBExternalRadius(70)
		Form.mycpb3.CPBActivateAnimation(True)
		Form.mycpb3.CPBPercentValue(0)
		Form.mycpb3.CPBPictFormObjName("circularPB_fo3")
		Form.mycpb3.LaunchCircularProgressBar()
		
		
	: ($evt=On Close Box)
		
		Form.mypb1.StopPBProcess()
		Form.mycpb1.StopCPBProcess()
		Form.mycpb2.StopCPBProcess()
		Form.mycpb3.StopCPBProcess()
		CANCEL
		
		
End case 