var $evt : Integer
$evt:=Form event code

Case of 
	: ($evt=On Load)
		
		Form.progressbar:=AJUI_ProgressBar.new()
		
		Form.progressbar.animated(True)
		Form.progressbar.name("AJUI_PBpict_container")
		
		Form.progressbar.value(50)
		HDI_setPB_percent
		
	: ($evt=On Data Change)
		HDI_setPB_percent
		
	: ($evt=On Close Box)
		Form.progressbar.abort()
		Form.progressbar.value(0)
		
		CANCEL
		
End case 

