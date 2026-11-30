//%attributes = {"invisible":true}
  // AJUI_GetSet_PBBGColor ( $PBBGColor_t ) -> return
  //
  // $PBBGColor_t : (text) Color
  // return : (text) (return) return current BG Color
  //
  // Getter and setter for the background color of the progress area

#DECLARE($param1 : Text) -> $result : Text

If (False)
	  // ----------------------------------------------------
	  // User name (OS): Maurice Inzirillo
	  // Date and time: 27.04.19, 08:15:23
	  // ----------------------------------------------------
	  // Method: AJUI_GetSet_PBBGColor
	  // Description
	  // 
	  //
	  // Parameters
	  // ----------------------------------------------------
End if 



var $PBBGColor_t : Text

If (Count parameters=0)
	$result:=This.progressArea.backgroundColor
Else 
	$PBBGColor_t:=$param1
	If ($PBBGColor_t#"")
		This.progressArea.backgroundColor:=$PBBGColor_t
	Else 
		This.progressArea.backgroundColor:="none"
	End if 
End if 