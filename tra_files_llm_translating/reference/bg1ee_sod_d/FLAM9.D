// creator  : /tmp/.mount_NearInHPgIKG/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate - Enhanced Edition
// resource : FLAM9.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : lang/en_US/dialogf.tlk

BEGIN ~FLAM9~

IF ~  NumberOfTimesTalkedTo(0)
~ THEN BEGIN 0 // from:
  SAY #7526 /* ~Кто ты, дьявол тебя побери, и что делаешь в моем кабинете?!~ */
  IF ~~ THEN REPLY #7530 /* ~Я ищу сокровища, как и полагается всем искателям приключений.~ */ DO ~Enemy()
~ GOTO 1
  IF ~~ THEN REPLY #7531 /* ~Я провожу инспекцию, ищу потенциальных шпионов во дворце.~ */ DO ~Enemy()
~ GOTO 2
  IF ~~ THEN REPLY #7532 /* ~Я из родни Великих Герцогов.~ */ DO ~Enemy()
~ GOTO 3
END

IF ~~ THEN BEGIN 1 // from: 0.0
  SAY #7527 /* ~Большего идиотизма я за весь год не слышал. Ты заявляешься не по адресу и сполна заплатишь за это.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 2 // from: 0.1
  SAY #7528 /* ~Хватит лгать! Меня предупредили бы о любых «инспекторах». Я отдаю приказы всем членам Пламенного Кулака, которые охраняют дворец.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 3 // from: 0.2
  SAY #7529 /* ~Ха-ха! Ну да, конечно.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 4 // from:
  SAY #9014 /* ~Тебе здесь не место!~ */
  IF ~~ THEN EXIT
END

IF ~  StateCheck(Myself,STATE_CHARMED)
~ THEN BEGIN 5 // from:
  SAY #9340 /* ~Я — гордый представитель Пламенного Кулака. Наша штаб-квартира находится во Вратах Балдура, хотя мы также действуем в Берегосте и на территории при гостинице «Дружеская рука». Мы весьма обеспокоены внезапной нехваткой железа. Многие полагают, что Амн замышляет войну против нашего великого города. Если это действительно так, даже не могу представить, как мы справимся без такого важного ресурса, как железо.~ */
  IF ~~ THEN EXIT
END
