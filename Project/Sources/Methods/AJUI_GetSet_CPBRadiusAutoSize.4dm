//%attributes = {"invisible":true}
  // AJUI_GetSet_CPBRadiusAutoSize ( $autoSize ) -> return
  //
  // $autoSize : (boolean) auto sized radius
  // return : (boolean) (return) return current mode
  //
  // Getter and setter to activate/inactivate the calculation of the radius based on the form object size

#DECLARE($param1 : Boolean) -> $result : Boolean

If (False)
	  // ----------------------------------------------------
	  // User name (OS): Gary Criblez
	  // Date and time: 21.06.19, 13:52:23
	  // ----------------------------------------------------
	  // Method: AJUI_GetSet_CPBRadiusAutoSize
	  // Description
	  // 
	  //
	  // ----------------------------------------------------
End if 


var $autoSize : Boolean

If (Count parameters=0)
	$result:=This.cpb.autoRadiusSize
Else 
	$autoSize:=$param1
	This.cpb.autoRadiusSize:=$autoSize
End if 
