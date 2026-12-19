// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : IRONM3.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~IRONM3~

IF ~NumTimesTalkedTo(0)
~ THEN BEGIN 0 // from:
  SAY #7658 /* ~Must I prove myself to you? Very well. Tell me your troubles and I will rescue you. ~ */
  IF ~~ THEN EXIT
END

IF ~NumTimesTalkedTo(1)
~ THEN BEGIN 1 // from:
  SAY #7659 /* ~And I am Lord Indifferent. I don't show reverence when insulted at a glance.~ */
  IF ~~ THEN EXIT
END

IF ~NumTimesTalkedTo(2)
~ THEN BEGIN 2 // from:
  SAY #7660 /* ~He is angry with me?~ */
  IF ~~ THEN EXIT
END

IF ~StateCheck(Myself,STATE_CHARMED)
~ THEN BEGIN 3 // from:
  SAY #7661 /* ~Yes, m'lord. Nothing has changed. When your sister... died, things became worse. ~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 4 // from:
  SAY #9209 /* ~Yoshimo! Please! "Jan Jansen's Flasher Master Bruiser Mate." They have a name!~ [JANJAN57] */
  IF ~~ THEN EXIT
END
