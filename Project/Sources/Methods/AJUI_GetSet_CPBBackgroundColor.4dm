//%attributes = {"invisible":true}
  // AJUI_GetSet_CPBBackgroundColor ( $BGColor_t ) -> return
  //
  // $BGColor_t : (text) Color
  // return : (text) (return) return current BG Color
  //
  // Gettter and setter for the background color of the bar

#DECLARE($param1 : Text) -> $result : Text

If (False)
	  // ----------------------------------------------------
	  // User name (OS): Gary Criblez
	  // Date and time: 28.05.19, 13:57:02
	  // ----------------------------------------------------
	  // Method: AJUI_GetSet_CPBBackgroundColor
	  // Description
	  // 
	  //
	  // ----------------------------------------------------
End if 

var $BGColor_t : Text

If (Count parameters=0)
	$result:=This.cpb.bgBar.color
Else 
	$BGColor_t:=$param1
	If ($BGColor_t#"")
		This.cpb.bgBar.color:=$BGColor_t
	Else 
		This.cpb.bgBar.color:="none"
	End if 
End if 