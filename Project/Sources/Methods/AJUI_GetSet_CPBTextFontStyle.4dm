//%attributes = {"invisible":true}
  // AJUI_GetSet_CPBTextFontStyle ( $fontStyle_t ) -> return
  //
  // $fontStyle_t : (text) font style
  // return : (text) (return) return current font style
  //
  // Getter and setter for the font style

#DECLARE($param1 : Text) -> $result : Text

If (False)
	  // ----------------------------------------------------
	  // User name (OS): Gary Criblez
	  // Date and time: 28.05.19, 14:35:55
	  // ----------------------------------------------------
	  // Method: AJUI_GetSet_CPBTextFontStyle
	  // Description
	  // Available : bold, italic, underline, strikethrough
	  //
	  // ----------------------------------------------------
End if 


var $fontStyle_t : Text

If (Count parameters=0)
	$result:=This.cpb.percent.font.style
Else 
	$fontStyle_t:=$param1
	This.cpb.percent.font.style:=$fontStyle_t
End if 
