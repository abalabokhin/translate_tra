// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : TOWNCR.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~TOWNCR~
//////////////////////////////////////////////////
// WARNING: this file contains non-trivial WEIGHTs
//////////////////////////////////////////////////

IF WEIGHT #4 /* Triggers after states #: 4 3 2 1 even though they appear after this state */
~True()
~ THEN BEGIN 0 // from:
  SAY #2374 /* ~Dear Strachan,

I am writing this as a warning, as one friend to another. I may be too old to take part in all this adventuring business you young ones go on, but I can still be of some use.

There be a <PRO_MANWOMAN> in Athkatla by the name of <CHARNAME>... <PRO_HESHE>'s proven to be a danger to those that use magic, and has turned me in to the authorities here without provocation. I am to be taken by the Cowled Wizards, but I will try to make my escape this eve.

Heed this warning, and don't believe a word the fool says if you meet <PRO_HIMHER>. And use your better judgment this time, boy. Don't go and do something stupid, like seeking this <CHARNAME> out. It's not worth it. Just keep yourself safe.

Your friend,
Cragmoon~ */
  IF ~~ THEN JOURNAL #7262 /* ~The de'Arnise keep has been invaded

Nalia's aunt, Lady Delcia, has been rescued. She has gone to leave the keep on her own, now that I have cleared the path. The fact that she has left is... ah... something of a blessing.~ */ EXIT
END

IF WEIGHT #0 ~StateCheck(Myself,STATE_CHARMED)
~ THEN BEGIN 1 // from:
  SAY #6424 /* ~Oh well. Say what you will, but we remain loyal to Mae'Var.~ */
  IF ~~ THEN EXIT
END

IF WEIGHT #1 ~CheckStatLT(LastTalkedToBy(),6,48)
~ THEN BEGIN 2 // from:
  SAY #8751 /* ~No, you can stay, if you must.~ */
  IF ~~ THEN EXIT
END

IF WEIGHT #2 ~~ THEN BEGIN 3 // from:
  SAY #9043 /* ~Cernd? Where have I heard that name? Ah yes, the lout that left his wife to me. I was puzzled; his former friends call him many other things. Amusing, isn't it?~ */
  IF ~~ THEN EXIT
END

IF WEIGHT #3 ~Dead("Bassilus")~ THEN BEGIN 4 // from:
  SAY #11791 /* ~This is pointless. I must return to the task of escaping.~ */
  IF ~~ THEN EXIT
END
