//%attributes = {"invisible":true}
  // AJUI_GetSet_CPBBackgroundwidth ($width_l ) -> return
  //
  // $width_l : (longint) width
  // return : (longint) (return) return curent BG width
  //
  // Getter and setter for the the width of the background

#DECLARE($param1 : Integer) -> $result : Integer

If (False)
	  // ----------------------------------------------------
	  // User name (OS): Gary Criblez
	  // Date and time: 28.05.19, 13:54:46
	  // ----------------------------------------------------
	  // Method: AJUI_GetSet_CPBBackgroundwidth
	  // Description
	  // 
	  //
	  // ----------------------------------------------------
End if 

var $width_l : Integer

If (Count parameters=0)
	$result:=This.cpb.bgBar.width
Else 
	$width_l:=$param1
	If ($width_l>=0)
		This.cpb.bgBar.width:=$width_l
	End if 
End if 
