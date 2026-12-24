// creator  : /tmp/.mount_NearInHPgIKG/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate - Enhanced Edition
// resource : BDCULT.DLG
// source   : sod-dlc/Dialog.bif
// dialog   : lang/en_US/dialog.tlk
// dialogF  : lang/en_US/dialogf.tlk

BEGIN ~BDCULT~

IF ~  Global("bd_cultists_talked","bd7230",0)
~ THEN BEGIN 0 // from:
  SAY #67190 /* ~Тебе нельзя здесь находиться!~ */
  IF ~  CheckStatLT(Player1,16,CHR)
~ THEN REPLY #67191 /* ~Прости, это мой первый день. У меня ещё нет одежды.~ */ DO ~SetGlobal("bd_cultists_talked","bd7230",1)
~ GOTO 2
  IF ~  CheckStatGT(Player1,15,CHR)
~ THEN REPLY #67191 /* ~Прости, это мой первый день. У меня ещё нет одежды.~ */ DO ~SetGlobal("bd_cultists_talked","bd7230",1)
~ GOTO 1
  IF ~~ THEN REPLY #67192 /* ~Я отстал от экскурсии.~ */ DO ~SetGlobal("bd_cultists_talked","bd7230",1)
~ GOTO 3
  IF ~~ THEN REPLY #67193 /* ~Ты абсолютно прав. Хорошая работа. А теперь УМРИ.~ */ DO ~SetGlobal("bd_cultists_talked","bd7230",1)
~ GOTO 3
END

IF ~~ THEN BEGIN 1 // from: 0.1
  SAY #67194 /* ~Ты должно быть новичок в поклонении Принцу Лжи. Мы опытны, а ты должен делать все, что мы говорим. Это означает, не прерывай наши разговоры! Убирайся с глаз долой.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 2 // from: 0.0
  SAY #67195 /* ~Это лучшее, что ты можешь сделать? Будем надеяться, что ты лучший боец, чем лжец.~ */
  IF ~~ THEN DO ~Enemy()
Shout(ASSIST)
~ EXIT
END

IF ~~ THEN BEGIN 3 // from: 0.2 0.3
  SAY #67196 /* ~Безумный Бог смеется над твоими ничтожными усилиями. Твоя смерть понравится ему!~ */
  IF ~~ THEN DO ~Enemy()
Shout(ASSIST)
~ EXIT
END

IF ~  RandomNum(3,1)
~ THEN BEGIN 4 // from:
  SAY #64168 /* ~Верховная жрица не выходила уже несколько дней. Что она делает в ритуальной комнате?~ */
  IF ~~ THEN EXIT
END

IF ~  RandomNum(3,2)
~ THEN BEGIN 5 // from:
  SAY #64169 /* ~Что-то странное происходит с верховной жрицей. Я слышу... тревожные звуки ночью.~ */
  IF ~~ THEN EXIT
END

IF ~  RandomNum(3,3)
~ THEN BEGIN 6 // from:
  SAY #67197 /* ~Перестань надоедать мне, или я вырежу твой язык, пока ты спишь!~ */
  IF ~~ THEN EXIT
END
