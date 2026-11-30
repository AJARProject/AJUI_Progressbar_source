//%attributes = {"invisible":true}
// AJUI_GetSet_PBPercentValue ( $percentValue_r ) -> return
//
// $percentValue_r : (real) value between 0 and 100
// return : (real) (return) return current percent value
//
// Getter and Setter of the percent value for the bar

#DECLARE($param1 : Real) -> $result : Real

If (False)
	// ----------------------------------------------------
	// User name (OS): Gary Criblez
	// Date and time: 24.05.19, 14:41:49
	// ----------------------------------------------------
	// Method: AJUI_GetSet_PBPercentValue
	// Description
	// 
	//
	// ----------------------------------------------------
End if 

var $percentValue_r : Real

If (Count parameters=0)
	$result:=This.percent.value.current
Else 
	$percentValue_r:=$param1
	
	Case of 
		: ($percentValue_r>=0) & ($percentValue_r<=100)
			This.percent.value.current:=$percentValue_r
			
		: ($percentValue_r>100)
			This.percent.value.current:=100
			
		Else   // implicit condition for -> ($percentValue_r<0)
			This.percent.value.current:=0
			
	End case 
	
End if 