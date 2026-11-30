//%attributes = {"invisible":true,"preemptive":"capable"}
// AJUI_AnimationProcessName ( $kind_t ; $instanceName_t ) -> $processName_t
//
// $kind_t : (text) "PB" or "CPB"
// $instanceName_t : (text) name of the form picture object of the instance
// $processName_t : (text) (return) name of the animation / barbershop process
//
// Single source of truth for the name of the animation process: used by
// AJUI_PBProcessHandler / AJUI_CPBProcessHandler to create it and by
// AJUI_PBStopProcess / AJUI_CPBStopProcess to find it.

#DECLARE($kind_t : Text; $instanceName_t : Text) -> $processName_t : Text

$processName_t:="$AJUI_"+$kind_t+"animate"+$instanceName_t
