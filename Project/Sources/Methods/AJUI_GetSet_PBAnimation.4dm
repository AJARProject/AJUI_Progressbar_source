//%attributes = {"invisible":true}
// AJUI_GetSet_PBAnimation ( $activateAnimation_b } ) -> return
//
// $activateAnimation_b : (boolean) set animation
// return : (boolean) (return) return current value
//
// Getter and setter method to activate/inactivate the animation

#DECLARE($param1 : Boolean) -> $result : Boolean

If (False)
	// ----------------------------------------------------
	// User name (OS): Gary Criblez
	// Date and time: 03.06.19, 15:38:18
	// ----------------------------------------------------
	// Method: AJUI_GetSet_PBAnimation
	// Description
	// 
	//
	// ----------------------------------------------------
End if 

var $activateAnimation_b : Boolean

If (Count parameters=0)
	$result:=This.percent.animated
Else 
	$activateAnimation_b:=$param1
	This.percent.animated:=$activateAnimation_b
End if 