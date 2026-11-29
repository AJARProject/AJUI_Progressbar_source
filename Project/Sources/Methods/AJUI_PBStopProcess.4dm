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

var $animationWorkerName_t; $instanceName_t : Text
var $process_l : Integer

$instanceName_t:=This.bar.pictureFormObjName

$animationWorkerName_t:="AJUI_PBanimate"+$instanceName_t

AJUI_StorageHandler($instanceName_t;False)

$process_l:=Process number($animationWorkerName_t)
RESUME PROCESS($process_l)
KILL WORKER($animationWorkerName_t)


