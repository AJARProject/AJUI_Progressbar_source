//%attributes = {"invisible":true}
  // AJUI_GetSet_PBBorderColor ( $PBBorderColor_t ) -> return
  //
  // $PBBorderColor_t : (text) Color
  // return : (text) (return) return current Border Color
  //
  // Getter and setter for the border color of the progress area

#DECLARE($param1 : Text) -> $result : Text

If (False)
	  // ----------------------------------------------------
	  // User name (OS): Maurice Inzirillo
	  // Date and time: 27.04.19, 08:15:23
	  // ----------------------------------------------------
	  // Method: AJUI_GetSet_PBBorderColor
	  // Description
	  // 
	  //
	  // Parameters
	  // ----------------------------------------------------
End if 

var $PBBorderColor_t : Text

If (Count parameters=0)
	$result:=This.progressArea.borderColor
Else 
	$PBBorderColor_t:=$param1
	If ($PBBorderColor_t#"")
		This.progressArea.borderColor:=$PBBorderColor_t
	Else 
		This.progressArea.borderColor:="none"
	End if 
End if 