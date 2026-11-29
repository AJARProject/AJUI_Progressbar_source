//%attributes = {"invisible":true}
  // HDI_Dialog_TestPB (  ) 


If (False)
	  // ----------------------------------------------------
	  // User name (OS): Gary Criblez
	  // Date and time: 06.06.19, 10:36:08
	  // ----------------------------------------------------
	  // Method: HDI_Dialog_TestPB
	  // Description
	  // HDI Dialog to test the progress bar
	  //
	  // ----------------------------------------------------
End if 

var $winRef_l : Integer

$winRef_l:=Open form window("AJUI_testProgressbar_class";Plain form window;On the left;At the top)
DIALOG("AJUI_testProgressbar_class")