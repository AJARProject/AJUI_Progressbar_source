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
// the current one.

#DECLARE($processName_t : Text; $next_b : Boolean) -> $token_l : Integer

If (Storage.barbershop.animation=Null)
	Use (Storage.barbershop)
		If (Storage.barbershop.animation=Null)
			Storage.barbershop.animation:=New shared object
		End if 
	End use 
End if 

If ($next_b)
	Use (Storage.barbershop.animation)
		Storage.barbershop.animation[$processName_t]:=Num(Storage.barbershop.animation[$processName_t])+1
		$token_l:=Storage.barbershop.animation[$processName_t]
	End use 
Else 
	$token_l:=Num(Storage.barbershop.animation[$processName_t])
End if 
