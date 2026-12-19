// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : SAILJOS.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~SAILJOS~

IF ~NumTimesTalkedTo(0)
~ THEN BEGIN 0 // from:
  SAY #19629 /* ~Hey! Aren't you th' one that's fixed the circus? Wow...~ */
  IF ~~ THEN EXIT
END

IF ~NumTimesTalkedTo(1)
~ THEN BEGIN 1 // from:
  SAY #19630 /* ~The circus is all better now, so I can go. I wanna see the tiger!~ */
  IF ~~ THEN EXIT
END

IF ~NumTimesTalkedTo(2)
~ THEN BEGIN 2 // from:
  SAY #19631 /* ~I just wanted to thank you, citizen, for doing such a fine job. You've saved us more than a little trouble with that gnome. The city thanks you, truly.~ */
  IF ~~ THEN EXIT
END

IF ~NumTimesTalkedTo(3)
~ THEN BEGIN 3 // from:
  SAY #19632 /* ~I owes you me thanks, me <LADYLORD>! Now me kiddies can go to the circus if they be wantin' to!~ */
  IF ~~ THEN EXIT
END

IF ~True()

~ THEN BEGIN 4 // from:
  SAY #19633 /* ~In the end, ye have gone against thine own fellows guided by your heart; ye have seen <CHARNAME>'s actions and served with <PRO_HIMHER> through battle and peace.~ */
  IF ~~ THEN DO ~EscapeArea()
~ EXIT
END
