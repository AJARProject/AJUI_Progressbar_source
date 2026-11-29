//%attributes = {"invisible":true}
// AJUI_GetSet_CPBAnimation ( $activateAnimation_b ) -> return
//
// $activateAnimation_b : (boolean) set animation
// return : (boolean) (return) return current value
//
// Getter and setter method to activate/inactivate the animation

#DECLARE($param1 : Boolean) -> $result : Boolean

If (False)
	// ----------------------------------------------------
	// User name (OS): Gary Criblez
	// Date and time: 03.06.19, 15:36:59
	// ----------------------------------------------------
	// Method: AJUI_GetSet_CPBAnimation
	// Description
	// 
	//
	// ----------------------------------------------------
End if 


var $activateAnimation_b : Boolean

If (Count parameters=0)
	$result:=This.cpb.percent.animated
Else 
	$activateAnimation_b:=$param1
	This.cpb.percent.animated:=$activateAnimation_b
End if 