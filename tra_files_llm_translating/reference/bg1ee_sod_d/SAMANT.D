// creator  : /tmp/.mount_NearInHPgIKG/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate - Enhanced Edition
// resource : SAMANT.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : lang/en_US/dialogf.tlk

BEGIN ~SAMANT~

IF ~  GlobalLT("SamanthaJamie","GLOBAL",1)
~ THEN BEGIN 0 // from:
  SAY #18692 /* ~Кто ты? Что ты делаешь в моей комнате?~ */
  IF ~~ THEN REPLY #18695 /* ~Меня наняли, чтобы убить тебя. И вот я здесь. Так что сиди тихо, а я спокойно перережу тебе глотку.~ */ GOTO 1
  IF ~~ THEN REPLY #18698 /* ~Я путешествую в поисках приключений, и в этом городе совсем недавно. Так как тебя зовут?~ */ GOTO 3
  IF ~~ THEN REPLY #18701 /* ~Извини за беспокойство, я сейчас же покину твою комнату.~ */ GOTO 2
END

IF ~~ THEN BEGIN 1 // from: 0.0
  SAY #18678 /* ~Ты здесь, чтобы убить меня! ДЖЕЙМИ! Меня собираются убить! Вылезай из чулана, Джейми. Спаси меня!~ */
  IF ~~ THEN DO ~SetGlobal("SamanthaJamie","GLOBAL",2)
CreateCreature("JAMIE",[365.530],S)
~ EXIT
END

IF ~~ THEN BEGIN 2 // from: 0.2
  SAY #18679 /* ~Хм! Вот и славно, и не возвращайся!~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 3 // from: 0.1
  SAY #18680 /* ~Искате<SONDAUGHTER> приключений! Вот это да, ты собираешься очистить шахты Нашкеля? Я слышала, там водится столько всяких монстров.~ */
  IF ~~ THEN REPLY #18703 /* ~Монстры в шахтах, да? Что ж, пожалуй, мне придется это проверить. Спасибо.~ */ GOTO 4
  IF ~~ THEN REPLY #18704 /* ~Я здесь не затем, чтобы говорить о монстрах, а для того, чтобы встретиться с тобой. Как тебя зовут?~ */ GOTO 5
END

IF ~~ THEN BEGIN 4 // from: 3.0
  SAY #18705 /* ~Может, еще увидимся. Пока.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 5 // from: 3.1
  SAY #18707 /* ~Ну, меня зовут Саманта. Я, э-э... я удивлена, что тебе захотелось меня увидеть, во мне нет ничего особенного.~ */
  IF ~~ THEN REPLY #18708 /* ~Ты права. Увидимся позже.~ */ GOTO 6
  IF ~~ THEN REPLY #18709 /* ~Ты очень красивая девушка, Саманта. О тебе говорят по всему городу. Мне просто хотелось зайти и посмотреть, правда ли это.~ */ GOTO 7
END

IF ~~ THEN BEGIN 6 // from: 5.0
  SAY #18710 /* ~Что за грубость?! Вон из моей комнаты! Убирайся!~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 7 // from: 5.1
  SAY #18712 /* ~Очень приятно, что ты так говоришь, но я знаю, зачем ты здесь, и у тебя ничего не выйдет! ДЖЕЙМИ! Вылезай из чулана. Это не мама с папой, это разбойн<MANWOMAN>. И <HESHE> собирается сделать мне больно. На по-омощь!~ */
  IF ~~ THEN DO ~SetGlobal("SamanthaJamie","GLOBAL",2)
CreateCreature("JAMIE",[365.530],S)
~ EXIT
END

IF ~~ THEN BEGIN 8 // from:
  SAY #31995 /* ~Дорогой, даже голый, ты не совсем «безоружен»...~ */
  IF ~~ THEN EXTERN ~JAMIE~ 2
END
