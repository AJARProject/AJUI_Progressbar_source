//%attributes = {"invisible":true}
  // AJUI_GetSet_CPBTextFontColor ( $FontColor_t ) -> return
  //
  // $FontColor_t : (text) color
  // return : (text) (return) return current font color
  //
  // Getter and setter for the font color

#DECLARE($param1 : Text) -> $result : Text

If (False)
	  // ----------------------------------------------------
	  // User name (OS): Gary Criblez
	  // Date and time: 28.05.19, 14:30:35
	  // ----------------------------------------------------
	  // Method: AJUI_GetSet_CPBTextFontColor
	  // Description
	  // 
	  //
	  // ----------------------------------------------------
End if 

var $FontColor_t : Text

If (Count parameters=0)
	$result:=This.cpb.percent.font.color
Else 
	$FontColor_t:=$param1
	If ($FontColor_t#"")
		This.cpb.percent.font.color:=$FontColor_t
	Else 
		This.cpb.percent.font.color:="none"
	End if 
End if 