//%attributes = {"invisible":true}
  // AJUI_CPBdrawSVG ( $instance_obj ) 
  //
  // $instance_obj : (object) instance of an CPB
  //
  // This method will generata the SVG and after that will update the form picture object

#DECLARE($param1 : Object)

If (False)
	  // ----------------------------------------------------
	  // User name (OS): Maurice Inzirillo
	  // Date and time: 23.05.19, 09:22:05
	  // ----------------------------------------------------
	  // Method: AJUI_CPBdrawSVG
	  // Description
	  // 
	  //
	  // ----------------------------------------------------
End if 


var $instance_obj; $circle; $arc : Object
var $circRadius_l; $margin_l; $widthSVG_l; $heightSVG_l; $x_l; $y_l; $circBarWidth_l; $circBgBarRadius_l; $circBgBarIntRadius_l; $circBgBarWidth_l; $textFontSize_l; $textAreaWidth_l; $textAreaHeight_l; $textX_l; $textY_l; $pos; $opacity; $textRadiusInt_l : Integer
var $circBarColor_t; $circBarlinecap_t; $barRef_t; $bgBarRef_t; $textFontColor_t; $circBgBarColor_t; $circBgBarBorderColor_t; $pictObjectName_t; $title_t; $subtitle_t; $textFontstyle_t; $textValue_t; $textFontName_t; $svgRef_t; $textRef_t : Text
var $percentDisplay_b; $autoSize_b : Boolean
var $percent; $startX_r; $startY_r; $left_l; $top_l; $right_l; $bottom_l : Real
var $pict : Picture

$instance_obj:=$param1

$margin_l:=20

$autoSize_b:=$instance_obj.cpb.autoRadiusSize
$pictObjectName_t:=$instance_obj.cpb.bar.pictureFormObjName

If ($autoSize_b)
	
	OBJECT GET COORDINATES(*;$pictObjectName_t;$left_l;$top_l;$right_l;$bottom_l)
	
	$widthSVG_l:=$right_l-$left_l
	$heightSVG_l:=$bottom_l-$top_l
	
	  //we keep the smaller value to draw the rectangle
	If ($heightSVG_l>$widthSVG_l)
		$heightSVG_l:=$widthSVG_l
	Else 
		$widthSVG_l:=$heightSVG_l
	End if 
	
	$circRadius_l:=Round(($widthSVG_l/2)-$margin_l;0)
	
Else 
	$circRadius_l:=$instance_obj.cpb.radius
	
	$widthSVG_l:=($circRadius_l+$margin_l)*2
	$heightSVG_l:=($circRadius_l+$margin_l)*2
	
End if 

$x_l:=$circRadius_l+$margin_l
$y_l:=$x_l

  //background circular progressbar
$circBgBarWidth_l:=$instance_obj.cpb.bgBar.width  // background circular progressbar
$circBgBarRadius_l:=$circRadius_l  // radius circular progressbar
$circBgBarBorderColor_t:=$instance_obj.cpb.bgBar.color  // color background circular progressbar
$circBgBarColor_t:=$instance_obj.cpb.bgBar.fillColor  // fill color background circular progressbar
$circBgBarIntRadius_l:=$circBgBarRadius_l-$circBgBarWidth_l  // radius circular progressbar

  //progressBar
$circBarWidth_l:=$instance_obj.cpb.bar.width
$circBarColor_t:=$instance_obj.cpb.bar.color
$circBarlinecap_t:=$instance_obj.cpb.bar.linecap


  // percent
$percent:=$instance_obj.cpb.percent.value.current
$startX_r:=0
$startY_r:=360/100*$percent
$percentDisplay_b:=$instance_obj.cpb.percent.display

If ($percentDisplay_b)
	  // text
	$textFontColor_t:=$instance_obj.cpb.percent.font.color
	$textFontSize_l:=$instance_obj.cpb.percent.font.size
	$pos:=Position(":";$textFontColor_t)
	If ($pos>0)
		$opacity:=Num(Substring($textFontColor_t;$pos+1))
		$textFontColor_t:=Substring($textFontColor_t;1;$pos-1)
	End if 
	
	$title_t:=$instance_obj.cpb.text.title
	$subtitle_t:=$instance_obj.cpb.text.subtitle
	
	$title_t:=Replace string($title_t;"$value_l";String(Round($percent;0)))
	$subtitle_t:=Replace string($subtitle_t;"$value_l";String(Round($percent;0)))
	
	$title_t:=Replace string($title_t;"$value_r";String($percent;"##0.0"))
	$subtitle_t:=Replace string($subtitle_t;"$value_r";String($percent;"##0.0"))
	
	
	
	
	$textValue_t:="<span style=\"font-size:"+String($textFontSize_l)+"pt;color:"+$textFontColor_t+"\">"+$title_t+"</span><br/>"
	$textValue_t:=$textValue_t+"<span style=\"font-size:"+String($textFontSize_l*0.6;"###0")+"pt;color:"+$textFontColor_t+"\">"+$subtitle_t+"</span>"
	
	
	
	$textAreaWidth_l:=$circBgBarintRadius_l*2
	$textAreaHeight_l:=$circBgBarintRadius_l*2
	$textX_l:=$x_l-($textAreaWidth_l/2)
	$textY_l:=$y_l-($textAreaHeight_l/2)
	$textFontName_t:=$instance_obj.cpb.percent.font.name
	$textFontstyle_t:=$instance_obj.cpb.percent.font.style
	$textRadiusInt_l:=$circBgBarRadius_l
	
End if 

  //draw SVG
$svgRef_t:=SVG_New ($widthSVG_l;$heightSVG_l)

$circle:=New object
  // background circular progressbar
$circle.parentSVGObject:=$svgRef_t
$circle.x:=$x_l
$circle.y:=$y_l
$circle.radius:=$circBgBarRadius_l
$circle.foregroundColor:=$circBgBarBorderColor_t
$circle.backgroundColor:=$circBgBarColor_t  //none
$circle.strokeWidth:=$circBgBarWidth_l
$bgBarRef_t:=AJUI_initSVGCircle ($circle)

  // background circular progressbar
$arc:=New object
$arc.parentSVGObject:=$svgRef_t
$arc.x:=$x_l
$arc.y:=$y_l
$arc.radius:=$circBgBarRadius_l
$arc.start:=0
$arc.end:=$startY_r
$arc.foregroundColor:=$circBarColor_t
$arc.backgroundColor:=""  //none
$arc.strokeWidth:=$circBarWidth_l
$arc.strokeLinecap:=$circBarlinecap_t
If ($instance_obj.cpb.bar.isBarbershop)
	$arc.start:=360/100*$instance_obj.start
	$arc.end:=360/100*$instance_obj.end
	
	$barRef_t:=AJUI_initSVGArc ($arc)
Else 
	If ($percent<100)
		If ($percent>0)
			$barRef_t:=AJUI_initSVGArc ($arc)
		End if 
	Else 
		$barRef_t:=AJUI_initSVGCircle ($arc)
	End if 
End if 

If ($percentDisplay_b)
	$textRef_t:=SVG_New_textArea ($svgRef_t;$textValue_t;$textX_l;$textY_l;$textAreaWidth_l;$textAreaHeight_l;$textFontName_t;$circBgBarintRadius_l;Utl_fontStyle2Constant ($textFontstyle_t);Align center)
	SVG_SET_OPACITY ($textRef_t;$opacity;$opacity)
End if 

If (False)
	SVGTool_SHOW_IN_VIEWER ($svgRef_t)
End if 

SVG EXPORT TO PICTURE($svgRef_t;$pict)
SVG_CLEAR ($svgRef_t)

OBJECT Get pointer(Object named;$pictObjectName_t)->:=$pict
AJUI_ResizePictObjAfterDraw ($pictObjectName_t;$pict)