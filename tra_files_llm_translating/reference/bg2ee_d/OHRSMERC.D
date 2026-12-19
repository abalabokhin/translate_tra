// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : OHRSMERC.DLG
// source   : data/Rasaad.bif
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~OHRSMERC~

IF ~  RandomNum(7,1)
~ THEN BEGIN 0 // from:
  SAY #94827 /* ~What're you lookin' at, eh?~ */
  IF ~~ THEN EXIT
END

IF ~  RandomNum(7,2)
~ THEN BEGIN 1 // from:
  SAY #94828 /* ~Keep sharp, those short little buggers'll are just itching to try somethin'.~ */
  IF ~~ THEN EXIT
END

IF ~  RandomNum(7,3)
~ THEN BEGIN 2 // from:
  SAY #94829 /* ~Stinks 'round here.~ */
  IF ~~ THEN EXIT
END

IF ~  RandomNum(7,4)
~ THEN BEGIN 3 // from:
  SAY #94830 /* ~Can't get a decent meal outta these damn dwarven cooks.~ */
  IF ~~ THEN EXIT
END

IF ~  RandomNum(7,5)
~ THEN BEGIN 4 // from:
  SAY #94831 /* ~You need somethin' to do?~ */
  IF ~~ THEN EXIT
END

IF ~  RandomNum(7,6)
~ THEN BEGIN 5 // from:
  SAY #94832 /* ~Pull me finger. Haw!~ */
  IF ~~ THEN EXIT
END

IF ~  RandomNum(7,7)
~ THEN BEGIN 6 // from:
  SAY #94833 /* ~Tired of gettin' shuffled around, I want me own command!~ */
  IF ~~ THEN EXIT
END
