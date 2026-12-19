// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : CHORE.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~CHORE~

IF ~True()
~ THEN BEGIN 0 // from:
  SAY #36567 /* ~I will get to the floors as soon as you will it, mistress. You're looking as lovely as the ages, mistress. How might I make your home more pleasant, mistress?~ */
  IF ~~ THEN REPLY #36570 /* ~Are you all right? You have mistaken me for your... ah... "mistress"?~ */ GOTO 1
  IF ~~ THEN REPLY #36571 /* ~Get away from me. I will not associate with mere servants.~ */ GOTO 1
  IF ~~ THEN REPLY #36572 /* ~What is this place? What is your role here?~ */ GOTO 1
END

IF ~~ THEN BEGIN 1 // from: 0.0 0.1 0.2
  SAY #36574 /* ~Will you have need of my tending this eve, mistress? I should retire early otherwise, mistress. Mister Cohn has kept me well busy, mistress.~ */
  IF ~~ THEN EXIT
END
