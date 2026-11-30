//%attributes = {"invisible":true}
  // AJUI_GetSet_PBTextFontColor ( $FontColor_t ) -> return
  //
  // $FontColor_t : (text) color
  // return : (text) (return) return current font color
  //
  // Getter and setter for the font color

#DECLARE($param1 : Text) -> $result : Text

If (False)
	  // ----------------------------------------------------
	  // User name (OS): Gary Criblez
	  // Date and time: 07.06.19, 11:04:37
	  // ----------------------------------------------------
	  // Method: AJUI_GetSet_PBTextFontColor
	  // Description
	  // 
	  //
	  // ----------------------------------------------------
End if 

var $FontColor_t : Text

If (Count parameters=0)
	$result:=This.percent.font.color
Else 
	$FontColor_t:=$param1
	If ($FontColor_t#"")
		This.percent.font.color:=$FontColor_t
	Else 
		This.percent.font.color:="none"
	End if 
End if 