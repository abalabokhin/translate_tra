// creator  : /tmp/.mount_NearInHPgIKG/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate - Enhanced Edition
// resource : BART0133.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : lang/en_US/dialogf.tlk

BEGIN ~BART0133~

IF ~  True()
~ THEN BEGIN 0 // from:
  SAY #15365 /* ~Я не упускаю новых клиентов, особенно когда дела идут настолько туго. Если тебе что-нибудь нужно, не стесняйся, спрашивай.~ */
  IF ~~ THEN REPLY #15366 /* ~Мне пришлось проделать долгий путь, чтобы добраться сюда. У тебя есть что-нибудь для поднятия настроения?~ */ DO ~StartStore("tav0133",LastTalkedToBy(Myself))
~ EXIT
  IF ~~ THEN REPLY #15367 /* ~Сейчас мне ничего не нужно, но спасибо за предложение.~ */ EXIT
END
