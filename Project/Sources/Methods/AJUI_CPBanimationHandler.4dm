//%attributes = {"invisible":true,"preemptive":"capable"}
// AJUI_CPBanimationHandler ( $instance_obj ) 
//
// $instance_obj : (object) instance of a CPB
//
// This method will handle the transition between old and current percent value

#DECLARE($param1 : Object)

If (False)
	// ----------------------------------------------------
	// User name (OS): Gary Criblez
	// Date and time: 29.05.19, 08:58:53
	// ----------------------------------------------------
	// Method: AJUI_CPBanimationHandler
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
$speed_r:=$instance_obj.cpb.bar.speed
$delay_r:=$speed_r*1
$percent_r:=$instance_obj.cpb.percent.value.current


If ($instance_obj.cpb.percent.value.previous=Null)
	$previousPercent_r:=0
Else 
	$previousPercent_r:=$instance_obj.cpb.percent.value.previous
End if 


If ($previousPercent_r>$percent_r)
	For ($i;$previousPercent_r;$percent_r;-1)
		$instance_obj.cpb.percent.value.current:=$i
		
		
		AJUI_CPBdraw($instance_obj)
		DELAY PROCESS(Current process;$delay_r)
	End for 
Else 
	For ($i;$previousPercent_r;$percent_r;1)
		$instance_obj.cpb.percent.value.current:=$i
		AJUI_CPBdraw($instance_obj)
		DELAY PROCESS(Current process;$delay_r)
	End for 
End if 

// to make sure that the bar is completely drawn
$instance_obj.cpb.percent.value.current:=$percent_r
AJUI_CPBdraw($instance_obj)
