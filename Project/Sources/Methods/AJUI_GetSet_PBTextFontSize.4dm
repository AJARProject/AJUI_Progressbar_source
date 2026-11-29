//%attributes = {"invisible":true}
  // AJUI_GetSet_PBTextFontSize ( $fontSize_l ) -> return
  //
  // $fontSize_l : (longint) font size
  // return : (text) (longint) return current font size
  //
  // Getter and setter for the font size

#DECLARE($param1 : Integer) -> $result : Integer

If (False)
	  // ----------------------------------------------------
	  // User name (OS): Gary Criblez
	  // Date and time: 24.05.19, 14:36:01
	  // ----------------------------------------------------
	  // Method: AJUI_GetSet_PBTextFontSize
	  // Description
	  // 
	  //
	  // ----------------------------------------------------
End if 

var $fontSize_l : Integer

If (Count parameters=0)
	$result:=This.percent.font.size
Else 
	$fontSize_l:=$param1
	If ($fontSize_l>0)
		This.percent.font.size:=$fontSize_l
	End if 
End if 
