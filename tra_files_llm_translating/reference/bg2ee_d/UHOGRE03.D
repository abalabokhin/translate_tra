// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : UHOGRE03.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~UHOGRE03~

IF ~Global("OgreAlliance","GLOBAL",0)
~ THEN BEGIN 0 // from:
  SAY #33360 /* ~Youse no attack! No attack! We want left in peace, all want! Go speak Madulf!~ */
  IF ~~ THEN DO ~RunAwayFrom([PC],150)
~ EXIT
END

IF ~Global("OgreAlliance","GLOBAL",1)
~ THEN BEGIN 1 // from:
  SAY #33362 /* ~We likes youse... youse done good for us fellows!~ */
  IF ~~ THEN EXIT
END
