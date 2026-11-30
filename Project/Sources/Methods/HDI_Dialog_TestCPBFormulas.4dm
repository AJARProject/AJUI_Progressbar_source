//%attributes = {"invisible":true}
  // HDI_Dialog_TestCPBFormulas (  ) 

If (False)
	  // ----------------------------------------------------
	  // User name (OS): Gary Criblez
	  // Date and time: 06.06.19, 10:34:53
	  // ----------------------------------------------------
	  // Method: HDI_Dialog_TestCPBFormulas
	  // Description
	  // HDI Dialog to test the circular progress bar (formula API)
	  //
	  // ----------------------------------------------------
End if 

var $winRef_l : Integer

$winRef_l:=Open form window("AJUI_testCircularPB";Plain form window;On the left;At the top)
DIALOG("AJUI_testCircularPB")