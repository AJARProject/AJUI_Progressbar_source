//%attributes = {"invisible":true}
  // HDI_Dialog_MultiBarbershop (  ) 


If (False)
	  // ----------------------------------------------------
	  // User name (OS): Gary Criblez
	  // Date and time: 06.06.19, 10:38:38
	  // ----------------------------------------------------
	  // Method: HDI_Dialog_MultiBarbershop
	  // Description
	  // HDI dialog to show an exemple of multiple barbershop used in same time
	  //
	  // ----------------------------------------------------
End if 

var $winRef_l : Integer

$winRef_l:=Open form window("AJUI_testMultiBarbershop";Plain form window;On the left;At the top)
DIALOG("AJUI_testMultiBarbershop")