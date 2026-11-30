//%attributes = {"invisible":true}
  // AJUI_GetSet_CPBPercentValue ( $percentValue_r ) -> return
  //
  // $percentValue_r : (real) value between 0 and 100
  // return : (real) (return) return current percent value
  //
  // Getter and Setter of the percent value for the bar

#DECLARE($param1 : Real) -> $result : Real

If (False)
	  // ----------------------------------------------------
	  // User name (OS): Gary Criblez
	  // Date and time: 28.05.19, 14:26:53
	  // ----------------------------------------------------
	  // Method: AJUI_GetSet_CPBPercentValue
	  // Description
	  // 
	  //
	  // ----------------------------------------------------
End if 

var $percentValue_r : Real

If (Count parameters=0)
	$result:=This.cpb.percent.value.current
Else 
	$percentValue_r:=$param1
	If ($percentValue_r>=0) & ($percentValue_r<=100)
		This.cpb.percent.value.current:=$percentValue_r
	End if 
End if 
