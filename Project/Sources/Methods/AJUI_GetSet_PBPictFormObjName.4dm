//%attributes = {"invisible":true}
  // AJUI_GetSet_PBPictFormObjName ( $pictFormObjName_t ) -> return
  //
  // $pictFormObjName_t : (text) picture form object name
  // return : (text) (return) return current form object
  //
  // Getter and setter for the name of the picture form object who receive the svg

#DECLARE($param1 : Text) -> $result : Text

If (False)
	  // ----------------------------------------------------
	  // User name (OS): Gary Criblez
	  // Date and time: 24.05.19, 13:58:56
	  // ----------------------------------------------------
	  // Method: AJUI_GetSet_PBPictFormObjName
	  // Description
	  // 
	  //
	  // ----------------------------------------------------
End if 

var $pictFormObjName_t : Text

If (Count parameters=0)
	$result:=This.bar.pictureFormObjName
Else 
	$pictFormObjName_t:=$param1
	This.bar.pictureFormObjName:=$pictFormObjName_t
End if 


