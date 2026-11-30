//%attributes = {"invisible":true}
// AJUI_PBdrawSVG ( $instance_obj ) 
//
// $instance_obj : (object) instance of an PB
//
// This method will generata the SVG and after that will update the form picture object

#DECLARE($param1 : Object)

If (False)
	// ----------------------------------------------------
	// User name (OS): Maurice Inzirillo
	// Date and time: 23.05.19, 09:22:33
	// ----------------------------------------------------
	// Method: AJUI_PBdrawSVG
	// Description
	// 
	//
	// ----------------------------------------------------
End if 


var $instance_obj; $resultSVG_obj : Object
var $barStart_l; $winTargetRef_l; $fontsize_l; $pbContainerWidth_l; $pbContainerHeight_l; $widthSVG_l; $heightSVG_l; $pbContainerX_l; $pbContainerY_l; $pbContainerCornerRadius; $pbContainerBorderSize; $barX_l; $barY_l; $barWidth_l; $barHeight_l; $barCornerRadius; $barBorderSize; $indice; $barWidth2_l; $width_l : Integer
var $pict : Picture
var $displayPercent_b; $barbershop_b; $autoResize : Boolean
var $percent_r; $offset_r; $left_l; $top_l; $right_l; $bottom_l : Real
var $pictObjectNamet_t; $title_t; $fontStyle_t; $fontName_t; $textPosition_t; $fontColor_t; $pbContainerBorderColor; $pbContainerBGColor; $windowBGColor; $direction; $svgRef_t; $rectWindowRef_t; $rectBannerBGRef_t; $rectBannerFRef_t; $textBannerFRef_t : Text
var $pbContainerFGColor; $barFGColor : Text
var $barX2_l : Real


$instance_obj:=$param1
$resultSVG_obj:=New object

$winTargetRef_l:=$instance_obj.msc.windowRef
$barbershop_b:=$instance_obj.bar.isBarbershop

$textPosition_t:=$instance_obj.text.position
$fontStyle_t:=$instance_obj.percent.font.style
$fontName_t:=$instance_obj.percent.font.name
$fontsize_l:=$instance_obj.percent.font.size
$fontColor_t:=$instance_obj.percent.font.color
$displayPercent_b:=$instance_obj.percent.display

$pictObjectNamet_t:=$instance_obj.bar.pictureFormObjName

If (($instance_obj.progressArea.width+$instance_obj.progressArea.height)=0)
	OBJECT GET COORDINATES(*;$pictObjectNamet_t;$left_l;$top_l;$right_l;$bottom_l)
	
	$pbContainerWidth_l:=$right_l-$left_l-10
	$pbContainerHeight_l:=$bottom_l-$top_l-10
	
	$widthSVG_l:=$pbContainerWidth_l+10
	$heightSVG_l:=$pbContainerHeight_l+10
	
	$autoResize:=True
	
Else 
	$pbContainerWidth_l:=$instance_obj.progressArea.width-10
	$pbContainerHeight_l:=$instance_obj.progressArea.height-10
	$widthSVG_l:=$pbContainerWidth_l+10
	$heightSVG_l:=$pbContainerHeight_l+10
	
	$autoResize:=False
End if 

$pbContainerX_l:=$instance_obj.svgArea.positionX
$pbContainerY_l:=$instance_obj.svgArea.positionY

If (Not($textPosition_t="middle") & ($displayPercent_b))
	// Room for the text above (top) or below (bottom) the bar.
	// Auto size (width and height = 0): the SVG must keep the size of the picture object,
	// which is not resized after the draw; the text room is taken from the bar height.
	// Before 2.2.0 the SVG grew by the text height and the "truncated centered" picture
	// object cut half of the text (top) or of the text and bar (bottom).
	// User-defined size: the SVG grows and AJUI_ResizePictObjAfterDraw resizes the object.
	If ($autoResize)
		$pbContainerHeight_l:=$pbContainerHeight_l-($fontsize_l*1.25)
		If ($pbContainerHeight_l<1)
			$pbContainerHeight_l:=1
		End if 
	Else 
		$heightSVG_l:=$heightSVG_l+($fontsize_l*1.25)
	End if 
	If ($textPosition_t="top")
		$pbContainerY_l:=$pbContainerY_l+($fontsize_l*1.25)
	End if 
End if 

$pbContainerCornerRadius:=$instance_obj.progressArea.cornerRadius
$pbContainerBorderColor:=$instance_obj.progressArea.borderColor
$pbContainerBGColor:=$instance_obj.progressArea.backgroundColor
$pbContainerFGColor:=$instance_obj.bar.color
$windowBGColor:=$instance_obj.svgArea.windowBGColor
$pbContainerBorderSize:=$instance_obj.progressArea.borderSize
$percent_r:=$instance_obj.percent.value.current


$offset_r:=$instance_obj.bar.offset
$barX_l:=$pbContainerX_l+$offset_r
$barY_l:=$pbContainerY_l+$offset_r
$barWidth_l:=$pbContainerWidth_l-(2*$offset_r)
$barHeight_l:=$pbContainerHeight_l-(2*$offset_r)
$barCornerRadius:=$pbContainerCornerRadius-($offset_r/2)
$barFGColor:=$pbContainerFGColor
$barBorderSize:=0
$barStart_l:=$instance_obj.start
$direction:=$instance_obj.bar.direction




//draw SVG
$svgRef_t:=SVG_New($widthSVG_l;$heightSVG_l)
$rectWindowRef_t:=SVG_New_rect($svgRef_t;0;0;$widthSVG_l;$heightSVG_l;0;0;"none";$windowBGColor;0)

$rectBannerBGRef_t:=SVG_New_rect($svgRef_t;$pbContainerX_l;$pbContainerY_l;$pbContainerWidth_l;$pbContainerHeight_l;$pbContainerCornerRadius;$pbContainerCornerRadius;$pbContainerBorderColor;$pbContainerBGColor;$pbContainerBorderSize)
If ($barbershop_b)
	$indice:=$instance_obj.bar.indice
	
	If ($indice=0)
		$barWidth2_l:=$barHeight_l
	Else 
		//If ($indice=105)
		//TRACE
		//End if 
		$barWidth2_l:=$barWidth_l*$indice/100
		If ($barWidth2_l<=$barHeight_l)
			$barWidth2_l:=$barHeight_l
		End if 
	End if 
	
	
	Case of 
		: ($direction="right")
			$barX2_l:=$barX_l
			
		: ($direction="right2")
			
			$barX2_l:=($barWidth_l*$barStart_l/100)+$barX_l
			$barWidth2_l:=$barWidth_l*(100-$barStart_l)/100
			
			If ($barWidth2_l<$barHeight_l)
				$barWidth2_l:=$barHeight_l
				$barX2_l:=$barX_l+$barWidth_l-$barHeight_l
			End if 
			
			
		: ($direction="left2")
			$barX2_l:=($barWidth_l*$barStart_l/100)+$barX_l
			$barWidth2_l:=$barWidth_l*(100-$barStart_l)/100
			
			If ($barWidth2_l<$barHeight_l)
				$barWidth2_l:=$barHeight_l
				$barX2_l:=$barX_l+$barWidth_l-$barHeight_l
			End if 
			
			
		: ($direction="left")
			$barX2_l:=$barX_l
		Else 
			
	End case 
	
	
	
	$rectBannerFRef_t:=SVG_New_rect($svgRef_t;$barX2_l;$barY_l;$barWidth2_l;$barHeight_l;$barCornerRadius;$barCornerRadius;$pbContainerBorderColor;$barFGColor;$barBorderSize)
	
Else 
	
	
	If (Round(($pbContainerWidth_l*$percent_r/100)+0.5;0)>=($pbContainerCornerRadius*2))  //
		$width_l:=$barWidth_l*$percent_r/100
		$rectBannerFRef_t:=SVG_New_rect($svgRef_t;$barX_l;$barY_l;$width_l;$barHeight_l;$barBorderSize;$barCornerRadius;$pbContainerBorderColor;$barFGColor;$barBorderSize)
	Else 
		If ($percent_r>0)
			$width_l:=$barCornerRadius*2
			$rectBannerFRef_t:=SVG_New_rect($svgRef_t;$barX_l;$barY_l;$width_l;$barHeight_l;$barCornerRadius;$barBorderSize;$pbContainerBorderColor;$barFGColor;$barBorderSize)
		End if 
		
	End if 
	
	
	
End if 

If ($displayPercent_b)
	
	Case of 
		: ($textPosition_t="middle")
			$fontsize_l:=Round($barHeight_l/1.25;0)
			
		: ($textPosition_t="top")
			$barY_l:=0
			
		: ($textPosition_t="bottom")
			$barY_l:=$heightSVG_l-($fontsize_l*1.25)
			
		Else 
			$fontsize_l:=Round($barHeight_l/1.25;0)
	End case 
	
	
	
	$title_t:=$instance_obj.text.title
	$title_t:=Replace string($title_t;"$value_l";String(Round($percent_r;0)))
	$title_t:=Replace string($title_t;"$value_r";String($percent_r;"##0.0"))
	$textBannerFRef_t:=SVG_New_textArea($svgRef_t;$title_t;$barX_l;$barY_l;$barWidth_l;$fontsize_l*1.25;$fontName_t;$fontsize_l;Utl_fontStyle2Constant($fontStyle_t);Align center)
	SVG_SET_FONT_COLOR($textBannerFRef_t;$fontColor_t)
End if 

If (False)
	SVGTool_SHOW_IN_VIEWER($svgRef_t)
End if 

SVG EXPORT TO PICTURE($svgRef_t;$pict)
SVG_CLEAR($svgRef_t)
OBJECT Get pointer(Object named;$pictObjectNamet_t)->:=$pict

If ($autoResize=False)
	AJUI_ResizePictObjAfterDraw($pictObjectNamet_t;$pict)
End if 

