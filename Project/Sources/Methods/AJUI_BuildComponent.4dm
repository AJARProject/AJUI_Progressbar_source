//%attributes = {"invisible":true}

// ----------------------------------------------------
// User name (OS): Gary Criblez
// Date and time: 26.06.19, 16:43:41
// ----------------------------------------------------
// Method: AJUI_BuildComponent
// Description
// This method generates a version of the component
// Embedded copy (from AJUI_Version v21R4), private to AJUI_ProgressBar:
// AJUI_BuildComponent("AJUI_ProgressBar_Info") from AJUI_PB_buildComponent.
//
// Parameters
// ----------------------------------------------------
// Copyrights (C) AJAR SA - 2019
// 4D 21 R4: #DECLARE / var (direct typing), +Build increment only when the old
// format is present, no build in 4D Remote mode (BUILD APPLICATION is single-user only).

#DECLARE($method : Text)

var $projectMethodPath_t; $code_t; $originalCode_t; $logPath_t; $previousReleaseNumber_t; $buildRelease_t0; $buildRelease_t; $releaseNumber_t; $path_t : Text
var $positionStart_l; $positionEnd_l; $positionStartNumber_l; $lengthNumber_l; $buildRelease_l : Integer

If (Length($method)=0)
	ALERT("AJUI_BuildComponent needs the name of the info method:\rAJUI_BuildComponent(\"AJUI_ProgressBar_Info\")")
	return 
End if 

$projectMethodPath_t:=METHOD Get path(Path project method; $method; *)
METHOD GET CODE($projectMethodPath_t; $code_t; *)
$originalCode_t:=$code_t  // restored if the build fails

If ((Position("+Build"; $code_t)>0) & (Position("GMT\r"; $code_t)>0))
	$positionStart_l:=Position("$version_t:="; $code_t)
	$positionStart_l:=Position("\""; $code_t; $positionStart_l+1)
	$positionEnd_l:=Position("GMT\r"; $code_t; $positionStart_l+1)-$positionStart_l
	
	$previousReleaseNumber_t:=Substring($code_t; $positionStart_l; $positionEnd_l+3)  // "1.0.0+Build52017"  // 2016-02-01T23:00:00Z
	
	$buildRelease_t0:=Substring($previousReleaseNumber_t; Position("+Build"; $previousReleaseNumber_t))
	$positionStartNumber_l:=Position("d"; $buildRelease_t0)
	$lengthNumber_l:=Position("\""; $buildRelease_t0)-$positionStartNumber_l
	$buildRelease_t:=Substring($buildRelease_t0; $positionStartNumber_l+1; $lengthNumber_l)
	$buildRelease_l:=Num(Replace string($buildRelease_t; "+Build"; ""))+1
	
	$releaseNumber_t:=Substring($previousReleaseNumber_t; 1; Position("+Build"; $previousReleaseNumber_t)-1)  // 1.0.0
	$releaseNumber_t:=$releaseNumber_t+"+Build"+String($buildRelease_l)  // 1.0.0+Build32
	$releaseNumber_t:=$releaseNumber_t+"\""+"// "+String(Current date; Date RFC 1123; Current time)
	
	$code_t:=Replace string($code_t; $previousReleaseNumber_t; $releaseNumber_t)
	
	METHOD SET CODE($projectMethodPath_t; $code_t; *)
End if 

If (Application type=4D Remote mode)
	ALERT("AJUI_BuildComponent: BUILD APPLICATION is not available in remote mode.")
	If ($code_t#$originalCode_t)
		METHOD SET CODE($projectMethodPath_t; $originalCode_t; *)
	End if 
Else 
	$path_t:=Get 4D folder(Database folder; *)+"Settings"+Folder separator+"buildApp.4DSettings"
	$logPath_t:=Get 4D folder(Logs folder; *)+"BuildApp.log.xml"
	OK:=0
	Try
		BUILD APPLICATION($path_t)
	Catch
		OK:=0
	End try 
	If (OK=1)
		ALERT("Build OK")
	Else 
		// the version number is only kept after a successful build
		If ($code_t#$originalCode_t)
			METHOD SET CODE($projectMethodPath_t; $originalCode_t; *)
		End if 
		ALERT("Build failed (OK=0), version unchanged.\rSettings: "+$path_t+"\rLog: "+$logPath_t+"\rErrors: "+JSON Stringify(Last errors))
	End if 
End if 

BEEP
