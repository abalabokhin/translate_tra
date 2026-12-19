// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : UDELF02.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~UDELF02~

IF ~Global("init2","AR2401",1)~ THEN BEGIN 0 // from:
  SAY #54847 /* ~Back, drow! Back to the depths you call home! I will not have creatures such as you amidst the trees of Suldanessellar!~ */
  IF ~~ THEN EXIT
END

IF ~Global("init2","AR2401",2)~ THEN BEGIN 1 // from:
  SAY #55184 /* ~Flee this place lest you fall as a casualty of circumstance! Get to the surface and report to Elhan; he will see to your safety.~ */
  IF ~~ THEN DO ~SetGlobal("escapeElf2","AR2401",1)
EscapeArea()~ EXIT
END
