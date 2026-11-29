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

var $arc; $o : Object
var $ref_t; $svgRef_t; $vtMyText; $arcFGBarColor_t; $arcBGBarColor_t; $circBarlinecap; $arc_pathDef_t; $largeArcFlag : Text
var $cx_r; $cy_r; $cx2_r; $cy2_r; $arcRadius_r; $linetoy_r; $linetox_r; $arcStart_r; $arcEnd_r : Real
var $arcBGBarBorderSize_r : Integer

$arc:=$param1

$svgRef_t:=$arc.parentSVGObject
$cx_r:=$arc.x
$cy_r:=$arc.y
$arcRadius_r:=$arc.radius
$arcStart_r:=$arc.start*Degree
$arcEnd_r:=$arc.end*Degree
$arcFGBarColor_t:=$arc.foregroundColor
$arcBGBarColor_t:=$arc.backgroundColor
$arcBGBarBorderSize_r:=$arc.strokeWidth
$circBarlinecap:=$arc.strokeLinecap


  // arc definition
$linetox_r:=(Sin($arcStart_r)*$arcRadius_r)+$cx_r
$linetoy_r:=-(Cos($arcStart_r)*$arcRadius_r)+$cy_r
$cx2_r:=Round((Sin($arcEnd_r)*$arcRadius_r)+$cx_r;2)
$cy2_r:=Round(-(Cos($arcEnd_r)*$arcRadius_r)+$cy_r;2)
  //Position
$arc_pathDef_t:="M "+String($linetox_r;"&xml")+" "+String($linetoy_r;"&xml")
  //lineto
$arc_pathDef_t:=$arc_pathDef_t+" L"+String($linetox_r;"&xml")+" "+String($linetoy_r;"&xml")
  //arc
$arc_pathDef_t:=$arc_pathDef_t+" A "+String($arcRadius_r;"&xml")+" "+String($arcRadius_r;"&xml")+","
$arc_pathDef_t:=$arc_pathDef_t+" 0 "

If (Abs($arcEnd_r-$arcStart_r)>(180*Degree))
	$largeArcFlag:="1"
Else 
	$largeArcFlag:="0"
End if 
$arc_pathDef_t:=$arc_pathDef_t+$largeArcFlag+",1 "
$arc_pathDef_t:=$arc_pathDef_t+String($cx2_r;"&xml")+","+String($cy2_r;"&xml")

$ref_t:=DOM Create XML element($svgRef_t;"path")

DOM SET XML ATTRIBUTE($ref_t;"d";$arc_pathDef_t)

  //DOM SET XML ATTRIBUTE($ref_t;"cx";$cx_r;"cy";$cy_r;"r";$arcRadius_r;"start";$arcStart_r;"end";$arcEnd_r)
  //Border or Stroke
If ($arcFGBarColor_t#Null)
	If ($arcFGBarColor_t#"")
		$o:=AJUI_ExtractColor ($arcFGBarColor_t)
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
If ($arcBGBarColor_t#Null)
	If ($arcBGBarColor_t#"")
		$o:=AJUI_ExtractColor ($arcBGBarColor_t)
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
If ($arcBGBarBorderSize_r>0)
	DOM SET XML ATTRIBUTE($ref_t;"stroke-width";$arcBGBarBorderSize_r)
Else 
	DOM SET XML ATTRIBUTE($ref_t;"stroke";"none")
End if 

  // stroke line-cap
If ($circBarlinecap#Null)
	If ($circBarlinecap#"")
		$o:=AJUI_ExtractColor ($circBarlinecap)
		DOM SET XML ATTRIBUTE($ref_t;"stroke-linecap";$circBarlinecap)
	End if 
Else 
	DOM SET XML ATTRIBUTE($ref_t;"stroke-linecap";"butt")  // default
End if 

DOM EXPORT TO VAR($ref_t;$vtMyText)

$result:=$ref_t


  //<circle cx="40"cy="40"r="24" style="stroke:#006600;stroke-width: 3;fill:#00cc00"/>

