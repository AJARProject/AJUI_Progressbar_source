//%attributes = {"invisible":true}
// AJUI_CircularPB_InitFormulas ( $instance_obj ) 
//
// $instance_obj : (object) instance of a CPB
//
// This method will init the formula linked to a CPB properties

#DECLARE($param1 : Object)

If (False)
	// ----------------------------------------------------
	// User name (OS): Gary Criblez
	// Date and time: 16.05.19, 14:43:25
	// ----------------------------------------------------
	// Method: AJUI_CircularPB_InitFormulas
	// Description
	// 
	//
	// ----------------------------------------------------
End if 

var $instance_obj : Object

$instance_obj:=$param1

//circular progessbar
$instance_obj.CPBExternalRadius:=Formula(AJUI_GetSet_CPBRadius)

$instance_obj.CPBRadiusAutoSize:=Formula(AJUI_GetSet_CPBRadiusAutoSize)

// Background Bar definition
$instance_obj.CPBBackgroundWidth:=Formula(AJUI_GetSet_CPBBackgroundWidth)
$instance_obj.CPBBackgroundColor:=Formula(AJUI_GetSet_CPBBackgroundColor)
$instance_obj.CPBBackgroundFillColor:=Formula(AJUI_GetSet_CPBBackgroundFillCo)

//progressBar definition
$instance_obj.CPBPictFormObjName:=Formula(AJUI_GetSet_CPBPictFormObjName)
$instance_obj.CPBBarWidth:=Formula(AJUI_GetSet_CPBBarWidth)
$instance_obj.CPBBarColor:=Formula(AJUI_GetSet_CPBBarColor)
$instance_obj.CPBBarSpeed:=Formula(AJUI_GetSet_CPBBarSpeed)
$instance_obj.CPBBarLinecap:=Formula(AJUI_GetSet_CPBBarLinecap)

//text definition
$instance_obj.CPBTitle:=Formula(AJUI_GetSet_CPBTitle)
$instance_obj.CPBSubtitle:=Formula(AJUI_GetSet_CPBSubtitle)

//percent definition
$instance_obj.CPBActivateAnimation:=Formula(AJUI_GetSet_CPBAnimation)
$instance_obj.CPBDisplayText:=Formula(AJUI_GetSet_CPBPercentDisplay)
$instance_obj.CPBPercentValue:=Formula(AJUI_GetSet_CPBPercentValue)
$instance_obj.CPBFontName:=Formula(AJUI_GetSet_CPBTextFontName)
$instance_obj.CPBFontSize:=Formula(AJUI_GetSet_CPBTextFontSize)
$instance_obj.CPBFontColor:=Formula(AJUI_GetSet_CPBTextFontColor)
$instance_obj.CPBFontStyle:=Formula(AJUI_GetSet_CPBTextFontStyle)

// manage process
$instance_obj.LaunchCircularProgressBar:=Formula(AJUI_LaunchCPBProcess)
$instance_obj.LaunchCircularBarberShop:=Formula(AJUI_LaunchCPBBarberShopProcess)
$instance_obj.StopCPBProcess:=Formula(AJUI_CPBStopProcess)

