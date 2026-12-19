// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : MTOB3.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~MTOB3~

IF ~NumTimesTalkedTo(0)
~ THEN BEGIN 0 // from:
  SAY #7512 /* ~What? Where did that emerge from, spellbinder? What have I done to you?~ [AERIE67] */
  IF ~~ THEN EXIT
END

IF ~NumTimesTalkedTo(1)
~ THEN BEGIN 1 // from:
  SAY #7513 /* ~So tell me, Korgan, what think you of conflict and adversity? It seems this party is long on squawk and short on character.~ [EDWIN63] */
  IF ~~ THEN EXIT
END

IF ~StateCheck(Myself,STATE_CHARMED)
~ THEN BEGIN 2 // from:
  SAY #7514 /* ~How true, how true. As a gallant warrior-born, I correctly assumed you to be a student of warfare as well as a master of battle.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 3 // from:
  SAY #9179 /* ~A rather bold conjecture, don't you think, Korgan?~ [EDWIN49] */
  IF ~~ THEN EXIT
END
