// creator  : /tmp/.mount_NearInHPgIKG/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate - Enhanced Edition
// resource : SHARTJ.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : lang/en_US/dialogf.tlk

BEGIN ~SHARTJ~

IF ~~ THEN BEGIN 0 // from:
  SAY #16778 /* ~Зачем ты это делаешь, Анджело?~ */
  IF ~~ THEN EXTERN ~ANGELO~ 5
END

IF ~~ THEN BEGIN 1 // from:
  SAY #16779 /* ~С тобой говорит твоя дочь, Анджело, или ты уже забыл об этом?~ */
  IF ~~ THEN EXTERN ~ANGELO~ 6
END

IF ~  HappinessLT(Myself,-290)
~ THEN BEGIN 2 // from:
  SAY #16780 /* ~Ах, наконец-то я свободна от этого адского обязательства! Клянусь всеми богами в миллионе пантеонов, больше НИКОГДА в жизни не проиграю поединок ни одному мужеподобному отморозку.~ */
  IF ~~ THEN DO ~LeaveParty()
EscapeArea()
~ EXIT
END

IF ~  False()
~ THEN BEGIN 3 // from:
  SAY #16781 /* ~Проклятье, проигрываешь один неплохой поединок какой-то тупоголовой деревенщине, а потом так тяжело расставаться. Не хочу этого говорить, но тебе удалось заслужить мое уважение.~ */
  IF ~~ THEN DO ~LeaveParty()
SetDialogue("SharTP")
~ EXIT
END

IF ~  Global("DORN_SHARTEEL_FIGHT","GLOBAL",1)
InParty("DORN")
~ THEN BEGIN 4 // from:
  SAY #28345 /* ~Ты! Высокий, темноволосый, слабоумный! Сразись со мной! Мне уже надоело тебя лицезреть!~ */
  IF ~~ THEN EXTERN ~DORNJ~ 74
END

IF ~~ THEN BEGIN 5 // from:
  SAY #28346 /* ~Ты трус или мужик? Давай, вытаскивай оружие!~ */
  IF ~~ THEN DO ~SetGlobal("DORN_SHARTEEL_FIGHT","GLOBAL",2)
ActionOverride("DORN",MakeUnselectable(1000))
MakeUnselectable(1000)
~ EXIT
END

IF ~  Global("DORN_SHARTEEL_FIGHT","GLOBAL",4)
~ THEN BEGIN 6 // from:
  SAY #28347 /* ~Тьфу! Чистая случайность, но я признаю твою победу.~ */
  IF ~~ THEN DO ~SetGlobal("DORN_SHARTEEL_FIGHT","GLOBAL",5)
ActionOverride("DORN",ClearActions("DORN"))
ClearActions(Myself)
~ EXIT
END

IF ~  Global("DORN_SHARTEEL_FIGHT","GLOBAL",3)
~ THEN BEGIN 7 // from:
  SAY #28348 /* ~Ха-ха-ха! Неважно себя чувствуешь, черный страж? Со всей своей силой ты не более чем ребенок с ножом для масла.~ */
  IF ~~ THEN EXTERN ~DORNJ~ 76
END

IF ~~ THEN BEGIN 8 // from:
  SAY #30413 /* ~Перейдешь мне дорогу, самец, и я переломлю тебя через колено.~ */
  IF ~~ THEN EXTERN ~DORNJ~ 109
END

IF ~~ THEN BEGIN 9 // from:
  SAY #30560 /* ~Я скорее отдубасила бы мужика, чем сплетничала...~ */
  IF ~~ THEN EXTERN ~DORNJ~ 160
END

IF ~~ THEN BEGIN 10 // from:
  SAY #30413 /* ~Перейдешь мне дорогу, самец, и я переломлю тебя через колено.~ */
  IF ~~ THEN EXTERN ~DORNJ~ 200
END

IF ~~ THEN BEGIN 11 // from:
  SAY #30560 /* ~Я скорее отдубасила бы мужика, чем сплетничала...~ */
  IF ~~ THEN EXTERN ~DORNJ~ 251
END
