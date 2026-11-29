//%attributes = {"invisible":true}
// AJUI_CircularProgressBar_Init ( $instance_obj ) 
//
// $instance_obj : (object) instance of a CPB
//
// Init the properties of the circular progressbar into the object in parameter

#DECLARE($param1 : Object)

If (False)
	// ----------------------------------------------------
	// User name (OS): Gary Criblez
	// Date and time: 23.05.19, 09:20:20
	// ----------------------------------------------------
	// Method: AJUI_CircularProgressBar_Init
	// Description
	// 
	//
	// ----------------------------------------------------
End if 


var $instance_obj : Object

$instance_obj:=$param1

If ($instance_obj.cpb=Null)
	$instance_obj.cpb:=New object
End if 

//background circular progressbar
$instance_obj.cpb.radius:=100  // external radius
$instance_obj.cpb.autoRadiusSize:=True  //auto size

$instance_obj.cpb.bgBar:=New object  // background bar properties
$instance_obj.cpb.svgArea:=New object  // svg area properties
$instance_obj.cpb.bar:=New object  // bar properties
$instance_obj.cpb.percent:=New object  // percent and display properties
$instance_obj.cpb.text:=New object  // text and display properties
$instance_obj.cpb.msc:=New object  //miscellaneous

// msc definition
$instance_obj.cpb.msc.windowRef:=0

// Background Bar definition
$instance_obj.cpb.bgBar.width:=16
$instance_obj.cpb.bgBar.color:="lightgray"
$instance_obj.cpb.bgBar.fillColor:="none"

//progressBar definition
$instance_obj.cpb.bar.pictureFormObjName:=""
$instance_obj.cpb.bar.width:=12
$instance_obj.cpb.bar.offset:=1
$instance_obj.cpb.bar.color:="#3B88FD:80"  // default color and opacity
$instance_obj.cpb.bar.speed:=1  // speed 1sec / 60 %
$instance_obj.cpb.bar.linecap:="butt"  // butt, round, square
$instance_obj.cpb.bar.isBarbershop:=False  // default simple progressbar

//text definition
$instance_obj.cpb.text.title:="$value_l"
$instance_obj.cpb.text.subtitle:="%"

//percent definition
$instance_obj.cpb.percent.animated:=False
$instance_obj.cpb.percent.display:=True
$instance_obj.cpb.percent.font:=New object
$instance_obj.cpb.percent.font.name:="Helvetica,Arial"
$instance_obj.cpb.percent.font.size:=35
$instance_obj.cpb.percent.font.color:="gray:80"
$instance_obj.cpb.percent.font.style:="bold"  // 0=Plain, 1=Bold, 2=Italic, 4=Underline, 8 = Strikethrough
$instance_obj.cpb.percent.value:=New object  // percent values
If ($instance_obj.cpb.percent.value.previous=Null)
	$instance_obj.cpb.percent.value.previous:=0
Else 
	$instance_obj.cpb.percent.value.previous:=$instance_obj.cpb.percent
End if 
$instance_obj.cpb.percent.value.current:=0

// SVG Area definition
$instance_obj.cpb.svgArea.widthSVG_l:=$instance_obj.cpb.bgBar.width+10
$instance_obj.cpb.svgArea.heightSVG_l:=$instance_obj.cpb.bgBar.width+10
$instance_obj.cpb.svgArea.positionX:=5
$instance_obj.cpb.svgArea.positionY:=5



// barbershop definition
If (Storage.barbershop.run=Null)
	Use (Storage)
		Storage.barbershop:=New shared object("run";New shared object)
	End use 
End if 

