// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : CEFGT04.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~CEFGT04~

IF ~!Dead("cefald01")~ THEN BEGIN 0 // from:
  SAY #46952 /* ~Let all who oppose nature meet their doom at her hands!~ */
  IF ~~ THEN EXIT
END

IF ~Dead("cefald01")~ THEN BEGIN 1 // from:
  SAY #46953 /* ~Thank you for removing Faldorn from power. All of us wished that we could challenge her, but she was too powerful. May the Earthmother bless you.~ */
  IF ~~ THEN EXIT
END
