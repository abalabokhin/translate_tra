// creator  : /tmp/.mount_NearInHPgIKG/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate - Enhanced Edition
// resource : LARRY.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : lang/en_US/dialogf.tlk

BEGIN ~LARRY~

IF ~  True()
~ THEN BEGIN 0 // from:
  SAY #18464 /* ~Привет. Я Ларри. Это мой брат Даррил, а это мой еще один брат Даррил. Мы очень рады познакомиться с тобой.~ */
  IF ~~ THEN REPLY #18469 /* ~С чего бы это ксварт, кобольд и таслой, шатающиеся в округе, называют себя Ларри, Даррил и Даррил?~ */ GOTO 1
  IF ~~ THEN REPLY #18472 /* ~Ларри, Даррил и Даррил?! Эй, а можно взять ваши автографы?~ */ GOTO 2
END

IF ~~ THEN BEGIN 1 // from: 0.0
  SAY #18474 /* ~Видишь, Даррил, я же говорил тебе, что это совсем не то поколение!~ */
  IF ~~ THEN DO ~ActionOverride("DARRYL2",EscapeArea())
ActionOverride("DARRYL",EscapeArea())
EscapeArea()
~ EXIT
END

IF ~~ THEN BEGIN 2 // from: 0.1
  SAY #18475 /* ~Эй, Даррил, иди быстрее, <HESHE> хочет, чтобы мы оставили для н<HISHER> элек-трон-ные автографы... *пишет каракулями*~ */
  IF ~~ THEN DO ~GiveItemCreate("SCRLAUTO",LastTalkedToBy,0,0,0)
ActionOverride("DARRYL2",EscapeArea())
ActionOverride("DARRYL",EscapeArea())
EscapeArea()
~ EXIT
END
