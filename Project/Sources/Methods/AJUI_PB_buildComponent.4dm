//%attributes = {}
  // AJUI_PB_buildComponent (  )
  //
  //
  // This method generates a version of the component

var $pos : Integer
If (False)
	  // ----------------------------------------------------
	  // User name (OS): Gary Criblez
	  // Date and time: 11.02.19, 15:23:23
	  // @private
	  // ----------------------------------------------------
	  // Method: AJUI_PB_buildComponent
	  // Description
	  // 
	  //
	  // ----------------------------------------------------
End if 

ARRAY TEXT($_list_components;0)

COMPONENT LIST($_list_components)

$pos:=Find in array($_list_components;"AJUI_Version")

If ($pos>0)
	EXECUTE METHOD("AJUI_BuildComponent";*;"AJUI_ProgressBar_Info")
End if 