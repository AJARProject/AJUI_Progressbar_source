//%attributes = {"invisible":true}
  // AJUI_ResizePictObjAfterDraw ( $pictObjectName_t; $pict) -> return
  //
  // $pictObjectName_t : (text) name of the picture form object
  // $pict : (picture)  svg result
  //
  // This method resize the picture form object

#DECLARE($param1 : Text; $param2 : Picture)

If (False)
	  // ----------------------------------------------------
	  // User name (OS): Gary Criblez
	  // Date and time: 27.05.19, 10:21:24
	  // ----------------------------------------------------
	  // Method: AJUI_ResizePictObjAfterDraw
	  // Description
	  // 
	  //
	  // ----------------------------------------------------
End if 

var $pictObjectName_t : Text
var $pict : Picture
var $pictHeight_l; $pictWidth_l; $top_l; $left_l; $right_l; $bottom_l : Integer


$pictObjectName_t:=$param1
$pict:=$param2

PICTURE PROPERTIES($pict;$pictWidth_l;$pictHeight_l)

OBJECT GET COORDINATES(*;$pictObjectName_t;$left_l;$top_l;$right_l;$bottom_l)

  //resizing
$right_l:=$left_l+$pictWidth_l
$bottom_l:=$top_l+$pictHeight_l

OBJECT SET COORDINATES(*;$pictObjectName_t;$left_l;$top_l;$right_l;$bottom_l)

