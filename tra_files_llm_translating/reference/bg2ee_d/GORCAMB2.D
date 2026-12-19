// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : GORCAMB2.DLG
// source   : data/25Dialog.bif
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~GORCAMB2~

IF ~RandomNum(5,1)~ THEN BEGIN 0 // from:
  SAY #67266 /* ~We are tieflings... planars with fiendish ancestry, if you've never met such before. We exist to serve Aesgareth.~ */
  IF ~~ THEN EXIT
END

IF ~RandomNum(5,2)~ THEN BEGIN 1 // from:
  SAY #67267 /* ~Shut your bone-box, berk. Speak to the cambion if you wish anything.~ */
  IF ~~ THEN EXIT
END

IF ~RandomNum(5,3)~ THEN BEGIN 2 // from:
  SAY #67268 /* ~Aesgareth is a cambion... a half-fiend... who is our lord and master. Not a bad sort, really, though truth be told, he'll do anything for a good gamble.~ */
  IF ~~ THEN EXIT
END

IF ~RandomNum(5,4)~ THEN BEGIN 3 // from:
  SAY #67269 /* ~I just want out of here. Heard nothin' good about the Prime.~ */
  IF ~~ THEN EXIT
END

IF ~RandomNum(5,5)~ THEN BEGIN 4 // from:
  SAY #67270 /* ~Mind yer own, clueless.~ */
  IF ~~ THEN EXIT
END
