//%attributes = {"invisible":true}
  // AJUI_GetSet_PBAreaHeight ( $height_l) -> return
  //
  // $height_l : (longint) height
  // return : (longint) (return) return current height
  //
  // Getter and setter for the height of the progressbar

#DECLARE($param1 : Integer) -> $result : Integer

If (False)
	  // ----------------------------------------------------
	  // User name (OS): Maurice Inzirillo
	  // Date and time: 27.04.19, 08:10:08
	  // ----------------------------------------------------
	  // Method: AJUI_GetSet_PBAreaHeight
	  // Description
	  // 
	  //
	  // Parameters
	  // ----------------------------------------------------
End if 

var $height_l : Integer

If (Count parameters=0)
	$result:=This.progressArea.height
Else 
	$height_l:=$param1
	If ($height_l>=0)
		This.progressArea.height:=$height_l
	End if 
End if 