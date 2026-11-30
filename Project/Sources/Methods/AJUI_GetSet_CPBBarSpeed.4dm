//%attributes = {"invisible":true}
  // AJUI_GetSet_CPBBarSpeed ( $barSpeed_r ) -> return
  //
  // $barSpeed_r : (real) speed
  // return : (real) (return) return current speed
  //
  // Getter and setter for the speed of the animations

#DECLARE($param1 : Real) -> $result : Real

If (False)
	  // ----------------------------------------------------
	  // User name (OS): Gary Criblez
	  // Date and time: 28.05.19, 14:03:14
	  // ----------------------------------------------------
	  // Method: AJUI_GetSet_CPBBarSpeed
	  // Description
	  // 
	  //
	  // ----------------------------------------------------
End if 


var $barSpeed_r : Real

If (Count parameters=0)
	$result:=This.cpb.bar.speed
Else 
	$barSpeed_r:=$param1
	If ($barSpeed_r>0) & ($barSpeed_r<=10)
		This.cpb.bar.speed:=$barSpeed_r
	End if 
End if 

