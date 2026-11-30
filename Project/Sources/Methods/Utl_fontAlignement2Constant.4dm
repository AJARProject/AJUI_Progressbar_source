//%attributes = {"invisible":true}
  // Utl_fontAlignement2Constant ( param1 { ; param2 } ) -> return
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
	  // Date and time: 23.05.19, 09:23:53
	  // ----------------------------------------------------
	  // Method: Utl_fontAlignement2Constant
	  // Description
	  // 
	  //
	  // ----------------------------------------------------
End if 


var $fontAlignement : Text
$fontAlignement:=$param1

Case of 
	: ($fontAlignement="Align left")
		$result:=2
	: ($fontAlignement="Center")
		$result:=3
	: ($fontAlignement="Align right")
		$result:=4
	: ($fontAlignement="Justify")
		$result:=5
	Else 
		$result:=2
End case 