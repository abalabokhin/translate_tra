// creator  : /tmp/.mount_NearInHPgIKG/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate - Enhanced Edition
// resource : PROST8.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : lang/en_US/dialogf.tlk

BEGIN ~PROST8~

IF ~  NumberOfTimesTalkedTo(0)
~ THEN BEGIN 0 // from:
  SAY #8314 /* ~Прости, дорогуша, сейчас у меня нет времени на игры. Надо рассчитаться с боссом, иначе я лишусь своей приватной комнаты. Ну, само собой, лучше любая крыша над головой, чем вообще никакой. Но я ТАК люблю смотреть на звезды во время работы. Хотя всегда чем-то приходится жертвовать.~ */
  IF ~~ THEN EXIT
END

IF ~  NumberOfTimesTalkedTo(1)
~ THEN BEGIN 1 // from:
  SAY #8315 /* ~Убирайся, развратн<MANWOMAN>, мне нужно расплатиться с Дилларом. Отчисляем процент с прибыли за право пользования Нижним Погребом, как будто ты не в курсе.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 2 // from:
  SAY #8316 /* ~Вот почему мне кажется, что там, откуда ты родом, «кинуть палку» означает состязание по бросанию бревен в голову? Прочь с дороги, у меня очень жадный сутенер.~ */
  IF ~~ THEN EXIT
END

IF ~  StateCheck(Myself,STATE_CHARMED)
~ THEN BEGIN 3 // from:
  SAY #8317 /* ~Могу лишь посоветовать тебе, быть поосторожнее со Слитом и Кристин, любовь моя. Они чокнутые.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 4 // from:
  SAY #9098 /* ~Только подойди ко мне еще раз, и я подам твои потроха на блюде!~ */
  IF ~~ THEN EXIT
END
