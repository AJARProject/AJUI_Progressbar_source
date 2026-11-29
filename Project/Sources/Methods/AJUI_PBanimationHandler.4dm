//%attributes = {"invisible":true,"preemptive":"capable"}
// AJUI_PBanimationHandler ( $instance_obj ) 
//
// $instance_obj : (object) instance of a PB
//
// This method will handle the transition between old and current percent value

#DECLARE($param1 : Object)

If (False)
	// ----------------------------------------------------
	// User name (OS): Maurice Inzirillo
	// Date and time: 23.05.19, 09:20:04
	// ----------------------------------------------------
	// Method: AJUI_PBanimationHandler
	// Description
	// 
	//
	// ----------------------------------------------------
End if 


var $instance_obj : Object
var $speed_r; $delay_r; $percent_r; $previousPercent_r : Real
var $workerName_t : Text
var $i : Integer

$instance_obj:=$param1

$percent_r:=$instance_obj.percent.value.current
$speed_r:=$instance_obj.bar.speed
$delay_r:=$speed_r*1

If ($instance_obj.percent.value.previous=Null)
	$previousPercent_r:=0
Else 
	$previousPercent_r:=$instance_obj.percent.value.previous
End if 

If ($previousPercent_r>$percent_r)
	For ($i;$previousPercent_r;$percent_r;-1)
		$instance_obj.percent.value.current:=$i
		AJUI_PBdraw($instance_obj)
		DELAY PROCESS(Current process;$delay_r)
	End for 
Else 
	For ($i;$previousPercent_r;$percent_r;1)
		$instance_obj.percent.value.current:=$i
		AJUI_PBdraw($instance_obj)
		DELAY PROCESS(Current process;$delay_r)
	End for 
End if 

// to make sure that the bar is completely drawn
$instance_obj.percent.value.current:=$percent_r
AJUI_PBdraw($instance_obj)
