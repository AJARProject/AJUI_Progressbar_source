//%attributes = {"invisible":true}
  // AJUI_GetSet_CPBRadius ( $radius_l ) -> return
  //
  // $radius_l : (longint) radius size
  // return : (longint) (return) return current radius size
  //
  // Getter and setter for the size of the radius of the CPB

#DECLARE($param1 : Integer) -> $result : Integer

If (False)
	  // ----------------------------------------------------
	  // User name (OS): Gary Criblez
	  // Date and time: 28.05.19, 13:42:17
	  // ----------------------------------------------------
	  // Method: AJUI_GetSet_CPBRadius
	  // Description
	  // 
	  //
	  // ----------------------------------------------------
End if 

var $radius_l : Integer

If (Count parameters=0)
	$result:=This.cpb.radius
Else 
	$radius_l:=$param1
	If ($radius_l>=0)
		This.cpb.radius:=$radius_l
	End if 
End if 