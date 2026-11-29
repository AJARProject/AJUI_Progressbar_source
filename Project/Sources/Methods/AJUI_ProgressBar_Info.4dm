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

$version_t:="2.1.1-Build32"  // Tue, 01 Sep 2020 09:13:40 GMT

$result:="AJUI ProgressBar : "+$version_t