// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : OHDKRYLL.DLG
// source   : data/25Dialog.bif
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~OHDKRYLL~

IF ~~ THEN BEGIN 0 // from:
  SAY #99056 /* ~You did kill me, Dorn. Even now my soul writhes in torment, but not that of the Hells—no. We meant something to one another once.~ */
  IF ~~ THEN EXTERN ~DORN25J~ 63
END

IF ~~ THEN BEGIN 1 // from:
  SAY #99057 /* ~You would have done the same. I tried to convince Simmeon otherwise, my love, but—~ */
  IF ~~ THEN EXTERN ~DORN25J~ 64
END

IF ~~ THEN BEGIN 2 // from:
  SAY #99058 /* ~What, my love? Does it bother you that you threw the only person who saw past your tusks to Ur-Gothoz's embrace? ~ */
  IF ~~ THEN EXTERN ~DORN25J~ 65
END

IF ~~ THEN BEGIN 3 // from:
  SAY #99059 /* ~We were partners, perfect for one another, and you attacked me without giving me a chance to explain.~ */
  IF ~~ THEN GOTO 4
END

IF ~~ THEN BEGIN 4 // from: 3.0
  SAY #99060 /* ~Simmeon betrayed us all. Did you know that I argued against him? I tried every trick I knew. I had no choice.~ */
  IF ~~ THEN GOTO 5
END

IF ~~ THEN BEGIN 5 // from: 4.0
  SAY #99061 /* ~You had a choice. And you chose to kill the only person who has ever loved you.~ */
  IF ~~ THEN EXTERN ~DORN25J~ 66
END
