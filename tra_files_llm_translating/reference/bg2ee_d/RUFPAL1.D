// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : RUFPAL1.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~RUFPAL1~

IF ~Global("PitFight","AR0406",0)
~ THEN BEGIN 0 // from:
  SAY #16402 /* ~You looks like a fancy one, at's what Amalas says, he does.~ */
  IF ~~ THEN EXIT
END

IF ~Dead("Amalas")
~ THEN BEGIN 1 // from:
  SAY #16403 /* ~Ye killed Amalas, you bastard!~ */
  IF ~~ THEN DO ~EscapeArea()~ EXIT
END

IF ~~ THEN BEGIN 2 // from:
  SAY #16406 /* ~Aye, come back when ye can face a real man, fancy <PRO_GIRLBOY>! Ha!~ */
  IF ~~ THEN EXTERN ~RUFPAL2~ 2
END

IF ~~ THEN BEGIN 3 // from:
  SAY #16408 /* ~Imagine 'at! Looks like <HESHE> wants t' challenge the mighty Amalas!~ */
  IF ~~ THEN EXTERN ~RUFPAL2~ 3
END

IF ~~ THEN BEGIN 4 // from:
  SAY #16411 /* ~Ha ha ha!~ */
  IF ~~ THEN EXTERN ~RUFPAL2~ 4
END

IF ~~ THEN BEGIN 5 // from:
  SAY #16414 /* ~No one said <HESHE> was smart, aye? Ha!~ */
  IF ~~ THEN EXTERN ~RUFPAL2~ 5
END
