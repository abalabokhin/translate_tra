// creator  : /tmp/.mount_NearInHPgIKG/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate - Enhanced Edition
// resource : HANNAH.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : lang/en_US/dialogf.tlk

BEGIN ~HANNAH~

IF ~  True()
~ THEN BEGIN 0 // from:
  SAY #18855 /* ~Должен быть закон, запрещающий таким развратным старикам, как этот Рагефаст, разгуливать по улицам!~ */
  IF ~~ THEN REPLY #18856 /* ~Эй, успокойся. Развратным, как кто?~ */ GOTO 1
  IF ~~ THEN REPLY #18857 /* ~Почему у меня такое чувство, что лучше в это не вмешиваться?~ */ GOTO 4
END

IF ~~ THEN BEGIN 1 // from: 0.0
  SAY #18858 /* ~Рагефаст! О, я вся прямо закипаю из-за него! Он маг, упивающийся своим могуществом, и чем же он занимается? Заполучает свою собственную нимфу и делает ее рабыней в своем жилище! Все мужчины — бессердечные животные, я лично хотела бы, чтобы мир избавился от них.~ */
  IF ~~ THEN REPLY #18859 /* ~Если бы мир избавился от мужчин, как бы мы продолжали свой род?~ */ GOTO 2
  IF ~~ THEN REPLY #18860 /* ~Какой ужас! Я немедленно разыщу его и разберусь с этим!~ */ GOTO 3
END

IF ~~ THEN BEGIN 2 // from: 1.0
  SAY #18861 /* ~Поверь, мы сумели бы обойтись... Ох, я больше не в настроении разговаривать!~ */
  IF ~~ THEN DO ~EscapeArea()
~ EXIT
END

IF ~~ THEN BEGIN 3 // from: 1.1
  SAY #18862 /* ~Прекрасно. Как хорошо, что в этом мире еще сохранилась честь. Его дом находится в северо-западной части города. Желаю тебе удачи и всей моей ярости в этом деле.~ */
  IF ~  Global("HelpRamazith","GLOBAL",0)
!Dead("Abela")
GlobalLT("AbelaNotExists","GLOBAL",1)
~ THEN DO ~EscapeArea()
~ UNSOLVED_JOURNAL #26808 /* ~Плененная нимфа
Женщина леди Ханна сообщила мне, что маг Рагефаст поработил нимфу и держит ее в своем жилище в северо-западной части города. Я найду его и послушаю, что он сможет сказать в свое оправдание, но в подобной ситуации я не стану просто так верить ему на слово!~ */ EXIT
  IF ~  Global("AbelaNotExists","GLOBAL",1)
~ THEN DO ~EscapeArea()
~ EXIT
  IF ~  Dead("Abela")
~ THEN DO ~EscapeArea()
~ EXIT
  IF ~  GlobalGT("HelpRamazith","GLOBAL",0)
~ THEN DO ~EscapeArea()
~ EXIT
END

IF ~~ THEN BEGIN 4 // from: 0.1
  SAY #18863 /* ~Конечно, лучше отвернуться и не обращать внимания! Вот из-за таких, как ты, и происходят подобные вещи! Проклятье! Меня что, весь мир взбесить должен?!~ */
  IF ~~ THEN DO ~EscapeArea()
~ EXIT
END
