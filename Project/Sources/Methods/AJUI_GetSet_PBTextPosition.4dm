//%attributes = {"invisible":true}
  // AJUI_GetSet_PBTextPosition ( $position_t ) -> return
  //
  // $position_t : (text) position
  // return : (text) (return) return current text position
  //
  // Getter and setter for the text position

#DECLARE($param1 : Text) -> $result : Text

If (False)
	  // ----------------------------------------------------
	  // User name (OS): Gary Criblez
	  // Date and time: 05.06.19, 09:07:46
	  // ----------------------------------------------------
	  // Method: AJUI_GetSet_PBTextPosition
	  // Description
	  //  Available : top, middle and bottom
	  //
	  // ----------------------------------------------------
End if 

var $position_t : Text

If (Count parameters=0)
	$result:=This.text.position
Else 
	$position_t:=$param1
	This.text.position:=$position_t
End if 