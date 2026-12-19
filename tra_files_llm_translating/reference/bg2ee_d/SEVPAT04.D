// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : SEVPAT04.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~SEVPAT04~

IF ~~ THEN BEGIN 0 // from:
  SAY #47431 /* ~Hah! *hic* That be a good jest, Mencar my friend! Hah!~ */
  IF ~~ THEN EXTERN ~SEVPAT03~ 0
END

IF ~~ THEN BEGIN 1 // from:
  SAY #47433 /* ~Amon! Ye tell yer stinkin', fart-smellin' imp to stop calling me Smelly! The name be Smaeluv Orcslicer! If he does say it again, I'll smash him into impish goo!~ */
  IF ~~ THEN EXTERN ~SEVPAT03~ 1
END

IF ~~ THEN BEGIN 2 // from:
  SAY #47436 /* ~Whaaat?! You DARE besmirch the honor of Smaeluv Orcslicer?! I will—!~ */
  IF ~~ THEN EXTERN ~SEVPAT01~ 1
END

IF ~~ THEN BEGIN 3 // from:
  SAY #47443 /* ~Hah! You is so funny, Mencar! Smaeluv laughs heartily at your insulting manner!~ */
  IF ~~ THEN EXTERN ~SEVPAT05~ 0
END

IF ~~ THEN BEGIN 4 // from:
  SAY #47452 /* ~Whaaat?! THIS be the Korgan you speak of, Mencar?! Smaeluv will ring down righteous blows upon this dwarf for his foulness!~ */
  IF ~~ THEN EXTERN ~SEVPAT03~ 2
END

IF ~~ THEN BEGIN 5 // from:
  SAY #47454 /* ~Amon! Ye tell yer stinkin', fart-smellin' imp to stop calling me Smelly! The name be Smaeluv Orcslicer! If he does say it again, I'll smash him into impish goo!~ */
  IF ~~ THEN EXTERN ~SEVPAT03~ 3
END

IF ~~ THEN BEGIN 6 // from:
  SAY #47456 /* ~You DARE besmirch the honor of Smaeluv Orcslicer, mage! Smaeluv will crush your—!~ */
  IF ~~ THEN EXTERN ~SEVPAT01~ 8
END

IF ~~ THEN BEGIN 7 // from:
  SAY #47477 /* ~Blast you, imp! I shall grind you into powder if you continue these taunts! And my name is Smelly—er, Smaeluv! Arrhhhh!~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 8 // from:
  SAY #47478 /* ~What?! What did you steal from Smaeluv, devilish imp?!~ */
  IF ~~ THEN EXTERN ~SEVPAT03~ 5
END

IF ~Global("tookBarisinsult","GLOBAL",1)~ THEN BEGIN 9 // from:
  SAY #47480 /* ~Begone! *hic* Smaeluv Orcslicer be gorging himself mightily on mead and ale and cannot be bothered by talk! *hic*~ */
  IF ~~ THEN EXIT
END
