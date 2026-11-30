  //<Run 4DPop>
If (Not(Is compiled mode))
	
	ARRAY TEXT($tTxt_components;0x0000)
	COMPONENT LIST($tTxt_components)
	
	If (Find in array($tTxt_components;"4DPop")>0)
		
		EXECUTE METHOD("4DPop_Palette")
		
	End if 
End if 
  //</Run 4DPop>
