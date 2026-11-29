//%attributes = {"invisible":true}
  // AJUI_GetSet_PBBorderSize ( $PBBorderSize_l ) -> return
  //
  // $PBBorderSize_l : (longint) size
  // return : (longint) (return) return current Border size
  //
  // Gettter and setter for the border size of the progress area

#DECLARE($param1 : Integer) -> $result : Integer

If (False)
	  // ----------------------------------------------------
	  // User name (OS): Maurice Inzirillo
	  // Date and time: 27.04.19, 08:10:08
	  // ----------------------------------------------------
	  // Method: AJUI_GetSet_PBBorderSize
	  // Description
	  // 
	  //
	  // Parameters
	  // ----------------------------------------------------
End if 

var $PBBorderSize_l : Integer

If (Count parameters=0)
	$result:=This.progressArea.borderSize
Else 
	$PBBorderSize_l:=$param1
	If ($PBBorderSize_l>=0)
		This.progressArea.borderSize:=$PBBorderSize_l
	End if 
End if 