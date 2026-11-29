//%attributes = {"invisible":true}
  // AJUI_CPBStopProcess (  ) 
  //
  //
  // This method will stop the CPB process and kill related workers

If (False)
	  // ----------------------------------------------------
	  // User name (OS): Gary Criblez
	  // Date and time: 27.05.19, 09:14:58
	  // ----------------------------------------------------
	  // Method: AJUI_CPBStopProcess
	  // Description
	  // 
	  //
	  // ----------------------------------------------------
End if 

var $animationWorkerName_t; $instanceName_T : Text
var $process_l : Integer

$instanceName_T:=This.cpb.bar.pictureFormObjName

$animationWorkerName_t:="AJUI_CPBanimate"+$instanceName_T


AJUI_StorageHandler ($instanceName_T;False)

$process_l:=Process number($animationWorkerName_t)
RESUME PROCESS($process_l)
KILL WORKER($animationWorkerName_t)


