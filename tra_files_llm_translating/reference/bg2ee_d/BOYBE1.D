// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : BOYBE1.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~BOYBE1~

IF ~NumTimesTalkedTo(0)
ReactionGT(LastTalkedToBy(),HOSTILE_UPPER)
~ THEN BEGIN 0 // from:
  SAY #8189 /* ~Becoming a knight seems quite important to you.~ */
  IF ~~ THEN EXIT
END

IF ~NumTimesTalkedTo(0)
ReactionLT(LastTalkedToBy(),NEUTRAL_LOWER)
~ THEN BEGIN 1 // from:
  SAY #8190 /* ~Are you calling me weak-willed?~ */
  IF ~~ THEN EXIT
END

IF ~StateCheck(Myself,STATE_CHARMED)
~ THEN BEGIN 2 // from:
  SAY #8191 /* ~Look, it matters not. I've no patience for your complaining today. Silence yourself and fall back into line.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 3 // from:
  SAY #8947 /* ~Fennecia? Please, I have come to speak with Galia. Is she here? Our old home is deserted.~ */
  IF ~~ THEN EXIT
END
