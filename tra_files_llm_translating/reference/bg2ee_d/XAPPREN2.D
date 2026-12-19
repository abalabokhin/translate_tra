// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : XAPPREN2.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~XAPPREN2~

IF ~NumTimesTalkedTo(0)
!Dead("XAppren1")
!StateCheck("XAppren1",STATE_SLEEPING)~ THEN BEGIN 0 // from:
  SAY #23665 /* ~Eeeek! Prebek! Intruders!~ */
  IF ~~ THEN EXTERN ~XAPPREN1~ 0
END

IF ~~ THEN BEGIN 1 // from:
  SAY #23668 /* ~Testing us? Again?~ */
  IF ~~ THEN EXTERN ~XAPPREN1~ 1
END

IF ~~ THEN BEGIN 2 // from:
  SAY #23670 /* ~Yes, I remember. Well, you may be right... perhaps we should ask them?~ */
  IF ~~ THEN EXTERN ~XAPPREN1~ 2
END

IF ~~ THEN BEGIN 3 // from:
  SAY #23672 /* ~Errr... all right. Foul intruders! We shall stop you for our master!~ */
  IF ~~ THEN DO ~Enemy()~ EXTERN ~XAPPREN1~ 3
END

IF ~True()
!Dead("xappren1")~ THEN BEGIN 4 // from:
  SAY #23675 /* ~AAAAAHHHH!~ */
  IF ~~ THEN EXIT
END
