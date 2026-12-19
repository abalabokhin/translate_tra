// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : BOYBE2.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~BOYBE2~

IF ~NumTimesTalkedTo(0)
~ THEN BEGIN 0 // from:
  SAY #8198 /* ~Look, it matters not. I've no patience for your complaining today. Silence yourself and fall back into line.~ */
  IF ~~ THEN EXIT
END

IF ~NumTimesTalkedTo(1)
~ THEN BEGIN 1 // from:
  SAY #8200 /* ~In short, I've bettered myself in every way so that I might someday be Judged worthy of knighthood. ~ */
  IF ~~ THEN EXIT
END

IF ~StateCheck(Myself,STATE_CHARMED)
~ THEN BEGIN 2 // from:
  SAY #8201 /* ~As you will. I will remain here for now. Such beauty...~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 3 // from:
  SAY #8948 /* ~Dead? But... Igarol... Fennecia, what happened? Tell me.~ */
  IF ~~ THEN EXIT
END
