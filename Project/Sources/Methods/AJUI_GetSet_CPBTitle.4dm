//%attributes = {"invisible":true}
  // AJUI_GetSet_CPBTitle ( $title_t ) -> return
  //
  // $title_t : (text) new title 
  // return : (text) (return) return current title
  //
  // Getter and setter for the title label

#DECLARE($param1 : Text) -> $result : Text

If (False)
	  // ----------------------------------------------------
	  // User name (OS): Gary Criblez
	  // Date and time: 29.05.19, 15:08:08
	  // ----------------------------------------------------
	  // Method: AJUI_GetSet_CPBTitle
	  // Description
	  // 
	  //
	  // ----------------------------------------------------
End if 

var $title_t : Text

If (Count parameters=0)
	$result:=This.cpb.text.title
Else 
	$title_t:=$param1
	This.cpb.text.title:=$title_t
End if 