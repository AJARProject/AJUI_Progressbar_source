//%attributes = {"invisible":true}
  // AJUI_LaunchBarberShopProcess ( {  $windowRef_l } ) 
  //
  // $windowRef_l : (longint) (optional) description
  //
  // Launcher method to draw the Barbershop

#DECLARE($param1 : Integer)

If (False)
	  // ----------------------------------------------------
	  // User name (OS): Gary Criblez
	  // Date and time: 27.05.19, 09:10:52
	  // ----------------------------------------------------
	  // Method: AJUI_LaunchBarberShopProcess
	  // Description
	  // 
	  //
	  // ----------------------------------------------------
End if 

var $windowRef_l; $newprocess : Integer
var $instanceName_t; $processName_t : Text

$instanceName_t:=This.bar.pictureFormObjName

If (Count parameters=1)
	This.msc.windowRef:=$param1
Else 
	This.msc.windowRef:=Current form window
End if 

If (Not(This.bar.isBarbershop))
	This.bar.isBarbershop:=True
End if 

AJUI_StorageHandler ($instanceName_t;True)

$processName_t:="AJUI_ProgressBarProcess"+$instanceName_t
$newprocess:=New process("AJUI_PBProcessHandler";0;$processName_t;This;*)
