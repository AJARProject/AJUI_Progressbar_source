//%attributes = {"invisible":true}
  // AJUI_GetSet_CPBBarLinecap ( $linecap_t ) -> return
  //
  // $linecap_t : (text) linecap
  // return : (text) (return) return current linecap
  //
  // Getter and setter for the shape of the bar linecap

#DECLARE($param1 : Text) -> $result : Text

If (False)
	  // ----------------------------------------------------
	  // User name (OS): Gary Criblez
	  // Date and time: 28.05.19, 14:17:52
	  // ----------------------------------------------------
	  // Method: AJUI_GetSet_CPBBarLinecap
	  // Description
	  // Value available : butt, round and square
	  //
	  // ----------------------------------------------------
End if 


var $linecap_t : Text

If (Count parameters=0)
	$result:=This.cpb.bar.linecap
Else 
	$linecap_t:=$param1
	This.cpb.bar.linecap:=$linecap_t
End if 