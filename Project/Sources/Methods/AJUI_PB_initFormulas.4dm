//%attributes = {"invisible":true}
  // AJUI_PB_initFormulas ( $instance_obj ) 
  //
  // $instance_obj : (object) instance of a PB
  //
  // This method will init the formula linked to a progressbar properties

#DECLARE($param1 : Object)

If (False)
	  // ----------------------------------------------------
	  // User name (OS): Gary Criblez
	  // Date and time: 16.05.19, 14:42:40
	  // ----------------------------------------------------
	  // Method: AJUI_PB_initFormulas
	  // Description
	  // 
	  //
	  // ----------------------------------------------------
End if 

var $instance_obj : Object

$instance_obj:=$param1

  // container definition
$instance_obj.PBAreaHeight:=Formula(AJUI_GetSet_PBAreaHeight )
$instance_obj.PBAreaWidth:=Formula(AJUI_GetSet_PBAreaWidth )
$instance_obj.PBBGColor:=Formula(AJUI_GetSet_PBBGColor )
$instance_obj.PBBorderColor:=Formula(AJUI_GetSet_PBBorderColor )
$instance_obj.PBBorderSize:=Formula(AJUI_GetSet_PBBorderSize )
$instance_obj.PBCornerRadius:=Formula(AJUI_GetSet_PBCornerRadius )

  // SVG Area definition
$instance_obj.PBWindowColor:=Formula(AJUI_GetSet_PBWindowColor )

  //text definition
$instance_obj.PBTitle:=Formula(AJUI_GetSet_PBTitle )
$instance_obj.PBTextPosition:=Formula(AJUI_GetSet_PBTextPosition )

  // bar definition
$instance_obj.PBBarColor:=Formula(AJUI_GetSet_PBBarColor )
$instance_obj.PBBarOffset:=Formula(AJUI_GetSet_PBBarOffset )
$instance_obj.PBPictFormObjName:=Formula(AJUI_GetSet_PBPictFormObjName )
$instance_obj.PBBarSpeed:=Formula(AJUI_GetSet_PBBarSpeed )

  // percent definition
$instance_obj.PBActivateAnimation:=Formula(AJUI_GetSet_PBAnimation )
$instance_obj.PBDisplayText:=Formula(AJUI_GetSet_PBPercentDisplay )
$instance_obj.PBFontColor:=Formula(AJUI_GetSet_PBTextFontColor )
$instance_obj.PBFontName:=Formula(AJUI_GetSet_PBTextFontName )
$instance_obj.PBFontSize:=Formula(AJUI_GetSet_PBTextFontSize )
$instance_obj.PBFontStyle:=Formula(AJUI_GetSet_PBTextFontStyle )
$instance_obj.PBPercentValue:=Formula(AJUI_GetSet_PBPercentValue )

  // manage process
$instance_obj.LaunchProgressBar:=Formula(AJUI_LaunchPBProcess )
$instance_obj.LaunchBarberShop:=Formula(AJUI_LaunchBarberShopProcess )
$instance_obj.StopPBProcess:=Formula(AJUI_PBStopProcess )

$instance_obj:=$param1