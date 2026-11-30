//%attributes = {"invisible":true}
  // AJUI_ExtractColor ( color ) -> result
  //
  // color : (text) E.g. "red:80""
  // result : (object) return : color (test), opacity (longint)

#DECLARE($param1 : Text) -> $return : Object

If (False)
	  // ----------------------------------------------------
	  // User name (OS): Maurice Inzirillo
	  // Date and time: 09.05.19, 08:53:15
	  // ----------------------------------------------------
	  // Method: AJUI_ExtractColor
	  // Description
	  // Split the color string to extract the opacity if any
	  //
	  // 
	  // ----------------------------------------------------
End if 

var $color_t : Text
var $result : Object
var $col : Collection
$color_t:=$param1
$result:=New object

$col:=Split string($color_t;":")

If ($col.count()=2)
	$result.color:=$col[0]
	$result.opacity:=$col[1]+"%"
Else 
	$result.color:=$col[0]
End if 

$return:=$result