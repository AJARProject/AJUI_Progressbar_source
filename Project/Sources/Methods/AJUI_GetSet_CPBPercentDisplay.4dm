//%attributes = {"invisible":true}
  // AJUI_GetSet_CPBPercentDisplay ( $displayPercent_b ) -> return
  //
  // $displayPercent_b : (boolean) show/hide
  // return : (boolean) (return) return current value
  //
  // Getter and setter to show/hide the the title and subtitle

#DECLARE($param1 : Boolean) -> $result : Boolean

If (False)
	  // ----------------------------------------------------
	  // User name (OS): Gary Criblez
	  // Date and time: 28.05.19, 14:25:43
	  // ----------------------------------------------------
	  // Method: AJUI_GetSet_CPBPercentDisplay
	  // Description
	  // 
	  //
	  // ----------------------------------------------------
End if 

var $displayPercent_b : Boolean

If (Count parameters=0)
	$result:=This.cpb.percent.display
Else 
	$displayPercent_b:=$param1
	This.cpb.percent.display:=$displayPercent_b
End if 