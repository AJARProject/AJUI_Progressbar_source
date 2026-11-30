
Case of 
	: (Form event code=On Clicked)
		
		Form.mypb1.PBPercentValue(33)
		Form.mypb1.PBTitle("Step 1/3")
		Form.mypb1.LaunchProgressBar()
		
		Form.mycpb1.CPBPercentValue(60)
		Form.mycpb1.LaunchCircularProgressBar()
		
		Form.mycpb2.CPBPercentValue(30)
		Form.mycpb2.LaunchCircularProgressBar()
		
		Form.mycpb3.CPBPercentValue(10)
		Form.mycpb3.LaunchCircularProgressBar()
		
		
End case 