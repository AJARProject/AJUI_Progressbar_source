var $evt : Integer
$evt:=Form event code
Case of 
		
	: ($evt=On Load)
		
		Form.mypb1:=New object
		Form.mypb1:=New AJUI_ProgressBar 
		Form.mypb1.PBAreaHeight(30)
		Form.mypb1.PBTitle("Process 1")
		Form.mypb1.PBAreaWidth(400)
		Form.mypb1.PBPictFormObjName("PB_fo1")
		
		
		Form.mypb2:=New object
		Form.mypb2:=New AJUI_ProgressBar 
		Form.mypb2.PBAreaHeight(30)
		Form.mypb2.PBTitle("Process 2")
		Form.mypb2.PBAreaWidth(400)
		Form.mypb2.PBPictFormObjName("PB_fo2")
		
		
		Form.mypb3:=New object
		Form.mypb3:=New AJUI_ProgressBar 
		Form.mypb3.PBAreaHeight(30)
		Form.mypb3.PBTitle("Process 3")
		Form.mypb3.PBAreaWidth(400)
		Form.mypb3.PBPictFormObjName("PB_fo3")
		
		
		
		
		
	: ($evt=On Close Box)
		
		Form.mypb1.StopPBProcess()
		Form.mypb2.StopPBProcess()
		Form.mypb3.StopPBProcess()
		
		CANCEL
		
		
End case 