//%attributes = {"invisible":true}
  // AJUI_GetSet_PBBarColor ( $BarColor_t ) -> return
  //
  // $BarColor_t : (text) color
  // return : (text) (return) return current bar color
  //
  // Getter and setter for the bar color

#DECLARE($param1 : Text) -> $result : Text

If (False)
	  // ----------------------------------------------------
	  // User name (OS): Gary Criblez
	  // Date and time: 24.05.19, 13:50:54
	  // ----------------------------------------------------
	  // Method: AJUI_GetSet_PBBarColor
	  // Description
	  // 
	  //
	  // ----------------------------------------------------
End if 

var $barColor_t : Text

If (Count parameters=0)
	$result:=This.bar.color
Else 
	$barColor_t:=$param1
	If ($barColor_t#"")
		This.bar.color:=$barColor_t
	Else 
		This.bar.color:="none"
	End if 
End if 
