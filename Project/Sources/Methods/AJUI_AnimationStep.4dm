//%attributes = {"invisible":true,"preemptive":"capable"}
// AJUI_AnimationStep ( $processName_t ; $token_l ; $percent_r ) -> $draw_b
//
// $processName_t : (text) name of the animation process (AJUI_AnimationProcessName)
// $token_l : (longint) generation of the caller (AJUI_AnimationToken)
// $percent_r : (real) percent value the caller is about to draw
// $draw_b : (boolean) (return) True = the generation is still current, draw it
//
// Records the drawn value only while the generation is current, in the same
// Use block as the test: once Stop or a newer draw has started a new
// generation, an old animation can neither draw nor overwrite .drawn.

#DECLARE($processName_t : Text; $token_l : Integer; $percent_r : Real) -> $draw_b : Boolean

var $state_obj : Object

$state_obj:=AJUI_AnimationState($processName_t)

Use ($state_obj)
	If ($state_obj.token=$token_l)
		$state_obj.drawn:=$percent_r
		$draw_b:=True
	End if 
End use 
