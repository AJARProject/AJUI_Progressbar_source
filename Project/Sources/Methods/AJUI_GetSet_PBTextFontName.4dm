//%attributes = {"invisible":true}
  // AJUI_GetSet_PBTextFontName ( $fontName_t ) -> return
  //
  // $fontName_t : (text) font name
  // return : (text) (return) return current font name
  //
  // Getter and setter for the font name

#DECLARE($param1 : Text) -> $result : Text

If (False)
	  // ----------------------------------------------------
	  // User name (OS): Gary Criblez
	  // Date and time: 24.05.19, 14:07:29
	  // ----------------------------------------------------
	  // Method: AJUI_GetSet_PBTextFontName
	  // Description
	  // 
	  //
	  // ----------------------------------------------------
End if 

var $fontName_t : Text

If (Count parameters=0)
	$result:=This.percent.font.name
Else 
	$fontName_t:=$param1
	This.percent.font.name:=$fontName_t
End if 
