// 4D 21 R4: the AJUI_GetSet_* / AJUI_Launch* / AJUI_*StopProcess methods read This.
// They are called with Formula(<method>).call(This {; value}) so that This is the
// instance (documented in FunctionClass .call()), instead of relying on This
// being inherited by a project method called directly from a class function
// (not a documented This context). Same methods as the formula API (New AJUI_*).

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
		$result:=Formula(AJUI_GetSet_PBAreaHeight).call(This)
	Else 
		Formula(AJUI_GetSet_PBAreaHeight).call(This; $param1)
	End if 
	
Function width($param1 : Integer) -> $result : Integer
	// ----------------------
	// Container
	// ----------------------
	// Getter and setter for the width of the progressbar
	
	// $1 : (longint) (optional) width
	// $0 : (longint) (return) current width
	
	
	If (Count parameters=0)
		$result:=Formula(AJUI_GetSet_PBAreaWidth).call(This)
	Else 
		Formula(AJUI_GetSet_PBAreaWidth).call(This; $param1)
	End if 
	
Function backgroundColor($param1 : Text) -> $result : Text
	// ----------------------
	// Container
	// ----------------------
	// Getter and setter for the background color of the progress area
	
	// $1 : (text) (optional) color
	// $0 : (text) (return) current BG color
	
	
	If (Count parameters=0)
		$result:=Formula(AJUI_GetSet_PBBGColor).call(This)
	Else 
		Formula(AJUI_GetSet_PBBGColor).call(This; $param1)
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
		$result:=Formula(AJUI_GetSet_PBBGColor).call(This)
	Else 
		Formula(AJUI_GetSet_PBBGColor).call(This; $param1)
	End if 
	
Function borderColor($param1 : Text) -> $result : Text
	// ----------------------
	// Container
	// ----------------------
	// Getter and setter for the border color of the progress area
	
	// $1 : (text) (optional) color
	// $0 : (text) (return) current border color
	
	
	If (Count parameters=0)
		$result:=Formula(AJUI_GetSet_PBBorderColor).call(This)
	Else 
		Formula(AJUI_GetSet_PBBorderColor).call(This; $param1)
	End if 
	
Function borderSize($param1 : Integer) -> $result : Integer
	// ----------------------
	// Container
	// ----------------------
	// Gettter and setter for the border size of the progress area
	
	// $1 : (longint) (optional) size
	// $0 : (longint) (return) current border size
	
	
	If (Count parameters=0)
		$result:=Formula(AJUI_GetSet_PBBorderSize).call(This)
	Else 
		Formula(AJUI_GetSet_PBBorderSize).call(This; $param1)
	End if 
	
Function cornerRadius($param1 : Integer) -> $result : Integer
	// ----------------------
	// Container
	// ----------------------
	// Getter and setter for the value of the corner radius of the progress area
	
	// $1 : (longint) (optional) corner radius
	// $0 : (longint) (return) current corner radius
	
	
	If (Count parameters=0)
		$result:=Formula(AJUI_GetSet_PBCornerRadius).call(This)
	Else 
		Formula(AJUI_GetSet_PBCornerRadius).call(This; $param1)
	End if 
	
Function windowColor($param1 : Text) -> $result : Text
	// ----------------------
	// SVG Area
	// ----------------------
	// Getter and setter for the window background color
	
	// $1 : (text) (optional) color
	// $0 : (text) (return) current window BG color
	
	
	If (Count parameters=0)
		$result:=Formula(AJUI_GetSet_PBWindowColor).call(This)
	Else 
		Formula(AJUI_GetSet_PBWindowColor).call(This; $param1)
	End if 
	
Function textPosition($param1 : Text) -> $result : Text
	// ----------------------
	// Text
	// ----------------------
	// Getter and setter for the text position
	
	// $1 : (text) (optional) position
	// $0 : (text) (return) current text position
	
	
	If (Count parameters=0)
		$result:=Formula(AJUI_GetSet_PBTextPosition).call(This)
	Else 
		Formula(AJUI_GetSet_PBTextPosition).call(This; $param1)
	End if 
	
Function title($param1 : Text) -> $result : Text
	// ----------------------
	// Text
	// ----------------------
	// Getter and setter for the title label
	
	// $1 : (text) (optional) title
	// $0 : (text) (return) current title
	
	
	If (Count parameters=0)
		$result:=Formula(AJUI_GetSet_PBTitle).call(This)
	Else 
		Formula(AJUI_GetSet_PBTitle).call(This; $param1)
	End if 
	
Function barColor($param1 : Text) -> $result : Text
	// ----------------------
	// Bar
	// ----------------------
	// Getter and setter for the bar color
	
	// $1 : (text) (optional) color
	// $0 : (text) (return) current bar color
	
	
	If (Count parameters=0)
		$result:=Formula(AJUI_GetSet_PBBarColor).call(This)
	Else 
		Formula(AJUI_GetSet_PBBarColor).call(This; $param1)
	End if 
	
Function barOffset($param1 : Integer) -> $result : Integer
	// ----------------------
	// Bar
	// ----------------------
	// Getter and setter for the offset of the bar
	
	// $1 : (longint) (optional) offset
	// $0 : (longint) (return) current bar offset
	
	
	If (Count parameters=0)
		$result:=Formula(AJUI_GetSet_PBBarOffset).call(This)
	Else 
		Formula(AJUI_GetSet_PBBarOffset).call(This; $param1)
	End if 
	
Function barSpeed($param1 : Real) -> $result : Real
	// ----------------------
	// Bar
	// ----------------------
	// Getter and setter for the speed of the animations
	
	// $1 : (real) (optional) speed
	// $0 : (real) (return) current speed
	
	
	If (Count parameters=0)
		$result:=Formula(AJUI_GetSet_PBBarSpeed).call(This)
	Else 
		Formula(AJUI_GetSet_PBBarSpeed).call(This; $param1)
	End if 
	
Function name($param1 : Text) -> $result : Text
	// ----------------------
	// Bar
	// ----------------------
	// Getter and setter for the name of the picture form object who receive the svg
	
	// $1 : (text) (optional) picture form object name
	// $0 : (text) (return) current form object
	
	
	If (Count parameters=0)
		$result:=Formula(AJUI_GetSet_PBPictFormObjName).call(This)
	Else 
		Formula(AJUI_GetSet_PBPictFormObjName).call(This; $param1)
	End if 
	
Function animated($param1 : Boolean) -> $result : Boolean
	// ----------------------
	// Percent
	// ----------------------
	// Getter and setter method to activate/inactivate the animation
	
	// $1 : (boolean) (optional) activate/inactivate
	// $0 : (boolean) (return) animation activated ?
	
	
	If (Count parameters=0)
		$result:=Formula(AJUI_GetSet_PBAnimation).call(This)
	Else 
		Formula(AJUI_GetSet_PBAnimation).call(This; $param1)
	End if 
	
Function showText($param1 : Boolean) -> $result : Boolean
	// ----------------------
	// Percent
	// ----------------------
	// Getter and setter to show/hide the the title 
	
	// $1 : (boolean) (optional) show/hide
	// $0 : (boolean) (return) show title ?
	
	
	If (Count parameters=0)
		$result:=Formula(AJUI_GetSet_PBPercentDisplay).call(This)
	Else 
		Formula(AJUI_GetSet_PBPercentDisplay).call(This; $param1)
	End if 
	
Function fontColor($param1 : Text) -> $result : Text
	// ----------------------
	// Percent
	// ----------------------
	// Getter and setter for the font color
	
	// $1 : (text) (optional) color
	// $0 : (text) (return) current text color
	
	
	If (Count parameters=0)
		$result:=Formula(AJUI_GetSet_PBTextFontColor).call(This)
	Else 
		Formula(AJUI_GetSet_PBTextFontColor).call(This; $param1)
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
		$result:=Formula(AJUI_GetSet_PBTextFontColor).call(This)
	Else 
		Formula(AJUI_GetSet_PBTextFontColor).call(This; $param1)
	End if 
	
Function fontName($param1 : Text) -> $result : Text
	// ----------------------
	// Percent
	// ----------------------
	// Getter and setter for the font name
	
	// $1 : (text) (optional) font name
	// $0 : (text) (return) current font name
	
	
	If (Count parameters=0)
		$result:=Formula(AJUI_GetSet_PBTextFontName).call(This)
	Else 
		Formula(AJUI_GetSet_PBTextFontName).call(This; $param1)
	End if 
	
Function fontSize($param1 : Integer) -> $result : Integer
	// ----------------------
	// Percent
	// ----------------------
	// Getter and setter for the font size
	
	// $1 : (longint) (optional) font size
	// $0 : (longint) (return) current font size
	
	
	If (Count parameters=0)
		$result:=Formula(AJUI_GetSet_PBTextFontSize).call(This)
	Else 
		Formula(AJUI_GetSet_PBTextFontSize).call(This; $param1)
	End if 
	
Function fontStyle($param1 : Text) -> $result : Text
	// ----------------------
	// Percent
	// ----------------------
	// Getter and setter for the font style
	
	// $1 : (text) (optional) font style
	// $0 : (text) (return) current font style
	
	
	If (Count parameters=0)
		$result:=Formula(AJUI_GetSet_PBTextFontStyle).call(This)
	Else 
		Formula(AJUI_GetSet_PBTextFontStyle).call(This; $param1)
	End if 
	
Function value($param1 : Real) -> $result : Real
	// ----------------------
	// Percent
	// ----------------------
	// Getter and Setter of the percent value for the bar
	
	// $1 : (real) (optional) value between 0 and 100
	// $0 : (real) (return) current percent value
	
	
	If (Count parameters=0)
		$result:=Formula(AJUI_GetSet_PBPercentValue).call(This)
	Else 
		Formula(AJUI_GetSet_PBPercentValue).call(This; $param1)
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
		Formula(AJUI_LaunchPBProcess).call(This)
	Else 
		Formula(AJUI_LaunchPBProcess).call(This; $param1)
	End if 
	
Function barberShop($param1 : Integer)
	// ----------------------
	// Process
	// ----------------------
	// Launcher method to draw the Barbershop
	
	// $1 : (longint) (optional) form window ref
	
	
	
	If (Count parameters=0)
		Formula(AJUI_LaunchBarberShopProcess).call(This)
	Else 
		Formula(AJUI_LaunchBarberShopProcess).call(This; $param1)
	End if 
	
Function abort
	// ----------------------
	// Process
	// ----------------------
	// This method will stop the PB process and kill related workers
	
	Formula(AJUI_PBStopProcess).call(This)