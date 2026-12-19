// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : SURREY.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~SURREY~

IF ~True()
~ THEN BEGIN 0 // from:
  SAY #18638 /* ~But I'm on good terms with Harpers, and I don't want that to change. Word's got around about what happened. Jaheira... it ain't true, is it?~ */
  IF ~~ THEN REPLY #18639 /* ~Not the way they tell it, Bernard. You know me, so trust in what I do.~ */ GOTO 1
  IF ~~ THEN REPLY #18640 /* ~Good enough fer me. Business as usual between you and me then.~ */ GOTO 2
END

IF ~~ THEN BEGIN 1 // from: 0.0
  SAY #18646 /* ~I cannot be caged. ~ [DPJON147] */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 2 // from: 0.1
  SAY #18654 /* ~This group is yours to reform as you see fit, though dropping me for another does not seem like the wisest choice. I will abide by your decision though.~ [JAHEIRE9] */
  IF ~~ THEN EXIT
END
