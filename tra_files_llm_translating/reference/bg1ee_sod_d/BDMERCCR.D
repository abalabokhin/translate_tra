// creator  : /tmp/.mount_NearInHPgIKG/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate - Enhanced Edition
// resource : BDMERCCR.DLG
// source   : sod-dlc/Dialog.bif
// dialog   : lang/en_US/dialog.tlk
// dialogF  : lang/en_US/dialogf.tlk

BEGIN ~BDMERCCR~

IF ~  GlobalLT("bd_mdd276baa","bd2000",2)
~ THEN BEGIN 0 // from:
  SAY #42635 /* ~Я знаю кто ты. Я шахтер из Нашкеля. Я никогда не забуду твоих деяний для нашего города. Если бы не ты, моя семья и я, возможно, погибли бы от голода.~ */
  IF ~~ THEN REPLY #42636 /* ~Рад<PRO_HIMHER> был<PRO_HIMHER> вам помочь.~ */ GOTO 1
  IF ~~ THEN REPLY #42637 /* ~Ты узнал меня?~ */ GOTO 1
  IF ~~ THEN REPLY #42638 /* ~Мои действия были не ради тебя.~ */ GOTO 1
END

IF ~~ THEN BEGIN 1 // from: 0.0 0.1 0.2
  SAY #42639 /* ~Что бы ни случилось, я бы узнал тебя где угодно. Даже не смотря на то, что я слышал, не все в лагере ищут тебя. У них есть только грубое описание твоей личности. Тем не менее, я не скажу ни слова командирам. Считай это благодарностью за твои деяния в Нашкеле.~ */
  IF ~~ THEN DO ~SetGlobal("bd_mdd276baa","bd2000",2)
~ GOTO 4
  IF ~  Global("bd_mdd276baa","bd2000",0)
~ THEN DO ~SetGlobal("bd_mdd276baa","bd2000",2)
~ GOTO 2
END

IF ~~ THEN BEGIN 2 // from: 1.1
  SAY #42640 /* ~Вот, я даже выпущу тебя из клетки. Осторожность в лагере не помешает, и не говори никому, кто ты на самом деле. Они очень жаждут поймать тебя. Не знаю почему и не хочу это выяснять.~ */
  IF ~~ THEN DO ~Unlock("Cages_Right")
OpenDoor("Cages_Right")
~ GOTO 3
END

IF ~~ THEN BEGIN 3 // from: 2.0 4.0
  SAY #42641 /* ~Еще раз спасибо, спасите<PRO_SONDAUGHTER>. Мне лучше вернуться на свой пост.~ */
  IF ~~ THEN DO ~SaveLocation("LOCALS","bd_default_loc",[2360.2410])
SetGlobal("bd_retreat","locals",1)
~ EXIT
END

IF ~~ THEN BEGIN 4 // from: 1.0
  SAY #42642 /* ~Осторожность в лагере не помешает, и не говори никому, кто ты на самом деле. Они очень жаждут поймать тебя. Не знаю почему и не хочу это выяснять.~ */
  IF ~~ THEN GOTO 3
END

IF ~  Global("bd_mdd276baa","bd2000",2)
~ THEN BEGIN 5 // from:
  SAY #64992 /* ~Я просто охранник. Я ничем не могу помочь тебе.~ */
  IF ~~ THEN REPLY #64993 /* ~Почему ты присоединился к Освободительному походу?~ */ GOTO 6
  IF ~~ THEN REPLY #64994 /* ~Спасибо за помощь мне.~ */ GOTO 7
  IF ~~ THEN REPLY #64995 /* ~Тогда, до свидания.~ */ GOTO 8
END

IF ~~ THEN BEGIN 6 // from: 5.0 7.1
  SAY #64996 /* ~Освободительный поход хорошо платит. В любом случае, лучше, чем шахтёрское ремесло. Я отправляю свою зарплату на юг моей семье, и и они в тепле и сыты. Несколько месяцев в Освободительном походе, и мне долго не придётся беспокоиться о деньгах.~ */
  IF ~~ THEN REPLY #64997 /* ~Спасибо за помощь мне.~ */ GOTO 7
  IF ~~ THEN REPLY #64998 /* ~Мне надо идти.~ */ GOTO 8
END

IF ~~ THEN BEGIN 7 // from: 5.1 6.0
  SAY #64999 /* ~Я не знаю, что ты имеешь в виду, незнакомец.~ */
  IF ~~ THEN REPLY #65001 /* ~Ну, ладно. Тогда я пойду, «незнакомка».~ */ GOTO 8
  IF ~~ THEN REPLY #65000 /* ~Почему ты присоединился к Освободительному походу?~ */ GOTO 6
END

IF ~~ THEN BEGIN 8 // from: 5.2 6.1 7.0
  SAY #65002 /* ~Всего доброго.~ */
  IF ~~ THEN EXIT
END
