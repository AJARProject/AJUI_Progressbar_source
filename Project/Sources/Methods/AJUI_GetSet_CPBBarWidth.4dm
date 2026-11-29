//%attributes = {"invisible":true}
  // AJUI_GetSet_CPBBarWidth ( $width_l ) -> return
  //
  // $width_l : (longint) width
  // return : (longint) (return) return current bar width
  //
  // Getter and setter for the bar width

#DECLARE($param1 : Integer) -> $result : Integer

If (False)
	  // ----------------------------------------------------
	  // User name (OS): Gary Criblez
	  // Date and time: 28.05.19, 14:00:56
	  // ----------------------------------------------------
	  // Method: AJUI_GetSet_CPBBarWidth
	  // Description
	  // 
	  //
	  // ----------------------------------------------------
End if 

var $width_l : Integer

If (Count parameters=0)
	$result:=This.cpb.bar.width
Else 
	$width_l:=$param1
	If ($width_l>=0)
		This.cpb.bar.width:=$width_l
	End if 
End if 
