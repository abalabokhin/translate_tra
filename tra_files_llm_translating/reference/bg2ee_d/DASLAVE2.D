// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : DASLAVE2.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~DASLAVE2~

IF ~RandomNum(3,1)~ THEN BEGIN 0 // from:
  SAY #56884 /* ~Ilmater, I pray to you... send mercy to your faithful servant... aid her and the poor souls that are with her. I beg of you...~ */
  IF ~~ THEN EXIT
END

IF ~RandomNum(3,2)~ THEN BEGIN 1 // from:
  SAY #56885 /* ~One day, there shall be a reckoning for your kind, drow. Your foul goddess shall not stand against the wrath of the good gods, I swear it.~ */
  IF ~~ THEN EXIT
END

IF ~RandomNum(3,3)~ THEN BEGIN 2 // from:
  SAY #56887 /* ~Ilmater, free your humble servant... free us from this dark, cold place...~ */
  IF ~~ THEN EXIT
END
