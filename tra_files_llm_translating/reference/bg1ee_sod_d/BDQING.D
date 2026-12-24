// creator  : /tmp/.mount_NearInHPgIKG/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate - Enhanced Edition
// resource : BDQING.DLG
// source   : sod-dlc/Dialog.bif
// dialog   : lang/en_US/dialog.tlk
// dialogF  : lang/en_US/dialogf.tlk

BEGIN ~BDQING~

IF ~  Global("BD_FOEHAMMER_BLESSING","GLOBAL",0)
~ THEN BEGIN 0 // from:
  SAY #51509 /* ~Мне казалось, что Молот врага оценит наши усилия КАКИМ-ТО образом.~ */
  IF ~~ THEN EXTERN ~BDKJARVA~ 1
END

IF ~~ THEN BEGIN 1 // from:
  SAY #51514 /* ~Мы нашли этот камень в соседних руинах. Символ Темпуса выгравирован на нём. Поскольку он бог битвы, мы молимся о его помощи.~ */
  IF ~~ THEN EXTERN ~BDKJARVA~ 2
END

IF ~~ THEN BEGIN 2 // from:
  SAY #51520 /* ~Мы не ждали голоса с небес, но КАКИЕ-ТО чувства благодати или комфорта, не слишком большая просьба, не так ли? Почему Темпус игнорирует праведных воинов Каэлар?~ */
  IF ~~ THEN REPLY #51521 /* ~Возможно, Каэлар не так свята, как кажется. Иначе зачем Темпусу игнорировать ваши молитвы?~ */ EXTERN ~BDKJARVA~ 4
  IF ~  IsValidForPartyDialogue("viconia")
~ THEN REPLY #51522 /* ~Боги, правильно? Что ты можешь сделать?~ */ EXTERN ~BDVICONJ~ 23
  IF ~  !IsValidForPartyDialogue("viconia")
~ THEN REPLY #51522 /* ~Боги, правильно? Что ты можешь сделать?~ */ EXTERN ~BDKJARVA~ 6
  IF ~  IsValidForPartyDialogue("viconia")
~ THEN REPLY #51523 /* ~Тогда я оставлю вас с вашими заботами.~ */ EXTERN ~BDVICONJ~ 24
  IF ~  !IsValidForPartyDialogue("viconia")
~ THEN REPLY #51523 /* ~Тогда я оставлю вас с вашими заботами.~ */ EXTERN ~BDKJARVA~ 5
END

IF ~~ THEN BEGIN 3 // from:
  SAY #51531 /* ~Если бы ты смог найти два этих осколка, возможно, мы смогли бы восстановить изображение, и Темпус наконец-то ответит!~ */
  IF ~~ THEN REPLY #51532 /* ~Не вижу ничего плохого, чтобы попробовать это. Есть идеи, где можно найти осколки?~ */ EXTERN ~BDKJARVA~ 7
  IF ~~ THEN REPLY #51533 /* ~Происходят странные вещи. Если я найду осколки, я вернусь к тебе.~ */ EXTERN ~BDKJARVA~ 7
  IF ~~ THEN REPLY #51534 /* ~Я не заинтересован в содействии твоим жалким усилиям.~ */ GOTO 4
END

IF ~~ THEN BEGIN 4 // from: 3.2
  SAY #51536 /* ~Желательно, чтобы осколки были благословлены священником Темпуса, но я не думаю, что ты сможешь помочь в этом. Прощай, и удачи тебе.~ */
  IF ~~ THEN DO ~SetGlobal("BD_FOEHAMMER_BLESSING","GLOBAL",1)
~ EXIT
  IF ~  OR(2)
PartyHasItem("bdmisc18")
PartyHasItem("bdmisc19")
~ THEN DO ~SetGlobal("BD_FOEHAMMER_BLESSING","GLOBAL",1)
~ EXIT
END

IF ~~ THEN BEGIN 5 // from:
  SAY #51587 /* ~Благослови нас, могучий Темпус!~ */
  IF ~~ THEN EXTERN ~BDVOICE1~ 2
END

IF ~  Global("BD_FOEHAMMER_BLESSING","GLOBAL",1)
OR(2)
!Contains("BDMISC18","Stone_icon")
!Contains("BDMISC19","Stone_icon")
~ THEN BEGIN 6 // from:
  SAY #59510 /* ~Как обстоят дела с фрагментами иконы Темпуса?~ */
  IF ~  PartyHasItem("BDMISC18")
PartyHasItem("BDMISC19")
~ THEN REPLY #51597 /* ~Я нашёл два каменных осколка.~ */ GOTO 7
  IF ~  PartyHasItem("BDMISC20")
~ THEN REPLY #51598 /* ~Осколки были благословлены священником Темпуса.~ */ GOTO 8
  IF ~  !PartyHasItem("BDMISC20")
!PartyHasItem("BDMISC18")
!PartyHasItem("BDMISC19")
~ THEN REPLY #59511 /* ~Они идут медленнее, чем хотелось бы, но в правильном направлении.~ */ GOTO 9
  IF ~~ THEN REPLY #59512 /* ~Когда... ЕСЛИ... что-то изменится, я дам тебе знать. А пока оставь меня в покое.~ */ GOTO 9
END

IF ~~ THEN BEGIN 7 // from: 6.0
  SAY #51600 /* ~Отлично! Я всего лишь хотел, чтобы мы освятили эти осколки. В лагере нет свящинника Темпуса.~ */
  IF ~~ THEN EXTERN ~BDKJARVA~ 11
END

IF ~~ THEN BEGIN 8 // from: 6.1
  SAY #51602 /* ~Серьёзно? Как тебе это удалось?~ */
  IF ~~ THEN REPLY #51603 /* ~Я услышал о священнике Темпуса в лагере на юге.~ */ EXTERN ~BDKJARVA~ 12
  IF ~~ THEN REPLY #51604 /* ~Я встретил священника, блуждающего в дикой природе, и убедил её благословить осколки.~ */ EXTERN ~BDKJARVA~ 13
  IF ~~ THEN REPLY #51605 /* ~Это имеет значение? Осколки теперь освящены.~ */ EXTERN ~BDKJARVA~ 13
END

IF ~~ THEN BEGIN 9 // from: 6.2 6.3
  SAY #51608 /* ~Мы благодарны за твою помощь. Всего самого наилучшего тебе.~ */
  IF ~~ THEN EXIT
END

IF ~  Global("BD_FOEHAMMER_BLESSING","GLOBAL",1)
Contains("BDMISC18","Stone_icon")
Contains("BDMISC19","Stone_icon")
~ THEN BEGIN 10 // from:
  SAY #62459 /* ~Если ты встретишь священника Темпуса в лагере, отнеси ему каменные обломки. Тогда мы сможем по-настоящему восстановить икону.~ */
  IF ~~ THEN DO ~AddJournalEntry(62460,QUEST)
~ EXIT
END

IF ~  Global("BD_FOEHAMMER_BLESSING","GLOBAL",2)
~ THEN BEGIN 11 // from:
  SAY #62375 /* ~Я не знаю как отблагодарить тебя за поддержку нашей веры. Пусть все твои сражения будут победами!~ */
  IF ~~ THEN EXIT
END
