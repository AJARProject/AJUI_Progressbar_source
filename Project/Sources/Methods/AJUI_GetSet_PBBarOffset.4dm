//%attributes = {"invisible":true}
  // AJUI_GetSet_PBBarOffset ( $offset_l ) -> return
  //
  // $offset_l : (longint) offset
  // return : (longint) (return) return current offset
  //
  // Getter and setter for the offset of the bar

#DECLARE($param1 : Real) -> $result : Real

If (False)
	  // ----------------------------------------------------
	  // User name (OS): Gary Criblez
	  // Date and time: 24.05.19, 13:54:26
	  // ----------------------------------------------------
	  // Method: AJUI_GetSet_PBBarOffset
	  // Description
	  // 
	  //
	  // ----------------------------------------------------
End if 

var $offset_l : Real

If (Count parameters=0)
	$result:=This.bar.offset
Else 
	$offset_l:=$param1
	If ($offset_l>=0)
		This.bar.offset:=$offset_l
	End if 
End if 
