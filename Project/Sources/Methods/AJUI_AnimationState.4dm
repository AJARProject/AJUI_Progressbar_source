//%attributes = {"invisible":true,"preemptive":"capable"}
// AJUI_AnimationState ( $processName_t ) -> $state_obj
//
// $processName_t : (text) name of the animation process (AJUI_AnimationProcessName)
// $state_obj : (object) (return) shared object Storage.barbershop.animation[$processName_t]
//   .token : (longint) current generation (see AJUI_AnimationToken)
//   .drawn : (real) percent value actually drawn last (Null before the first draw)
//
// Shared state of the animation of one instance, readable from every process.

#DECLARE($processName_t : Text) -> $state_obj : Object

If (Storage.barbershop.animation=Null)
	Use (Storage.barbershop)
		If (Storage.barbershop.animation=Null)
			Storage.barbershop.animation:=New shared object
		End if 
	End use 
End if 

If (Storage.barbershop.animation[$processName_t]=Null)
	Use (Storage.barbershop.animation)
		If (Storage.barbershop.animation[$processName_t]=Null)
			Storage.barbershop.animation[$processName_t]:=New shared object("token"; 0)
		End if 
	End use 
End if 

$state_obj:=Storage.barbershop.animation[$processName_t]
