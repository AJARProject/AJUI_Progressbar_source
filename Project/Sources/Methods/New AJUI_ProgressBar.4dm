//%attributes = {"invisible":true,"shared":true}
  // New AJUI_ProgressBar ( ) -> return
  //
  // return : (text) (return) return PB instance
  //
  // This method return an instance of a progressbar with the default values


#DECLARE() -> $result : Object

If (False)
	  // ----------------------------------------------------
	  // User name (OS): Gary Criblez
	  // Date and time: 16.05.19, 14:33:24
	  // ----------------------------------------------------
	  // Method: New AJUI_ProgressBar
	  // Description
	  // 
	  //
	  // ----------------------------------------------------
End if 

var $instance_obj : Object

$instance_obj:=New object

AJUI_PB_Init ($instance_obj)
AJUI_PB_initFormulas ($instance_obj)

$result:=$instance_obj

