//%attributes = {"invisible":true}
  // AJUI_StorageHandler ( $instanceName_t { ; $newValue_b } ) -> return
  //
  // $instanceName_t : (text) description
  // $newValue_b : (boolean) (optional) description
  // return : (boolean) (return) return value
  //
  // short_description

#DECLARE($param1 : Text; $param2 : Boolean) -> $result : Boolean

If (False)
	  // ----------------------------------------------------
	  // User name (OS): Gary Criblez
	  // Date and time: 03.06.19, 09:41:48
	  // ----------------------------------------------------
	  // Method: AJUI_StorageHandler
	  // Description
	  // 
	  //
	  // ----------------------------------------------------
End if 

var $instanceName_t : Text
var $newValue_b; $currentValue_b : Boolean
var $instanceStorage_obj : Object

$instanceName_t:=$param1

  //create a new property in the storage if it's a new instance
If (Storage.barbershop.run[$instanceName_t]=Null)
	Use (Storage.barbershop)
		Storage.barbershop.run[$instanceName_t]:=False
	End use 
End if 


If (Count parameters=2)
	$newValue_b:=$param2
	Use (Storage.barbershop)
		Storage.barbershop.run[$instanceName_t]:=$newValue_b
	End use 
Else 
	$result:=Storage.barbershop.run[$instanceName_t]
End if 
