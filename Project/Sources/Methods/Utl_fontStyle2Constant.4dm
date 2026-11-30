//%attributes = {"invisible":true}
  // Utl_fontStyle2Constant ( param1 { ; param2 } ) -> return
  //
  // param1 : (text) description
  // param2 : (text) (optional) description
  // return : (text) (return) return value
  //
  // short_description

#DECLARE($param1 : Text) -> $result : Integer

If (False)
	  // ----------------------------------------------------
	  // User name (OS): Maurice Inzirillo
	  // Date and time: 23.05.19, 09:24:05
	  // ----------------------------------------------------
	  // Method: Utl_fontStyle2Constant
	  // Description
	  // 
	  //
	  // ----------------------------------------------------
End if 


var $fontStyle : Text
$fontStyle:=$param1

Case of 
	: ($fontStyle="")
		$result:=0
	: ($fontStyle="Bold")
		$result:=1
	: ($fontStyle="Italic")
		$result:=2
	: ($fontStyle="Underline")
		$result:=4
	: ($fontStyle="Strikethrough")
		$result:=8
	Else 
		$result:=0
End case 
