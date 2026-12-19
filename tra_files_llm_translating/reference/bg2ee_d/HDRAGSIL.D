// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : HDRAGSIL.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~HDRAGSIL~

IF ~NumTimesTalkedTo(0)
~ THEN BEGIN 0 // from:
  SAY #58294 /* ~You have mastered your Pride, <CHARNAME>. The Tear of Bhaal is yours. Go well.~ */
  IF ~~ THEN DO ~GiveItem("MISCB8",LastTalkedToBy)
StartCutSceneMode()
StartCutScene("cut76a")~ EXIT
END
