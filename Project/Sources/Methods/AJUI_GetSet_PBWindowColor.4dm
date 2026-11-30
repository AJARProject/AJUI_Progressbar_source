//%attributes = {"invisible":true}
  // AJUI_GetSet_PBWindowColor ( $PBWindowColor_t ) -> return
  //
  // $PBWindowColor_t : (text) color
  // return : (text) (return) return current window BG color
  //
  // Getter and setter for the window background color

#DECLARE($param1 : Text) -> $result : Text

If (False)
	  // ----------------------------------------------------
	  // User name (OS): Gary Criblez
	  // Date and time: 24.05.19, 13:46:32
	  // ----------------------------------------------------
	  // Method: AJUI_GetSet_PBWindowColor
	  // Description
	  // 
	  //
	  // ----------------------------------------------------
End if 

var $PBWindowColor_t : Text

If (Count parameters=0)
	$result:=This.svgArea.windowBGColor
Else 
	$PBWindowColor_t:=$param1
	If ($PBWindowColor_t#"")
		This.svgArea.windowBGColor:=$PBWindowColor_t
	Else 
		This.svgArea.windowBGColor:="none"
	End if 
End if 