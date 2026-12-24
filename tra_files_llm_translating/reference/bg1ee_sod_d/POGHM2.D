// creator  : /tmp/.mount_NearInHPgIKG/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate - Enhanced Edition
// resource : POGHM2.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : lang/en_US/dialogf.tlk

BEGIN ~POGHM2~
//////////////////////////////////////////////////
// WARNING: this file contains non-trivial WEIGHTs
//////////////////////////////////////////////////

IF WEIGHT #5 /* Triggers after states #: 6 5 4 3 1 even though they appear after this state */
~  RandomNum(5,5)
~ THEN BEGIN 0 // from:
  SAY #90 /* ~Отправляйся к Гориону и слушай внимательно, ибо жизнь без знания — лишь тень смерти.~ */
  IF ~~ THEN EXIT
END

IF WEIGHT #0 ~  StateCheck(Myself,STATE_CHARMED)
~ THEN BEGIN 1 // from:
  SAY #6360 /* ~Хочешь, я прочитаю тебе проповедь о мудрости Огмы, <BROTHERSISTER>? Нет? Что ж, может быть, в другой раз.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 2 // from:
  SAY #9111 /* ~Будет мудро с твоей стороны удалиться. Немедленно.~ */
  IF ~~ THEN EXIT
END

IF WEIGHT #1 ~  RandomNum(5,1)
~ THEN BEGIN 3 // from:
  SAY #15958 /* ~Странствующий торговец из Берегоста проходил здесь на прошлой неделе и продал мне кольчужную рубаху. Всего за час тренировок она превратилась в груду железа, как будто сам металл был испорчен. Странное дело, поскольку я сомневаюсь, что навыки кузнецов Берегоста могли так резко ухудшиться.~ */
  IF ~~ THEN EXIT
END

IF WEIGHT #2 ~  RandomNum(5,2)
~ THEN BEGIN 4 // from:
  SAY #15959 /* ~Похоже, цены растут по всей стране. Запасы железа сокращаются, а ведь почти все отрасли производства, так или иначе, зависят от него.~ */
  IF ~~ THEN EXIT
END

IF WEIGHT #3 ~  RandomNum(5,3)
~ THEN BEGIN 5 // from:
  SAY #15960 /* ~Кажется странным, чтобы такой широко распространенный материал, как железо, стал в дефиците. Должно быть, что-то очень неладное происходит в шахтах Нашкеля.~ */
  IF ~~ THEN EXIT
END

IF WEIGHT #4 ~  RandomNum(5,4)
~ THEN BEGIN 6 // from:
  SAY #15951 /* ~Здесь, в Кендлкипе, мы в значительной степени изолированы от окружающего мира и это не случайно, но мы тоже пострадаем, если весь регион будет испытывать нехватку железа.~ */
  IF ~~ THEN EXIT
END
