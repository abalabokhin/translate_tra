// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : PPARAN2.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~PPARAN2~

IF ~True()~ THEN BEGIN 0 // from:
  SAY #43872 /* ~This shall be your ship to the island. The bulk of your gold purchased your passage—as well as the silence of the crew.~ [ARAN25] */
  IF ~~ THEN DO ~SetGlobal("ThiefGroup","GLOBAL",1)~ EXTERN ~PPSAEM~ 42
END

IF ~~ THEN BEGIN 1 // from:
  SAY #43900 /* ~The personal habits of your crew are your business, Captain. Just as long as they perform as they should and deliver my people in good time.~ [ARAN26] */
  IF ~~ THEN EXTERN ~PPSAEM~ 43
END

IF ~~ THEN BEGIN 2 // from:
  SAY #43902 /* ~Then let us proceed to introductions. <CHARNAME>, this is Captain Saemon Havarian. He and his ship will... Mr. Havarian, what is your ship called?~ */
  IF ~~ THEN EXTERN ~PPSAEM~ 44
END

IF ~~ THEN BEGIN 3 // from:
  SAY #43910 /* ~Do not anger the captain, <CHARNAME>; there is little choice to be had in this matter. No other ship would dare the crossing.~ */
  IF ~~ THEN EXTERN ~PPSAEM~ 46
END

IF ~~ THEN BEGIN 4 // from:
  SAY #43912 /* ~That is why I have included some protection for this voyage.~ */
  IF ~~ THEN EXTERN ~PPSAEM~ 48
END

IF ~~ THEN BEGIN 5 // from:
  SAY #43914 /* ~Certainly. I am providing an extra crew member, one that will attempt to improve the overall safety of the voyage.~ */
  IF ~~ THEN GOTO 6
END

IF ~~ THEN BEGIN 6 // from: 5.0
  SAY #43915 /* ~This is Sime, and she will be staying very close to you, Saemon Havarian. For your safety, of course.~ */
  IF ~~ THEN EXTERN ~PPSAEM~ 49
END

IF ~~ THEN BEGIN 7 // from:
  SAY #43919 /* ~Sime shall also advise you, <CHARNAME>. She is acquainted with a few of the inhabitants of the island. ~ */
  IF ~~ THEN EXTERN ~PPSAEM~ 51
END
