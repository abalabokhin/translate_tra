// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : HGSKL01.DLG
// source   : data/25Dialog.bif
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~HGSKL01~

IF ~NumTimesTalkedTo(0)~ THEN BEGIN 0 // from:
  SAY #66050 /* ~It... it is the master... the master come again! No... hold...~ */
  IF ~~ THEN GOTO 1
END

IF ~~ THEN BEGIN 1 // from: 0.0
  SAY #66051 /* ~No, it is but a vessel for the master's power! An abomination! Kill it! Kill them all in the name of Bhaal!~ */
  IF ~~ THEN DO ~Shout(151)
Enemy()
~ EXIT
END
