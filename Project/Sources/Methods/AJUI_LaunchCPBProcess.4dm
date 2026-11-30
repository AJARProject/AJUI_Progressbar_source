//%attributes = {"invisible":true}
// AJUI_LaunchCPBProcess ( {  $windowRef_l } ) 
//
// $windowRef_l : (text) (optional) description
//
// Launcher method to draw the circular progressbar

#DECLARE($param1 : Integer)

If (False)
	// ----------------------------------------------------
	// User name (OS): Gary Criblez
	// Date and time: 28.05.19, 15:17:06
	// ----------------------------------------------------
	// Method: AJUI_LaunchCPBProcess
	// Description
	// 
	//
	// ----------------------------------------------------
End if 

var $windowRef_l : Integer
var $instanceName_t; $processName_t : Text

$instanceName_t:=This.cpb.bar.pictureFormObjName

If (Count parameters=1)
	This.cpb.msc.windowRef:=$param1
Else 
	This.cpb.msc.windowRef:=Current form window
End if 


If (This.cpb.bar.isBarbershop)
	This.cpb.bar.isBarbershop:=False
End if 

AJUI_StorageHandler($instanceName_t;False)
AJUI_CPBProcessHandler(This)
This.cpb.percent.value.previous:=This.cpb.percent.value.current