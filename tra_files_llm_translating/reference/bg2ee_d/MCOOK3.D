// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : MCOOK3.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~MCOOK3~

IF ~NumTimesTalkedTo(0)
~ THEN BEGIN 0 // from:
  SAY #7473 /* ~"I once knew a Red Mage of Thay
 Who dreamed of lichdom some day.
 He said he knew how to do it,
 But he still managed to screw it
 Up in the funniest way."~ [HAERDA55] */
  IF ~~ THEN EXIT
END

IF ~NumTimesTalkedTo(1)
~ THEN BEGIN 1 // from:
  SAY #7474 /* ~Ha ha ha... I see the soft spitfire does have a streak of wild child running through her. Keep living in your sanctified ignorance, Nalia. It is part of your charm.~ */
  IF ~~ THEN EXIT
END

IF ~StateCheck(Myself,STATE_CHARMED)
~ THEN BEGIN 2 // from:
  SAY #7475 /* ~Nothing in this world is more dangerous to me, Edwin, than your stupidity.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 3 // from:
  SAY #9185 /* ~Aerie~ */
  IF ~~ THEN EXIT
END
