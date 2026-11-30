//%attributes = {"invisible":true,"preemptive":"capable"}
// AJUI_AnimationToken ( $processName_t { ; $next_b } ) -> $token_l
//
// $processName_t : (text) name of the animation process (AJUI_AnimationProcessName)
// $next_b : (boolean) (optional) True = start a new generation
// $token_l : (longint) (return) current generation for this process name
//
// The percent animation runs in a process created by New process, not in a
// worker: KILL WORKER cannot stop it. Each new draw and each Stop starts a new
// generation; the animation loop stops as soon as its generation is no longer
// the current one (see AJUI_AnimationStep).

#DECLARE($processName_t : Text; $next_b : Boolean) -> $token_l : Integer

var $state_obj : Object

$state_obj:=AJUI_AnimationState($processName_t)

If ($next_b)
	Use ($state_obj)
		$state_obj.token:=$state_obj.token+1
		$token_l:=$state_obj.token
	End use 
Else 
	$token_l:=$state_obj.token
End if 
