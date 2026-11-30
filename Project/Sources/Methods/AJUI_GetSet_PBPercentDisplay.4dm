//%attributes = {"invisible":true}
  // AJUI_GetSet_PBPercentDisplay ($displayPercent_b ) -> return
  //
  // $displayPercent_b : (boolean) show/hide
  // return : (boolean) (return) return current value
  //
  // Getter and setter to show/hide the the title 

#DECLARE($param1 : Boolean) -> $result : Boolean

If (False)
	  // ----------------------------------------------------
	  // User name (OS): Gary Criblez
	  // Date and time: 24.05.19, 14:04:10
	  // ----------------------------------------------------
	  // Method: AJUI_GetSet_PBPercentDisplay
	  // Description
	  // 
	  //
	  // ----------------------------------------------------
End if 

var $displayPercent_b : Boolean

If (Count parameters=0)
	$result:=This.percent.display
Else 
	$displayPercent_b:=$param1
	This.percent.display:=$displayPercent_b
End if 