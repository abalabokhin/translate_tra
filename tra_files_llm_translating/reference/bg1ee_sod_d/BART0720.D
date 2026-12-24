// creator  : /tmp/.mount_NearInHPgIKG/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate - Enhanced Edition
// resource : BART0720.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : lang/en_US/dialogf.tlk

BEGIN ~BART0720~

IF ~  RandomNum(3,1)
~ THEN BEGIN 0 // from:
  SAY #13993 /* ~Следи за своими манерами при общении с посетителями. Все приходят сюда, чтобы расслабиться. Итак, ты хочешь чего-нибудь выпить?~ */
  IF ~~ THEN REPLY #15045 /* ~Да.~ */ DO ~StartStore("tav0720",LastTalkedToBy(Myself))
~ EXIT
  IF ~~ THEN REPLY #15046 /* ~Нет.~ */ EXIT
END

IF ~  RandomNum(3,2)
~ THEN BEGIN 1 // from:
  SAY #13994 /* ~Будь осмотрительнее, не пей много. Ты же не хочешь ковылять по Вратам Балдура, ничего не соображая. Итак, ты хочешь чего-нибудь выпить?~ */
  IF ~~ THEN REPLY #15047 /* ~Да.~ */ DO ~StartStore("tav0720",LastTalkedToBy(Myself))
~ EXIT
  IF ~~ THEN REPLY #15048 /* ~Нет.~ */ EXIT
END

IF ~  RandomNum(3,3)
~ THEN BEGIN 2 // from:
  SAY #13995 /* ~Пока ты в состоянии покупать, тебе здесь рады. Итак, ты хочешь чего-нибудь выпить?~ */
  IF ~~ THEN REPLY #15049 /* ~Да.~ */ DO ~StartStore("tav0720",LastTalkedToBy(Myself))
~ EXIT
  IF ~~ THEN REPLY #15050 /* ~Нет.~ */ EXIT
END
