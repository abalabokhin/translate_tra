// creator  : /tmp/.mount_NearInHPgIKG/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate - Enhanced Edition
// resource : BART12.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : lang/en_US/dialogf.tlk

BEGIN ~BART12~

IF ~  RandomNum(3,1)
~ THEN BEGIN 0 // from:
  SAY #13996 /* ~Я содержу это заведение в чистоте. Не устраивай здесь бардак. Итак, ты хочешь чего-нибудь выпить?~ */
  IF ~~ THEN REPLY #15051 /* ~Да.~ */ DO ~StartStore("tav0721",LastTalkedToBy(Myself))
~ EXIT
  IF ~~ THEN REPLY #15052 /* ~Нет.~ */ EXIT
END

IF ~  RandomNum(3,2)
~ THEN BEGIN 1 // from:
  SAY #13997 /* ~Во Вратах Балдура ты сможешь найти любую отраву на свой вкус. Итак, ты хочешь чего-нибудь выпить?~ */
  IF ~~ THEN REPLY #15053 /* ~Да.~ */ DO ~StartStore("tav0721",LastTalkedToBy(Myself))
~ EXIT
  IF ~~ THEN REPLY #15054 /* ~Нет.~ */ EXIT
END

IF ~  RandomNum(3,3)
~ THEN BEGIN 2 // from:
  SAY #13998 /* ~Если у тебя жалобы по обслуживанию, там сзади есть стена, которая с радостью тебя выслушает. Итак, ты хочешь чего-нибудь выпить?~ */
  IF ~~ THEN REPLY #15055 /* ~Да.~ */ DO ~StartStore("tav0721",LastTalkedToBy(Myself))
~ EXIT
  IF ~~ THEN REPLY #15056 /* ~Нет.~ */ EXIT
END
