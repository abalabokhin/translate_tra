// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : PTHRAL04.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~PTHRAL04~

IF ~NumTimesTalkedTo(0)
!Global("ThrallOrb","GLOBAL",2)~ THEN BEGIN 0 // from:
  SAY #37026 /* ~What is this? What is this? Are the prisoners escaping?!~ */
  IF ~~ THEN DO ~SetNumTimesTalkedTo(1)
~ EXTERN ~PTHRAL05~ 0
END

IF ~~ THEN BEGIN 1 // from:
  SAY #37028 /* ~Yes! He will be ever so angry if anything happens to his favorite!~ */
  IF ~~ THEN DO ~DialogueInterrupt(FALSE)~ EXTERN ~PTHRAL05~ 1
END
