//%attributes = {"invisible":true}
  // AJUI_LaunchCPBBarberShopProcess ( {  $windowRef_l } ) 
  //
  // $windowRef_l : (text) (optional) description
  //
  // Launcher method to draw the circular Barbershop

#DECLARE($param1 : Integer)

If (False)
	  // ----------------------------------------------------
	  // User name (OS): Gary Criblez
	  // Date and time: 29.05.19, 09:34:18
	  // ----------------------------------------------------
	  // Method: AJUI_LaunchCPBBarberShopProcess
	  // Description
	  // 
	  //
	  // ----------------------------------------------------
End if 

var $windowRef_l; $newprocess : Integer
var $instanceName_t; $processName_t : Text

$instanceName_t:=This.cpb.bar.pictureFormObjName

If (Count parameters=1)
	This.cpb.msc.windowRef:=$param1
Else 
	This.cpb.msc.windowRef:=Current form window
End if 

If (Not(This.cpb.bar.isBarbershop))
	This.cpb.bar.isBarbershop:=True
End if 

AJUI_StorageHandler ($instanceName_t;True)

$processName_t:="AJUI_CProgressBarProcess"+$instanceName_t
$newprocess:=New process("AJUI_CPBProcessHandler";0;$processName_t;This;*)