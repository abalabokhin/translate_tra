// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : SLAVER2.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~SLAVER2~

IF ~~ THEN BEGIN 0 // from:
  SAY #19766 /* ~You ain't seen nothin'. (A sack of coin is handed to the guard.)~ */
  IF ~~ THEN EXTERN ~SLAMNG01~ 1
END

IF ~~ THEN BEGIN 1 // from:
  SAY #19768 /* ~Quiet! Or ye'll be squished, bug!~ */
  IF ~~ THEN EXTERN ~SLSLAVE~ 3
END

IF ~~ THEN BEGIN 2 // from:
  SAY #19770 /* ~I says quiet!~ */
  IF ~!IsValidForPartyDialog("Keldorn")
!IsValidForPartyDialog("Minsc")
!IsValidForPartyDialog("Jaheira")
!IsValidForPartyDialog("Yoshimo")~ THEN EXIT
  IF ~IsValidForPartyDialog("Keldorn")~ THEN EXTERN ~KELDORJ~ 93
  IF ~!IsValidForPartyDialog("Keldorn")
IsValidForPartyDialog("Minsc")~ THEN EXTERN ~MINSCJ~ 72
  IF ~!IsValidForPartyDialog("Keldorn")
!IsValidForPartyDialog("Minsc")
IsValidForPartyDialog("Jaheira")~ THEN EXTERN ~JAHEIRAJ~ 318
  IF ~!IsValidForPartyDialog("Keldorn")
!IsValidForPartyDialog("Minsc")
!IsValidForPartyDialog("Jaheira")
IsValidForPartyDialog("Yoshimo")~ THEN EXTERN ~YOSHJ~ 30
END

IF ~NumTimesTalkedTo(0)~ THEN BEGIN 3 // from:
  SAY #19779 /* ~Get lost. It be none o' yer business.~ */
  IF ~~ THEN EXIT
END
