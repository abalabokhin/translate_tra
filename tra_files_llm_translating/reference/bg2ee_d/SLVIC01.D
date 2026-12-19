// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : SLVIC01.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~SLVIC01~

IF ~~ THEN BEGIN 0 // from:
  SAY #19739 /* ~For the love of Helm! Somebody help me! Please!~ */
  IF ~IsValidForPartyDialog("Keldorn")~ THEN EXTERN ~KELDORJ~ 91
  IF ~!IsValidForPartyDialog("Keldorn")
IsValidForPartyDialog("Minsc")~ THEN EXTERN ~MINSCJ~ 71
  IF ~!IsValidForPartyDialog("Keldorn")
!IsValidForPartyDialog("Minsc")
IsValidForPartyDialog("Mazzy")~ THEN EXTERN ~MAZZYJ~ 100
  IF ~!IsValidForPartyDialog("Keldorn")
!IsValidForPartyDialog("Minsc")
!IsValidForPartyDialog("Mazzy")
IsValidForPartyDialog("Aerie")~ THEN EXTERN ~AERIEJ~ 39
  IF ~!IsValidForPartyDialog("Keldorn")
!IsValidForPartyDialog("Minsc")
!IsValidForPartyDialog("Mazzy")
!IsValidForPartyDialog("Aerie")~ THEN DO ~SetGlobal("SlumsMugging","AR0400",2)
~ EXIT
END

IF ~Dead("SlumsMugger2")
Dead("mugger3")
~ THEN BEGIN 1 // from:
  SAY #19740 /* ~Th-thank you, kindly, <SIRMAAM>. Thank you for your assistance!~ */
  IF ~~ THEN DO ~AddexperienceParty(3500)
EscapeArea()
~ EXIT
END
