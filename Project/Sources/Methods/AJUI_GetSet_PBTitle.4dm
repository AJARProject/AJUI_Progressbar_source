//%attributes = {"invisible":true}
  // AJUI_GetSet_PBTitle ( $title_t ) -> return
  //
  // $title_t : (text) new title 
  // return : (text) (return) return current title
  //
  // Getter and setter for the title label

#DECLARE($param1 : Text) -> $result : Text

If (False)
	  // ----------------------------------------------------
	  // User name (OS): Gary Criblez
	  // Date and time: 03.06.19, 16:02:56
	  // ----------------------------------------------------
	  // Method: AJUI_GetSet_PBTitle
	  // Description
	  // 
	  //
	  // ----------------------------------------------------
End if 

var $title_t : Text

If (Count parameters=0)
	$result:=This.text.title
Else 
	$title_t:=$param1
	This.text.title:=$title_t
End if 
