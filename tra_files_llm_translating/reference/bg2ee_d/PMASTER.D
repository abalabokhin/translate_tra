// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : PMASTER.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~PMASTER~

IF ~NumTimesTalkedTo(0)
~ THEN BEGIN 0 // from:
  SAY #37034 /* ~You! You are the ones who have brought such disruption to this prison and my thralls, eh? Well, this will be the end of that!~ */
  IF ~~ THEN DO ~ActionOverride("pdwarf01",RunAwayFrom([PC],75))
CreateCreatureObject("PAIREL01",Myself,0,0,0)
CreateCreatureObject("PAIREL01",Myself,0,0,0)
Enemy()
~ EXIT
END
