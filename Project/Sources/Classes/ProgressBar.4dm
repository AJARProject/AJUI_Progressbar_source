Class constructor
	
	AJUI_PB_Init(This)
	
	
Function height($param1 : Integer) -> $result : Integer
	// ----------------------
	// Container
	// ----------------------
	// Getter and setter for the height of the progressbar
	
	// $1 : (longint) (optional) height
	// $0 : (longint) (return) current height
	
	
	If (Count parameters=0)
		$result:=AJUI_GetSet_PBAreaHeight
	Else 
		AJUI_GetSet_PBAreaHeight($param1)
	End if 
	
Function width($param1 : Integer) -> $result : Integer
	// ----------------------
	// Container
	// ----------------------
	// Getter and setter for the width of the progressbar
	
	// $1 : (longint) (optional) width
	// $0 : (longint) (return) current width
	
	
	If (Count parameters=0)
		$result:=AJUI_GetSet_PBAreaWidth
	Else 
		AJUI_GetSet_PBAreaWidth($param1)
	End if 
	
Function backgroundColor($param1 : Text) -> $result : Text
	// ----------------------
	// Container
	// ----------------------
	// Getter and setter for the background color of the progress area
	
	// $1 : (text) (optional) color
	// $0 : (text) (return) current BG color
	
	
	If (Count parameters=0)
		$result:=AJUI_GetSet_PBBGColor
	Else 
		AJUI_GetSet_PBBGColor($param1)
	End if 
	
	
Function bgColor($param1 : Text) -> $result : Text
	// Alias for backgroundColor
	// ----------------------
	// Container
	// ----------------------
	// Getter and setter for the background color of the progress area
	
	// $1 : (text) (optional) color
	// $0 : (text) (return) current BG color
	
	
	If (Count parameters=0)
		$result:=AJUI_GetSet_PBBGColor
	Else 
		AJUI_GetSet_PBBGColor($param1)
	End if 
	
Function borderColor($param1 : Text) -> $result : Text
	// ----------------------
	// Container
	// ----------------------
	// Getter and setter for the border color of the progress area
	
	// $1 : (text) (optional) color
	// $0 : (text) (return) current border color
	
	
	If (Count parameters=0)
		$result:=AJUI_GetSet_PBBorderColor
	Else 
		AJUI_GetSet_PBBorderColor($param1)
	End if 
	
Function borderSize($param1 : Integer) -> $result : Integer
	// ----------------------
	// Container
	// ----------------------
	// Gettter and setter for the border size of the progress area
	
	// $1 : (longint) (optional) size
	// $0 : (longint) (return) current border size
	
	
	If (Count parameters=0)
		$result:=AJUI_GetSet_PBBorderSize
	Else 
		AJUI_GetSet_PBBorderSize($param1)
	End if 
	
Function cornerRadius($param1 : Integer) -> $result : Integer
	// ----------------------
	// Container
	// ----------------------
	// Getter and setter for the value of the corner radius of the progress area
	
	// $1 : (longint) (optional) corner radius
	// $0 : (longint) (return) current corner radius
	
	
	If (Count parameters=0)
		$result:=AJUI_GetSet_PBCornerRadius
	Else 
		AJUI_GetSet_PBCornerRadius($param1)
	End if 
	
Function windowColor($param1 : Text) -> $result : Text
	// ----------------------
	// SVG Area
	// ----------------------
	// Getter and setter for the window background color
	
	// $1 : (text) (optional) color
	// $0 : (text) (return) current window BG color
	
	
	If (Count parameters=0)
		$result:=AJUI_GetSet_PBWindowColor
	Else 
		AJUI_GetSet_PBWindowColor($param1)
	End if 
	
Function textPosition($param1 : Text) -> $result : Text
	// ----------------------
	// Text
	// ----------------------
	// Getter and setter for the text position
	
	// $1 : (text) (optional) position
	// $0 : (text) (return) current text position
	
	
	If (Count parameters=0)
		$result:=AJUI_GetSet_PBTextPosition
	Else 
		AJUI_GetSet_PBTextPosition($param1)
	End if 
	
Function title($param1 : Text) -> $result : Text
	// ----------------------
	// Text
	// ----------------------
	// Getter and setter for the title label
	
	// $1 : (text) (optional) title
	// $0 : (text) (return) current title
	
	
	If (Count parameters=0)
		$result:=AJUI_GetSet_PBTitle
	Else 
		AJUI_GetSet_PBTitle($param1)
	End if 
	
Function barColor($param1 : Text) -> $result : Text
	// ----------------------
	// Bar
	// ----------------------
	// Getter and setter for the bar color
	
	// $1 : (text) (optional) color
	// $0 : (text) (return) current bar color
	
	
	If (Count parameters=0)
		$result:=AJUI_GetSet_PBBarColor
	Else 
		AJUI_GetSet_PBBarColor($param1)
	End if 
	
Function barOffset($param1 : Integer) -> $result : Integer
	// ----------------------
	// Bar
	// ----------------------
	// Getter and setter for the offset of the bar
	
	// $1 : (longint) (optional) offset
	// $0 : (longint) (return) current bar offset
	
	
	If (Count parameters=0)
		$result:=AJUI_GetSet_PBBarOffset
	Else 
		AJUI_GetSet_PBBarOffset($param1)
	End if 
	
Function barSpeed($param1 : Real) -> $result : Real
	// ----------------------
	// Bar
	// ----------------------
	// Getter and setter for the speed of the animations
	
	// $1 : (real) (optional) speed
	// $0 : (real) (return) current speed
	
	
	If (Count parameters=0)
		$result:=AJUI_GetSet_PBBarSpeed
	Else 
		AJUI_GetSet_PBBarSpeed($param1)
	End if 
	
Function name($param1 : Text) -> $result : Text
	// ----------------------
	// Bar
	// ----------------------
	// Getter and setter for the name of the picture form object who receive the svg
	
	// $1 : (text) (optional) picture form object name
	// $0 : (text) (return) current form object
	
	
	If (Count parameters=0)
		$result:=AJUI_GetSet_PBPictFormObjName
	Else 
		AJUI_GetSet_PBPictFormObjName($param1)
	End if 
	
Function animated($param1 : Boolean) -> $result : Boolean
	// ----------------------
	// Percent
	// ----------------------
	// Getter and setter method to activate/inactivate the animation
	
	// $1 : (boolean) (optional) activate/inactivate
	// $0 : (boolean) (return) animation activated ?
	
	
	If (Count parameters=0)
		$result:=AJUI_GetSet_PBAnimation
	Else 
		AJUI_GetSet_PBAnimation($param1)
	End if 
	
Function showText($param1 : Boolean) -> $result : Boolean
	// ----------------------
	// Percent
	// ----------------------
	// Getter and setter to show/hide the the title 
	
	// $1 : (boolean) (optional) show/hide
	// $0 : (boolean) (return) show title ?
	
	
	If (Count parameters=0)
		$result:=AJUI_GetSet_PBPercentDisplay
	Else 
		AJUI_GetSet_PBPercentDisplay($param1)
	End if 
	
Function fontColor($param1 : Text) -> $result : Text
	// ----------------------
	// Percent
	// ----------------------
	// Getter and setter for the font color
	
	// $1 : (text) (optional) color
	// $0 : (text) (return) current text color
	
	
	If (Count parameters=0)
		$result:=AJUI_GetSet_PBTextFontColor
	Else 
		AJUI_GetSet_PBTextFontColor($param1)
	End if 
	
Function color($param1 : Text) -> $result : Text
	// Alias for fontColor
	// ----------------------
	// Percent
	// ----------------------
	// Getter and setter for the font color
	
	// $1 : (text) (optional) color
	// $0 : (text) (return) current text color
	
	
	If (Count parameters=0)
		$result:=AJUI_GetSet_PBTextFontColor
	Else 
		AJUI_GetSet_PBTextFontColor($param1)
	End if 
	
Function fontName($param1 : Text) -> $result : Text
	// ----------------------
	// Percent
	// ----------------------
	// Getter and setter for the font name
	
	// $1 : (text) (optional) font name
	// $0 : (text) (return) current font name
	
	
	If (Count parameters=0)
		$result:=AJUI_GetSet_PBTextFontName
	Else 
		AJUI_GetSet_PBTextFontName($param1)
	End if 
	
Function fontSize($param1 : Integer) -> $result : Integer
	// ----------------------
	// Percent
	// ----------------------
	// Getter and setter for the font size
	
	// $1 : (longint) (optional) font size
	// $0 : (longint) (return) current font size
	
	
	If (Count parameters=0)
		$result:=AJUI_GetSet_PBTextFontSize
	Else 
		AJUI_GetSet_PBTextFontSize($param1)
	End if 
	
Function fontStyle($param1 : Text) -> $result : Text
	// ----------------------
	// Percent
	// ----------------------
	// Getter and setter for the font style
	
	// $1 : (text) (optional) font style
	// $0 : (text) (return) current font style
	
	
	If (Count parameters=0)
		$result:=AJUI_GetSet_PBTextFontStyle
	Else 
		AJUI_GetSet_PBTextFontStyle($param1)
	End if 
	
Function value($param1 : Real) -> $result : Real
	// ----------------------
	// Percent
	// ----------------------
	// Getter and Setter of the percent value for the bar
	
	// $1 : (real) (optional) value between 0 and 100
	// $0 : (real) (return) current percent value
	
	
	If (Count parameters=0)
		$result:=AJUI_GetSet_PBPercentValue
	Else 
		AJUI_GetSet_PBPercentValue($param1)
		// TODO: automatically draw the progress when setting a value
		//AJUI_LaunchPBProcess
	End if 
	
Function draw($param1 : Integer)
	// ----------------------
	// Process
	// ----------------------
	// Launcher method to draw the progressbar
	
	// $1 : (longint) (optional) form window ref
	
	
	
	If (Count parameters=0)
		AJUI_LaunchPBProcess
	Else 
		AJUI_LaunchPBProcess($param1)
	End if 
	
Function barberShop($param1 : Integer)
	// ----------------------
	// Process
	// ----------------------
	// Launcher method to draw the Barbershop
	
	// $1 : (longint) (optional) form window ref
	
	
	
	If (Count parameters=0)
		AJUI_LaunchBarberShopProcess
	Else 
		AJUI_LaunchBarberShopProcess($param1)
	End if 
	
Function abort
	// ----------------------
	// Process
	// ----------------------
	// This method will stop the PB process and kill related workers
	
	AJUI_PBStopProcess