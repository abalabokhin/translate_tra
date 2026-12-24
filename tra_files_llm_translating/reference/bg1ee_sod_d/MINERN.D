// creator  : /tmp/.mount_NearInHPgIKG/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate - Enhanced Edition
// resource : MINERN.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : lang/en_US/dialogf.tlk

BEGIN ~MINERN~
//////////////////////////////////////////////////
// WARNING: this file contains non-trivial WEIGHTs
//////////////////////////////////////////////////

IF WEIGHT #9 /* Triggers after states #: 11 10 9 8 7 6 5 3 2 even though they appear after this state */
~  Global("SpokenToEmerson","GLOBAL",0)
NumberOfTimesTalkedTo(0)
~ THEN BEGIN 0 // from:
  SAY #759 /* ~Эй, ты, тебе здесь не место! Отправляйся к бригадиру, или я позову стражу!~ */
  IF ~~ THEN EXIT
END

IF WEIGHT #10 /* Triggers after states #: 11 10 9 8 7 6 5 3 2 even though they appear after this state */
~  Global("SpokenToEmerson","GLOBAL",0)
NumberOfTimesTalkedTo(1)
~ THEN BEGIN 1 // from:
  SAY #760 /* ~Если ты не получишь разрешение находиться здесь, придет стража, и твоя голова распрощается с твоей шеей!~ */
  IF ~~ THEN EXIT
END

IF WEIGHT #0 ~  RandomNum(8,1)
~ THEN BEGIN 2 // from:
  SAY #761 /* ~Оставь нас, у нас много работы.~ */
  IF ~~ THEN EXIT
END

IF WEIGHT #1 ~  StateCheck(Myself,STATE_CHARMED)
~ THEN BEGIN 3 // from:
  SAY #6307 /* ~Я всего лишь глупый шахтер. Я мало чего знаю, разве что про бесов с собачьими головами, из-за которых начались все эти проблемы на нижних уровнях.~ */
  IF ~~ THEN UNSOLVED_JOURNAL #27271 /* ~Исследование шахт Нашкеля
Поговаривают, что на нижних уровнях шахт Нашкеля обитают какие-то «бесы с собачьими головами».~ */ EXIT
  IF ~  GlobalGT("CHAPTER","GLOBAL",2)
~ THEN EXIT
END

IF ~~ THEN BEGIN 4 // from:
  SAY #9155 /* ~Отвали от меня!~ */
  IF ~~ THEN EXIT
END

IF WEIGHT #2 ~  RandomNum(8,2)
~ THEN BEGIN 5 // from:
  SAY #13923 /* ~ОХ! Во имя всех подземных богов, не надо меня так больше пугать! Уходи и дай нам вернуться к работе! Если я не выполню норму, меня отправят на нижние уровни. Последняя бригада потеряла там пятерых.~ */
  IF ~~ THEN UNSOLVED_JOURNAL #26886 /* ~Исследование шахт Нашкеля
Добыча руды в шахтах снизилась на порядок, всё из-за недостатка рабочих.~ */ EXIT
  IF ~  GlobalGT("CHAPTER","GLOBAL",2)
~ THEN EXIT
END

IF WEIGHT #3 ~  RandomNum(8,3)
~ THEN BEGIN 6 // from:
  SAY #13924 /* ~Я здесь надрываю спину, чтобы прокормить свою семью. Что тебе надо? Ищешь «приключений»? Ты найдешь их на нижних уровнях, если у тебя совсем нет мозгов. Мертвые бродят под землей.~ */
  IF ~~ THEN EXIT
END

IF WEIGHT #4 ~  RandomNum(8,4)
~ THEN BEGIN 7 // from:
  SAY #13925 /* ~Не мешай мне! Чем быстрее я выполню работу, тем скорее уберу свою задницу из этого гиблого места. Здесь конечно безопасно, но вот там, на нижних уровнях... даже руда начинает портиться. Это противоестественно.~ */
  IF ~~ THEN UNSOLVED_JOURNAL #27272 /* ~Исследование шахт Нашкеля
Руда с нижних уровней шахт Нашкеля приходит испорченной. Никто не знает, что является тому причиной.~ */ EXIT
  IF ~  GlobalGT("CHAPTER","GLOBAL",2)
~ THEN EXIT
END

IF WEIGHT #5 ~  RandomNum(8,5)
~ THEN BEGIN 8 // from:
  SAY #13926 /* ~У меня нет времени на болтовню. Нам приходится работать в две смены, но мы так и не можем добыть пригодную для использования руду. Шахтеры спускаются на нижние уровни только по принуждению, но даже руда, что приходит оттуда... испорчена.~ */
  IF ~~ THEN UNSOLVED_JOURNAL #27272 /* ~Исследование шахт Нашкеля
Руда с нижних уровней шахт Нашкеля приходит испорченной. Никто не знает, что является тому причиной.~ */ EXIT
  IF ~  GlobalGT("CHAPTER","GLOBAL",2)
~ THEN EXIT
END

IF WEIGHT #6 ~  RandomNum(8,6)
~ THEN BEGIN 9 // from:
  SAY #13927 /* ~Эмерсон говорит, что на нижних уровнях у нас возникли проблемы с какими-то собакоподобными существами, но я никогда не видел ни одной собаки с мечом! Клянусь, это правда, но меня заставляют молчать.~ */
  IF ~~ THEN UNSOLVED_JOURNAL #27273 /* ~Исследование шахт Нашкеля
Похоже, на нижних уровнях шахт обитают какие-то «собаки с мечами». Звучит очень знакомо.~ */ EXIT
  IF ~  GlobalGT("CHAPTER","GLOBAL",2)
~ THEN EXIT
END

IF WEIGHT #7 ~  RandomNum(8,7)
~ THEN BEGIN 10 // from:
  SAY #13928 /* ~Тебе действительно нужны все эти приключения, сражения и сокровища? Попробуй для разнообразия прожить честным трудом. Моя дочь сияет ярче любого драгоценного камня, который можно отобрать у тварей, живущих внизу. Когда-нибудь ты остепенишься. И тогда всё поймешь.~ */
  IF ~~ THEN EXIT
END

IF WEIGHT #8 ~  RandomNum(8,8)
~ THEN BEGIN 11 // from:
  SAY #13929 /* ~Я не против помахать киркой, будь в этом хоть какой-нибудь смысл, но вся руда, которую мы добываем, испорчена. Недавно были найдены следы и какой-то стеклянный пузырек, так что всё это не случайность. Хорошо бы воткнуть меч в того, кто стоит за этим.~ */
  IF ~~ THEN UNSOLVED_JOURNAL #27272 /* ~Исследование шахт Нашкеля
Руда с нижних уровней шахт Нашкеля приходит испорченной. Никто не знает, что является тому причиной.~ */ EXIT
  IF ~  GlobalGT("CHAPTER","GLOBAL",2)
~ THEN EXIT
END
