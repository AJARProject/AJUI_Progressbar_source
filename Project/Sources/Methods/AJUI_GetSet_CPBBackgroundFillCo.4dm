//%attributes = {"invisible":true}
  // AJUI_GetSet_CPBBackgroundFillCo ( $BGFillColor_t ) -> return
  //
  // $BGFillColor_t : (text) Color
  // return : (text) (return) return current fill color
  //
  // Gettter and setter for the internal background color 

#DECLARE($param1 : Text) -> $result : Text

If (False)
	  // ----------------------------------------------------
	  // User name (OS): Gary Criblez
	  // Date and time: 28.05.19, 13:59:47
	  // ----------------------------------------------------
	  // Method: AJUI_GetSet_CPBBackgroundFillCo
	  // Description
	  // 
	  //
	  // ----------------------------------------------------
End if 

var $BGFillColor_t : Text

If (Count parameters=0)
	$result:=This.cpb.bgBar.fillColor
Else 
	$BGFillColor_t:=$param1
	If ($BGFillColor_t#"")
		This.cpb.bgBar.fillColor:=$BGFillColor_t
	Else 
		This.cpb.bgBar.fillColor:="none"
	End if 
End if 