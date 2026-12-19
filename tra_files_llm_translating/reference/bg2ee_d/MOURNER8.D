// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : MOURNER8.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~MOURNER8~

IF ~RandomNum(5,1)~ THEN BEGIN 0 // from:
  SAY #31437 /* ~I am mourning the loss of my fellow adventurers... it was a long and hard week to drag their bloody bodies back to the city.~ */
  IF ~~ THEN EXIT
END

IF ~RandomNum(5,2)~ THEN BEGIN 1 // from:
  SAY #31439 /* ~Stand away, fool... I am a warrior born, and I mourn my fallen. I shall not be disturbed.~ */
  IF ~~ THEN EXIT
END

IF ~RandomNum(5,3)~ THEN BEGIN 2 // from:
  SAY #31441 /* ~You are an adventurer too? Hopefully, your lot is not as poor as those of my companions now buried here.~ */
  IF ~~ THEN EXIT
END

IF ~RandomNum(5,4)~ THEN BEGIN 3 // from:
  SAY #31443 /* ~Leave me be... go find my ubiquitous halfling companion if you wish to chat merrily with someone.~ */
  IF ~~ THEN EXIT
END

IF ~RandomNum(5,5)~ THEN BEGIN 4 // from:
  SAY #31445 /* ~They were good friends... and mighty fighters. I shall miss them.~ */
  IF ~~ THEN EXIT
END
