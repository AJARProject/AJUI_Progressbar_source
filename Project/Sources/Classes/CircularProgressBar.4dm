Class constructor
	
	AJUI_CPB_Init(This)
	
	
Function radius($param1 : Integer) -> $result : Integer
	// ----------------------
	// Circular bar
	// ----------------------
	// Getter and setter for the size of the radius of the CPB
	
	// $1 : (longint) (optional) radius size
	// $0 : (longint) (return) current radius size
	
	
	If (Count parameters=0)
		$result:=AJUI_GetSet_CPBRadius
	Else 
		AJUI_GetSet_CPBRadius($param1)
	End if 
	
Function sizeAuto($param1 : Boolean) -> $result : Boolean
	// ----------------------
	// Circular bar
	// ----------------------
	// Getter and setter to activate/inactivate the calculation of the radius based on the form object size
	
	// $1 : (boolean) (optional) activate/inactivate
	// $0 : (boolean) (return) auto sized radius ?
	
	
	If (Count parameters=0)
		$result:=AJUI_GetSet_CPBRadiusAutoSize
	Else 
		AJUI_GetSet_CPBRadiusAutoSize($param1)
	End if 
	
Function backgroundColor($param1 : Text) -> $result : Text
	// ----------------------
	// Background bar
	// ----------------------
	// Gettter and setter for the background color of the bar
	
	// $1 : (text) (optional) color
	// $0 : (text) (return) current bar BG color
	
	
	If (Count parameters=0)
		$result:=AJUI_GetSet_CPBBackgroundColor
	Else 
		AJUI_GetSet_CPBBackgroundColor($param1)
	End if 
	
Function bgColor($param1 : Text) -> $result : Text
	// Alias for backgroundColor
	// ----------------------
	// Background bar
	// ----------------------
	// Gettter and setter for the background color of the bar
	
	// $1 : (text) (optional) color
	// $0 : (text) (return) current bar BG color
	
	
	If (Count parameters=0)
		$result:=AJUI_GetSet_CPBBackgroundColor
	Else 
		AJUI_GetSet_CPBBackgroundColor($param1)
	End if 
	
Function fillColor($param1 : Text) -> $result : Text
	// ----------------------
	// Background bar
	// ----------------------
	// Gettter and setter for the internal background color 
	
	// $1 : (text) (optional) color
	// $0 : (text) (return) current internal BG color
	
	
	If (Count parameters=0)
		$result:=AJUI_GetSet_CPBBackgroundFillCo
	Else 
		AJUI_GetSet_CPBBackgroundFillCo($param1)
	End if 
	
	
Function backgroundWidth($param1 : Integer) -> $result : Integer
	// ----------------------
	// Background bar
	// ----------------------
	// Getter and setter for the the width of the background
	
	// $1 : (longint) (optional) widht
	// $0 : (longint) (return) current BG width
	
	
	If (Count parameters=0)
		$result:=AJUI_GetSet_CPBBackgroundWidth
	Else 
		AJUI_GetSet_CPBBackgroundWidth($param1)
	End if 
	
Function bgWidth($param1 : Integer) -> $result : Integer
	// Alias for backgroundWidth
	// ----------------------
	// Background bar
	// ----------------------
	// Getter and setter for the the width of the background
	
	// $1 : (longint) (optional) widht
	// $0 : (longint) (return) current BG width
	
	
	If (Count parameters=0)
		$result:=AJUI_GetSet_CPBBackgroundWidth
	Else 
		AJUI_GetSet_CPBBackgroundWidth($param1)
	End if 
	
Function title($param1 : Text) -> $result : Text
	// ----------------------
	// Text
	// ----------------------
	// Getter and setter for the title label
	
	// $1 : (text) (optional) title
	// $0 : (text) (return) current title
	
	
	If (Count parameters=0)
		$result:=AJUI_GetSet_CPBTitle
	Else 
		AJUI_GetSet_CPBTitle($param1)
	End if 
	
Function subtitle($param1 : Text) -> $result : Text
	// ----------------------
	// Text
	// ----------------------
	// Getter and setter for the label of the subtitle
	
	// $1 : (text) (optional) subtitle
	// $0 : (text) (return) current subtitle
	
	
	If (Count parameters=0)
		$result:=AJUI_GetSet_CPBSubtitle
	Else 
		AJUI_GetSet_CPBSubtitle($param1)
	End if 
	
Function barColor($param1 : Text) -> $result : Text
	// ----------------------
	// ProgressBar
	// ----------------------
	// Getter and setter for the bar color
	
	// $1 : (text) (optional) color
	// $0 : (text) (return) current bar color
	
	
	If (Count parameters=0)
		$result:=AJUI_GetSet_CPBBarColor
	Else 
		AJUI_GetSet_CPBBarColor($param1)
	End if 
	
Function lineCap($param1 : Text) -> $result : Text
	// ----------------------
	// ProgressBar
	// ----------------------
	// Getter and setter for the shape of the bar linecap
	
	// $1 : (text) (optional) linecap
	// $0 : (text) (return) current linecap
	
	
	If (Count parameters=0)
		$result:=AJUI_GetSet_CPBBarLinecap
	Else 
		AJUI_GetSet_CPBBarLinecap($param1)
	End if 
	
Function barSpeed($param1 : Real) -> $result : Real
	// ----------------------
	// ProgressBar
	// ----------------------
	// Getter and setter for the speed of the animations
	
	// $1 : (real) (optional) speed
	// $0 : (real) (return) current speed
	
	
	If (Count parameters=0)
		$result:=AJUI_GetSet_CPBBarSpeed
	Else 
		AJUI_GetSet_CPBBarSpeed($param1)
	End if 
	
Function width($param1 : Integer) -> $result : Integer
	// ----------------------
	// ProgressBar
	// ----------------------
	// Getter and setter for the bar width
	
	// $1 : (longint) (optional) width
	// $0 : (longint) (return) current bar width
	
	
	If (Count parameters=0)
		$result:=AJUI_GetSet_CPBBarWidth
	Else 
		AJUI_GetSet_CPBBarWidth($param1)
	End if 
	
Function name($param1 : Text) -> $result : Text
	// ----------------------
	// ProgressBar
	// ----------------------
	// Getter and setter for the bar width
	
	// $1 : (text) (optional) picture form object name
	// $0 : (text) (return) current  form object
	
	
	If (Count parameters=0)
		$result:=AJUI_GetSet_CPBPictFormObjName
	Else 
		AJUI_GetSet_CPBPictFormObjName($param1)
	End if 
	
Function animated($param1 : Boolean) -> $result : Boolean
	// ----------------------
	// Percent
	// ----------------------
	// Getter and setter method to activate/inactivate the animation
	
	// $1 : (boolean) (optional) activate/inactivate
	// $0 : (boolean) (return) animation activated ?
	
	
	If (Count parameters=0)
		$result:=AJUI_GetSet_CPBAnimation
	Else 
		AJUI_GetSet_CPBAnimation($param1)
	End if 
	
Function showText($param1 : Boolean) -> $result : Boolean
	// ----------------------
	// Percent
	// ----------------------
	// Getter and setter to show/hide the the title and subtitle
	
	// $1 : (boolean) (optional) show/hide
	// $0 : (boolean) (return) show title and subtitle ?
	
	
	If (Count parameters=0)
		$result:=AJUI_GetSet_CPBPercentDisplay
	Else 
		AJUI_GetSet_CPBPercentDisplay($param1)
	End if 
	
Function fontColor($param1 : Text) -> $result : Text
	// ----------------------
	// Percent
	// ----------------------
	// Getter and setter for the font color
	
	// $1 : (text) (optional) color
	// $0 : (text) (return) current text color
	
	
	If (Count parameters=0)
		$result:=AJUI_GetSet_CPBTextFontColor
	Else 
		AJUI_GetSet_CPBTextFontColor($param1)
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
		$result:=AJUI_GetSet_CPBTextFontColor
	Else 
		AJUI_GetSet_CPBTextFontColor($param1)
	End if 
	
Function fontName($param1 : Text) -> $result : Text
	// ----------------------
	// Percent
	// ----------------------
	// Getter and setter for the font name
	
	// $1 : (text) (optional) font name
	// $0 : (text) (return) current font name
	
	
	If (Count parameters=0)
		$result:=AJUI_GetSet_CPBTextFontName
	Else 
		AJUI_GetSet_CPBTextFontName($param1)
	End if 
	
Function fontSize($param1 : Integer) -> $result : Integer
	// ----------------------
	// Percent
	// ----------------------
	// Getter and setter for the font size
	
	// $1 : (longint) (optional) font size
	// $0 : (longint) (return) current font size
	
	
	If (Count parameters=0)
		$result:=AJUI_GetSet_CPBTextFontSize
	Else 
		AJUI_GetSet_CPBTextFontSize($param1)
	End if 
	
Function fontStyle($param1 : Text) -> $result : Text
	// ----------------------
	// Percent
	// ----------------------
	// Getter and setter for the font style
	
	// $1 : (text) (optional) font style
	// $0 : (text) (return) current font style
	
	
	If (Count parameters=0)
		$result:=AJUI_GetSet_CPBTextFontStyle
	Else 
		AJUI_GetSet_CPBTextFontStyle($param1)
	End if 
	
Function value($param1 : Real) -> $result : Real
	// ----------------------
	// Percent
	// ----------------------
	// Getter and Setter of the percent value for the bar
	
	// $1 : (real) (optional) value between 0 and 100
	// $0 : (real) (return) current percent value
	
	
	If (Count parameters=0)
		$result:=AJUI_GetSet_CPBPercentValue
	Else 
		AJUI_GetSet_CPBPercentValue($param1)
	End if 
	
Function draw($param1 : Integer)
	// ----------------------
	// Process
	// ----------------------
	// Launcher method to draw the circular progressbar
	
	// $1 : (longint) (optional) form window ref
	
	
	
	If (Count parameters=0)
		AJUI_LaunchCPBProcess
	Else 
		AJUI_LaunchCPBProcess($param1)
	End if 
	
Function barberShop($param1 : Integer)
	// ----------------------
	// Process
	// ----------------------
	// Launcher method to draw the circular Barbershop
	
	// $1 : (longint) (optional) form window ref
	
	
	
	If (Count parameters=0)
		AJUI_LaunchCPBBarberShopProcess
	Else 
		AJUI_LaunchCPBBarberShopProcess($param1)
	End if 
	
Function abort
	// ----------------------
	// Process
	// ----------------------
	// This method will stop the CPB process and kill related workers
	
	AJUI_CPBStopProcess