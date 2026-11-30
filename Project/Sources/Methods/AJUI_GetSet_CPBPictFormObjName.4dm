//%attributes = {"invisible":true}
  // AJUI_GetSet_CPBPictFormObjName ( $pictFormObjName_t ) -> return
  //
  // $pictFormObjName_t : (text) picture form object name
  // return : (text) (return) return current form object
  //
  // Getter and setter for the name of the picture form object who receive the svg

#DECLARE($param1 : Text) -> $result : Text

If (False)
	  // ----------------------------------------------------
	  // User name (OS): Gary Criblez
	  // Date and time: 28.05.19, 15:28:38
	  // ----------------------------------------------------
	  // Method: AJUI_GetSet_CPBPictFormObjName
	  // Description
	  // 
	  //
	  // ----------------------------------------------------
End if 

var $pictFormObjName_t : Text

If (Count parameters=0)
	$result:=This.cpb.bar.pictureFormObjName
Else 
	$pictFormObjName_t:=$param1
	This.cpb.bar.pictureFormObjName:=$pictFormObjName_t
End if 