//%attributes = {"invisible":true}
  // AJUI_GetSet_PBCornerRadius ( $PBCornerRadius_l ) -> return
  //
  // $PBCornerRadius_l : (longint) corner radius
  // return : (longint) (return) return current corner radius
  //
  // Gettter and setter for the value of the corner radius of the progress area

#DECLARE($param1 : Integer) -> $result : Integer

If (False)
	  // ----------------------------------------------------
	  // User name (OS): Maurice Inzirillo
	  // Date and time: 27.04.19, 08:10:08
	  // ----------------------------------------------------
	  // Method: AJUI_GetSet_PBCornerRadius
	  // Description
	  // 
	  //
	  // Parameters
	  // ----------------------------------------------------
End if 

var $PBCornerRadius_l : Integer

If (Count parameters=0)
	$result:=This.progressArea.cornerRadius
Else 
	$PBCornerRadius_l:=$param1
	If ($PBCornerRadius_l>=0)
		This.progressArea.cornerRadius:=$PBCornerRadius_l
	End if 
End if 
