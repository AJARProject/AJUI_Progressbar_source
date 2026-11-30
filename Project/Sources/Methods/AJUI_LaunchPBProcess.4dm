//%attributes = {"invisible":true}
// AJUI_LaunchPBProcess ( {  $windowRef_l } ) 
//
// $windowRef_l : (longint) (optional) form window ref
//
// Launcher method to draw the progressbar

#DECLARE($param1 : Integer)

If (False)
	// ----------------------------------------------------
	// User name (OS): Gary Criblez
	// Date and time: 27.05.19, 09:10:13
	// ----------------------------------------------------
	// Method: AJUI_LaunchPBProcess
	// Description
	// 
	//
	// ----------------------------------------------------
End if 

var $windowRef_l : Integer
var $instanceName_t; $processName_t : Text

$instanceName_t:=This.bar.pictureFormObjName

If (Count parameters=1)
	This.msc.windowRef:=$param1
Else 
	This.msc.windowRef:=Current form window
End if 


If (This.bar.isBarbershop)
	This.bar.isBarbershop:=False
End if 

AJUI_StorageHandler($instanceName_t;False)
AJUI_PBProcessHandler(This)
This.percent.value.previous:=This.percent.value.current