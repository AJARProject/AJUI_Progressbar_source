//%attributes = {"invisible":true}
  // AJUI_GetSet_CPBTextFontSize ( $fontSizePercent_l ) -> return
  //
  // $fontSizePercent_l : (longint) font size
  // return : (text) (longint) return current font size
  //
  // Getter and setter for the font size

#DECLARE($param1 : Integer) -> $result : Integer

If (False)
	  // ----------------------------------------------------
	  // User name (OS): Gary Criblez
	  // Date and time: 28.05.19, 14:29:21
	  // ----------------------------------------------------
	  // Method: AJUI_GetSet_CPBTextFontSize
	  // Description
	  // 
	  //
	  // ----------------------------------------------------
End if 

var $fontSizePercent_l : Integer

If (Count parameters=0)
	$result:=This.cpb.percent.font.size
Else 
	$fontSizePercent_l:=$param1
	If ($fontSizePercent_l>0) & ($fontSizePercent_l<=100)
		This.cpb.percent.font.size:=$fontSizePercent_l
	End if 
End if 