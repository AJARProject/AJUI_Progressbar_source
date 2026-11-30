//%attributes = {"invisible":true}

  // New SVG Circle ( object ) -> SVG result ref
  //


#DECLARE($param1 : Object) -> $result : Text

If (False)
	  // ----------------------------------------------------
	  // User name (OS): Maurice Inzirillo
	  // Date and time: 09.05.19, 08:32:37
	  // ----------------------------------------------------
	  // Method: SVG_New_circle
	  // Description
	  // 
	  //
	  // Parameters
	  // ----------------------------------------------------
End if 



var $circle; $o : Object
var $ref_t; $svgRef_t; $circBgBarBorderColor_t; $circBgBarColor_t : Text
var $x_l; $y_l; $circBgBarRadius_l; $circBgBarBorderSize_l : Integer

  //$o:=AJUI_ExtractColor ("red:80")

$circle:=$param1

$svgRef_t:=$circle.parentSVGObject
$x_l:=$circle.x
$y_l:=$circle.y
$circBgBarRadius_l:=$circle.radius
$circBgBarBorderColor_t:=$circle.foregroundColor
$circBgBarColor_t:=$circle.backgroundColor
$circBgBarBorderSize_l:=$circle.strokeWidth


$ref_t:=DOM Create XML element($svgRef_t;"circle")

DOM SET XML ATTRIBUTE($ref_t;"cx";$x_l;"cy";$y_l;"r";$circBgBarRadius_l)
  //Border or Stroke
If ($circBgBarBorderColor_t#Null)
	If ($circBgBarBorderColor_t#"")
		$o:=AJUI_ExtractColor ($circBgBarBorderColor_t)
		DOM SET XML ATTRIBUTE($ref_t;"stroke";$o.color)
		If ($o.opacity#Null)
			DOM SET XML ATTRIBUTE($ref_t;"stroke-opacity";$o.opacity)
		End if 
	Else 
		DOM SET XML ATTRIBUTE($ref_t;"stroke";"none")
	End if 
Else 
	DOM SET XML ATTRIBUTE($ref_t;"stroke";"none")
End if 
  //Fill
If ($circBgBarColor_t#Null)
	If ($circBgBarColor_t#"")
		$o:=AJUI_ExtractColor ($circBgBarColor_t)
		DOM SET XML ATTRIBUTE($ref_t;"fill";$o.color)
		If ($o.opacity#Null)
			DOM SET XML ATTRIBUTE($ref_t;"fill-opacity";$o.opacity)
		End if 
	Else 
		DOM SET XML ATTRIBUTE($ref_t;"fill";"none")
	End if 
Else 
	DOM SET XML ATTRIBUTE($ref_t;"fill";"none")
End if 

  // stroke size
If ($circBgBarBorderSize_l>0)
	DOM SET XML ATTRIBUTE($ref_t;"stroke-width";$circBgBarBorderSize_l)
Else 
	DOM SET XML ATTRIBUTE($ref_t;"stroke";"none")
End if 

$result:=$ref_t


  //<circle cx="40"cy="40"r="24" style="stroke:#006600;stroke-width: 3;fill:#00cc00"/>

