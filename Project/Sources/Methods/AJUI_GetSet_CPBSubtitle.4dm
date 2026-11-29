//%attributes = {"invisible":true}
  // AJUI_GetSet_CPBSubtitle ($subtitle_t ) -> return
  //
  // $subtitle_t : (text) new subtitle
  // return : (text) (return) return subtitle
  //
  // Getter and setter for the label of the subtitle

#DECLARE($param1 : Text) -> $result : Text

If (False)
	  // ----------------------------------------------------
	  // User name (OS): Gary Criblez
	  // Date and time: 29.05.19, 15:08:13
	  // ----------------------------------------------------
	  // Method: AJUI_GetSet_CPBSubtitle
	  // Description
	  // 
	  //
	  // ----------------------------------------------------
End if 

var $subtitle_t : Text

If (Count parameters=0)
	$result:=This.cpb.text.subtitle
Else 
	$subtitle_t:=$param1
	This.cpb.text.subtitle:=$subtitle_t
End if 