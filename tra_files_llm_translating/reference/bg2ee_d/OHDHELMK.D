// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : OHDHELMK.DLG
// source   : data/ee.bif
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~OHDHELMK~

IF ~  RandomNum(10,1)
~ THEN BEGIN 0 // from:
  SAY #99914 /* ~What're you looking at?~ */
  IF ~~ THEN EXIT
END

IF ~  RandomNum(10,2)
~ THEN BEGIN 1 // from:
  SAY #99915 /* ~Be about your business.~ */
  IF ~~ THEN EXIT
END

IF ~  RandomNum(10,3)
~ THEN BEGIN 2 // from:
  SAY #99916 /* ~Helm help me, this job is dull.~ */
  IF ~~ THEN EXIT
END

IF ~  RandomNum(10,4)
~ THEN BEGIN 3 // from:
  SAY #99917 /* ~ 'Tis a beautiful day, is it not? No, don't spoil it by talking, please.~ */
  IF ~~ THEN EXIT
END

IF ~  RandomNum(10,5)
~ THEN BEGIN 4 // from:
  SAY #99918 /* ~If I ever see that bloody dwarf again, I'll skin the little tosser alive—what? What're you looking at? Go, get out of here. Go!~ */
  IF ~~ THEN EXIT
END

IF ~  RandomNum(10,6)
~ THEN BEGIN 5 // from:
  SAY #99919 /* ~May Helm protect you, traveler.~ */
  IF ~~ THEN EXIT
END

IF ~  RandomNum(10,7)
~ THEN BEGIN 6 // from:
  SAY #99920 /* ~Helm's servants are ever vigilant. You see anything suspicious, you let me know, all right?~ */
  IF ~~ THEN EXIT
END

IF ~  RandomNum(10,8)
~ THEN BEGIN 7 // from:
  SAY #99921 /* ~Patience, strength, and above all, vigilance.~ */
  IF ~~ THEN EXIT
END

IF ~  RandomNum(10,9)
~ THEN BEGIN 8 // from:
  SAY #99922 /* ~I don't like the look of you, stranger. Watch yourself.~ */
  IF ~~ THEN EXIT
END

IF ~  True()
~ THEN BEGIN 9 // from:
  SAY #28164 /* ~He also serves, who stands, waits, and watches carefully.~ */
  IF ~~ THEN EXIT
END
