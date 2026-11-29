//%attributes = {"invisible":true}
  // AJUI_GetSet_CPBBarColor ( $BarColor_t ) -> return
  //
  // $BarColor_t : (text) color
  // return : (text) (return) return current bar color
  //
  // Getter and setter for the bar color

#DECLARE($param1 : Text) -> $result : Text

If (False)
	  // ----------------------------------------------------
	  // User name (OS): Gary Criblez
	  // Date and time: 28.05.19, 14:01:53
	  // ----------------------------------------------------
	  // Method: AJUI_GetSet_CPBBarColor
	  // Description
	  // 
	  //
	  // ----------------------------------------------------
End if 


var $BarColor_t : Text

If (Count parameters=0)
	$result:=This.cpb.bar.color
Else 
	$BarColor_t:=$param1
	If ($BarColor_t#"")
		This.cpb.bar.color:=$BarColor_t
	Else 
		This.cpb.bar.color:="none"
	End if 
End if 
