//%attributes = {"invisible":true}
// AJUI_CPBProcessHandler ( $instance_obj ) 
//
// $instance_obj : (object) instance of a CPB
//
// This method execute the specific worker for an instance of CPB

#DECLARE($param1 : Object)

If (False)
	// ----------------------------------------------------
	// User name (OS): Gary Criblez
	// Date and time: 28.05.19, 15:00:18
	// ----------------------------------------------------
	// Method: AJUI_CPBProcessHandler
	// Description
	// 
	//
	// ----------------------------------------------------
End if 

var $instance_obj : Object
var $barbershop_b : Boolean
var $animationProcessName_t : Text
var $ref : Integer
var $drawn_r : Variant

$instance_obj:=$param1
$barbershop_b:=$instance_obj.cpb.bar.isBarbershop
$animationProcessName_t:=AJUI_AnimationProcessName("CPB"; $instance_obj.cpb.bar.pictureFormObjName)

If ($barbershop_b)
	$ref:=New process("AJUI_CPBdraw";0;$animationProcessName_t;$instance_obj)
Else 
	// a new draw replaces any animation still running for this instance
	$instance_obj.cpb.msc.animationProcessName:=$animationProcessName_t
	$instance_obj.cpb.msc.animationToken:=AJUI_AnimationToken($animationProcessName_t; True)
	// start from the value actually drawn (an interrupted animation stopped
	// somewhere between previous and current), not from the last target
	$drawn_r:=AJUI_AnimationState($animationProcessName_t).drawn
	If ($drawn_r#Null)
		$instance_obj.cpb.percent.value.previous:=$drawn_r
	End if 
	If ($instance_obj.cpb.percent.animated)
		$ref:=New process("AJUI_CPBanimationHandler";0;$animationProcessName_t;$instance_obj)
	Else 
		If (AJUI_AnimationStep($animationProcessName_t; $instance_obj.cpb.msc.animationToken; $instance_obj.cpb.percent.value.current))
			AJUI_CPBdraw($instance_obj)
		End if 
	End if 
End if 