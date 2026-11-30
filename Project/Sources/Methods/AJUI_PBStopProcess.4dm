//%attributes = {"invisible":true}
// AJUI_PBStopProcess (  ) 
//
//
// This method will stop the PB process and kill related workers

If (False)
	// ----------------------------------------------------
	// User name (OS): Gary Criblez
	// Date and time: 27.05.19, 09:14:58
	// ----------------------------------------------------
	// Method: AJUI_PBStopProcess
	// Description
	// 
	//
	// ----------------------------------------------------
End if 

var $animationProcessName_t; $instanceName_t : Text
var $process_l : Integer

$instanceName_t:=This.bar.pictureFormObjName

$animationProcessName_t:=AJUI_AnimationProcessName("PB"; $instanceName_t)

AJUI_StorageHandler($instanceName_t; False)  // stops the barbershop loop
AJUI_AnimationToken($animationProcessName_t; True)  // stops the percent animation

// wake the process up if it is in DELAY PROCESS, so it stops right away
// (it was created by New process: KILL WORKER does not apply to it)
$process_l:=Process number($animationProcessName_t)
If ($process_l>0)
	RESUME PROCESS($process_l)
End if 
