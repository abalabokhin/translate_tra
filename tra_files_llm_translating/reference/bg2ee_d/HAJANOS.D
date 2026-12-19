// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : HAJANOS.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~HAJANOS~

IF ~NumTimesTalkedTo(0)~ THEN BEGIN 0 // from:
  SAY #30746 /* ~Gotcha good!~ [IMOEN42] */
  IF ~~ THEN DO ~Enemy()~ EXIT
END

IF ~HP(Myself,1)~ THEN BEGIN 1 // from:
  SAY #30747 /* ~Next time...~ [IMOEN43] */
  IF ~~ THEN REPLY #30748 /* ~Gotta try something else.~ [IMOEN44] */ GOTO 2
  IF ~~ THEN REPLY #30749 /* ~Sorry, but I couldn't hold that last item. It's on the ground.~ [IMOEN45] */ GOTO 3
  IF ~~ THEN REPLY #30750 /* ~Easy as pie.~ [IMOEN46] */ GOTO 4
END

IF ~~ THEN BEGIN 2 // from: 1.0
  SAY #30751 /* ~Now you see me, now you don't.~ [IMOEN47] */
  IF ~~ THEN DO ~EscapeArea()~ EXIT
END

IF ~~ THEN BEGIN 3 // from: 1.1
  SAY #30752 /* ~Ugh! The magic fizzled. ~ [IMOEN48] */
  IF ~~ THEN DO ~EscapeAreaMove("ar0500",4398,1060,4)
ActionOverride("habrega",EscapeAreaMove("ar0500",4475,1037,5))~ EXIT
END

IF ~~ THEN BEGIN 4 // from: 1.2
  SAY #30753 /* ~Shh! It's set and ready to go.~ [IMOEN49] */
  IF ~~ THEN DO ~EscapeArea()~ EXIT
END
