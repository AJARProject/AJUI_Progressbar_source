//%attributes = {"invisible":true}
  // AJUI_GetSet_CPBTextFontName ( $fontName_t ) -> return
  //
  // $fontName_t : (text) font name
  // return : (text) (return) return current font name
  //
  // Getter and setter for the font name

#DECLARE($param1 : Text) -> $result : Text

If (False)
	  // ----------------------------------------------------
	  // User name (OS): Gary Criblez
	  // Date and time: 28.05.19, 14:28:23
	  // ----------------------------------------------------
	  // Method: AJUI_GetSet_CPBTextFontName
	  // Description
	  // 
	  //
	  // ----------------------------------------------------
End if 

var $fontName_t : Text

If (Count parameters=0)
	$result:=This.cpb.percent.font.name
Else 
	$fontName_t:=$param1
	This.cpb.percent.font.name:=$fontName_t
End if 
