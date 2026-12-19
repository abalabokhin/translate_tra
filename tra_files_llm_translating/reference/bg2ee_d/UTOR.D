// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : UTOR.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~UTOR~

IF ~~ THEN BEGIN 0 // from:
  SAY #3242 /* ~There is no sorrow if I fall in battle. I am glad to be alive, but if my sacrifice inspires others, then it is worth my passing. I have no doubt that your rage over a lost friend inspires you onward, does it not?~ [KELDOR75] */
  IF ~~ THEN REPLY #3243 /* ~I do not like to think of those I have lost as gone. I may not speak of them much, but they are in each swing of my sword as I avenge them!~ */ GOTO 1
  IF ~~ THEN REPLY #3244 /* ~As it should be. If I can contribute to that, then all is not lost when I am.~ */ GOTO 2
  IF ~~ THEN REPLY #3245 /* ~you~ */ GOTO 3
END

IF ~~ THEN BEGIN 1 // from: 0.0 2.2
  SAY #3246 /* ~Flame of the North +2~ */
  IF ~~ THEN REPLY #3252 /* ~And Boo would have it no other way! Minsc lives. Beware evil!~ */ GOTO 3
  IF ~~ THEN REPLY #3253 /* ~Cernd, you are akin to nature as I am. Why did you not take up the blade to fight? I do not think I would have the patience you do in battle.~ [MINSC67] */ GOTO 2
END

IF ~~ THEN BEGIN 2 // from: 0.1 1.1
  SAY #3247 /* ~Ah! Minsc... *pant* Minsc breathes! Boo! Where is Boo? Oh, there you are. You did not leave me. A miracle is this!~ [MINSC63] */
  IF ~~ THEN REPLY #3249 /* ~That it is, Minsc. Do not waste it, for life anew is not a right, but a privilege granted. I need not tell you to rededicate your life to fighting the good fight. I imagine there is little else you would choose to do.~ [KELDOR76] */ GOTO 3
  IF ~~ THEN REPLY #3250 /* ~Two-handed Sword +2~ */ GOTO 3
  IF ~~ THEN REPLY #3251 /* ~Oh... it—it's so hard to describe. It's the ultimate freedom, to soar above the clouds and become part of the wind itself.~ */ GOTO 1
END

IF ~~ THEN BEGIN 3 // from: 0.2 1.0 2.0 2.1
  SAY #3248 /* ~If you're going to whine, do it somewhere else.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 4 // from:
  SAY #8738 /* ~I did not say I did nae remember you. I said that I did not know you, and of that I am sure. The Cernd I knew was killed years ago, and yer foul apparition took his place.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 5 // from:
  SAY #8739 /* ~I... I don't know why you say that, but I assure you it is I. Like the hare changes coats to suit the season, I am different but the same. You must see th...~ */
  IF ~~ THEN EXIT
END
