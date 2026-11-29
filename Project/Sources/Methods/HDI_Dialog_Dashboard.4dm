//%attributes = {"invisible":true}
  // HDI_Dialog_Dashboard (  ) 

If (False)
	  // ----------------------------------------------------
	  // User name (OS): Gary Criblez
	  // Date and time: 06.06.19, 10:37:45
	  // ----------------------------------------------------
	  // Method: HDI_Dialog_Dashboard
	  // Description
	  // HDI dialog to show an exemple of dashboard
	  //
	  // ----------------------------------------------------
End if 

var $winRef_l : Integer

$winRef_l:=Open form window("AJUI_testDashboard";Plain form window;On the left;At the top)
DIALOG("AJUI_testDashboard")