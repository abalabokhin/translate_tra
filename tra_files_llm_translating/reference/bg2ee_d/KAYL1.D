// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : KAYL1.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~KAYL1~

IF ~NumTimesTalkedTo(0)~ THEN BEGIN 0 // from:
  SAY #8025 /* ~Squire Anomen, a word if you please.~ [KAYLXX02] */
  IF ~~ THEN DO ~SetGlobal("TalkedToKayl","GLOBAL",1)~ EXTERN ~ANOMENJ~ 79
END

IF ~~ THEN BEGIN 1 // from:
  SAY #8047 /* ~I am Sir Ryan Trawl, a paladin of the Most Noble Order of the Radiant Heart. In Torm's name, I greet thee.~ */
  IF ~~ THEN EXTERN ~ANOMENJ~ 80
END

IF ~~ THEN BEGIN 2 // from:
  SAY #8048 /* ~Indeed it has. In the name of the prelate, the council requests your return to the High Hall. ~ */
  IF ~~ THEN EXTERN ~ANOMENJ~ 81
END

IF ~~ THEN BEGIN 3 // from:
  SAY #8049 /* ~So shall it be. In Torm's name I bless thee, Anomen.~ */
  IF ~~ THEN EXTERN ~ANOMENJ~ 82
END

IF ~~ THEN BEGIN 4 // from:
  SAY #8050 /* ~I shall see you at the High Hall, Anomen. Good luck!~ */
  IF ~~ THEN DO ~SetGlobalTimer("AnomenTrial","GLOBAL",14400)
SetGlobal("AnomenGoesTrial","GLOBAL",1)
EscapeArea()~ UNSOLVED_JOURNAL #10928 /* ~Anomen's judgment

The time has come for Anomen's trial, to see whether he shall become a full knight of the Most Noble Order of the Radiant Heart. He must present himself at the Order's hall in the Temple District within the next two days.~ */ EXTERN ~ANOMENJ~ 83
END
