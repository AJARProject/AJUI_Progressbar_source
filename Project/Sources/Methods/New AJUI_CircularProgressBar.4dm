//%attributes = {"invisible":true,"shared":true}
  // New AJUI_CircularProgressBar ( ) -> return
  //
  // return : (text) (return) return CPB instance
  //
  // This method return an instance of a circular progressbar with the default values

#DECLARE() -> $result : Object

If (False)
	  // ----------------------------------------------------
	  // User name (OS): Gary Criblez
	  // Date and time: 16.05.19, 14:34:21
	  // ----------------------------------------------------
	  // Method: New AJUI_CircularProgressBar
	  // Description
	  // 
	  //
	  // ----------------------------------------------------
End if 

var $instance_obj : Object

$instance_obj:=New object

AJUI_CPB_Init ($instance_obj)
AJUI_CPB_InitFormulas ($instance_obj)

$result:=$instance_obj
