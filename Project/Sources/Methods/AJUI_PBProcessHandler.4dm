//%attributes = {"invisible":true}
// AJUI_PBProcessHandler ( $instance_obj ) 
//
// $instance_obj : (object) instance of a PB
//
// This method execute the specific worker for an instance of PB

#DECLARE($param1 : Object)

If (False)
	// ----------------------------------------------------
	// User name (OS): Gary Criblez
	// Date and time: 27.05.19, 09:43:10
	// ----------------------------------------------------
	// Method: AJUI_PBProcessHandler
	// Description
	// 
	//
	// ----------------------------------------------------
End if 



var $instance_obj : Object
var $barbershop_b : Boolean
var $animationProcessName_t : Text
var $ref : Integer

$instance_obj:=$param1
$barbershop_b:=$instance_obj.bar.isBarbershop
$animationProcessName_t:="$AJUI_PBanimate"+$instance_obj.bar.pictureFormObjName

If ($barbershop_b)
	$ref:=New process("AJUI_PBdraw";0;$animationProcessName_t;$instance_obj)
Else 
	
	If ($instance_obj.percent.animated)
		$ref:=New process("AJUI_PBanimationHandler";0;$animationProcessName_t;$instance_obj)
	Else 
		AJUI_PBdraw($instance_obj)
	End if 
End if 