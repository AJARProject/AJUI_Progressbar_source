//%attributes = {"invisible":true}
  // AJUI_GetSet_PBAreaWidth ( $width_l) -> return
  //
  // $width_l : (longint) width
  // return : (longint) (return) return current width
  //
  // Getter and setter for the width of the progressbar

#DECLARE($param1 : Integer) -> $result : Integer

If (False)
	  // ----------------------------------------------------
	  // User name (OS): Maurice Inzirillo
	  // Date and time: 27.04.19, 08:10:08
	  // ----------------------------------------------------
	  // Method: AJUI_GetSet_PBAreaWidth
	  // Description
	  // 
	  //
	  // Parameters
	  // ----------------------------------------------------
End if 

var $width_l : Integer

If (Count parameters=0)
	$result:=This.progressArea.width
Else 
	$width_l:=$param1
	If ($width_l>=0)
		This.progressArea.width:=$width_l
		
	End if 
End if 