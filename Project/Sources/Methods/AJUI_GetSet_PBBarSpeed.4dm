//%attributes = {"invisible":true}
  // AJUI_GetSet_PBBarSpeed ( $barSpeed_r ) -> return
  //
  // $barSpeed_r : (real) speed
  // return : (real) (return) return current speed
  //
  // Getter and setter for the speed of the animations

#DECLARE($param1 : Real) -> $result : Real

If (False)
	  // ----------------------------------------------------
	  // User name (OS): Gary Criblez
	  // Date and time: 24.05.19, 14:51:21
	  // ----------------------------------------------------
	  // Method: AJUI_GetSet_PBBarSpeed
	  // Description
	  // 
	  //
	  // ----------------------------------------------------
End if 


var $barSpeed_r : Real

If (Count parameters=0)
	$result:=This.bar.speed
Else 
	$barSpeed_r:=$param1
	If ($barSpeed_r>0) & ($barSpeed_r<=10)
		This.bar.speed:=$barSpeed_r
	End if 
End if 

