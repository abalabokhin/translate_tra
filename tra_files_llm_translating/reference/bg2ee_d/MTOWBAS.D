// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : MTOWBAS.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~MTOWBAS~

IF ~RandomNum(4,1)
~ THEN BEGIN 0 // from:
  SAY #9767 /* ~Yeah, yeah, pretty goo... I mean... No! No, nothing like that here!~ */
  IF ~~ THEN EXIT
END

IF ~RandomNum(4,2)
~ THEN BEGIN 1 // from:
  SAY #9770 /* ~Oooh, this is getting complicated! I didn't do anything! Almost nothing! He would have killed me if I hadn't helped!~ */
  IF ~~ THEN EXIT
END

IF ~RandomNum(4,3)
~ THEN BEGIN 2 // from:
  SAY #9771 /* ~Uncle Lester~ */
  IF ~~ THEN EXIT
END

IF ~RandomNum(4,4)
~ THEN BEGIN 3 // from:
  SAY #9772 /* ~Tell me everything about the man that was buried alive!~ */
  IF ~~ THEN EXIT
END
