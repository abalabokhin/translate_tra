// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : GERDE.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~GERDE~

IF ~NumTimesTalkedTo(0)
~ THEN BEGIN 0 // from:
  SAY #15163 /* ~Igarol~ */
  IF ~~ THEN JOURNAL #15696 /* ~Helping Tiris in Trademeet

I went back to tell Tiris the good news... that Rejiek was dead and Raissa now safe. Apparently, however, Raissa had already returned and left with Tiris. Tiris's parents report that Raissa was acting "strange," and somehow knew that Tiris was not coming back. Perhaps Raissa was the skin dancer after all... I had no way of knowing. If I see them again, however... I'll know better.~ */ EXIT
END

IF ~Global("HelpGerde","GLOBAL",1)
~ THEN BEGIN 1 // from:
  SAY #15164 /* ~Faster than Chiktikka Fastpaws!~ [AERIE27] */
  IF ~~ THEN DO ~SetGlobal("HelpGerde","GLOBAL",2)
GiveGoldForce(75)
EscapeArea()
~ EXIT
END

IF ~Global("HelpGerde","GLOBAL",0)
~ THEN BEGIN 2 // from:
  SAY #15165 /* ~I'll do it.~ [AERIE28] */
  IF ~~ THEN DO ~~ EXIT
END

IF ~~ THEN BEGIN 3 // from:
  SAY #15166 /* ~Lagole Gon~ */
  IF ~~ THEN DO ~~ EXIT
END

IF ~false()~ THEN BEGIN 4 // from:
  SAY #15167 /* ~In Baervan's name, it shall be done.~ [AERIE29] */
  IF ~~ THEN DO ~~ EXIT
END

IF ~True()
~ THEN BEGIN 5 // from:
  SAY #15168 /* ~Lagole Gon~ */
  IF ~~ THEN DO ~~ EXIT
END
