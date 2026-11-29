//%attributes = {"invisible":true,"shared":true,"lang":"en"}
// AJUI_ProgressBar_Info ( ) -> return
//
// return : (text) (return) version
//
// Show the version info of the component

#DECLARE() -> $result : Text

If (False)
	// ----------------------------------------------------
	// User name (OS): Gary Criblez
	// Date and time: 17.06.19, 15:48:43
	// ----------------------------------------------------
	// Method: AJUI_ProgressBar_Info
	// Description
	// 
	//
	// ----------------------------------------------------
End if 

var $version_t : Text

// Format kept for AJUI_BuildComponent: "x.y.z+BuildN"  // <RFC 1123 date> GMT
// (each build increments N and rewrites the date).
$version_t:="2.2.0+Build32"  // Sun, 29 Nov 2026 19:00:00 GMT

$result:="AJUI ProgressBar (v21 R4) : "+$version_t