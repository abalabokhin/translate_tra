// creator  : /tmp/.mount_NearInHPgIKG/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate - Enhanced Edition
// resource : BDKJARVA.DLG
// source   : sod-dlc/Dialog.bif
// dialog   : lang/en_US/dialog.tlk
// dialogF  : lang/en_US/dialogf.tlk

BEGIN ~BDKJARVA~

IF ~  Global("BD_FOEHAMMER_BLESSING","GLOBAL",0)
~ THEN BEGIN 0 // from:
  SAY #51508 /* ~Мне казалось, что я буду ощущать какое-то... чувство правильности или спокойствия.~ */
  IF ~~ THEN EXTERN ~BDQING~ 0
END

IF ~~ THEN BEGIN 1 // from:
  SAY #51510 /* ~Ах! О, привет! Ты меня напугал. Мы можем тебе чем-то помочь?~ */
  IF ~~ THEN REPLY #51511 /* ~Что ты делаешь?~ */ EXTERN ~BDQING~ 1
  IF ~  IsValidForPartyDialogue("Glint")
~ THEN REPLY #51512 /* ~Ты молишься камню?~ */ EXTERN ~BDGLINTJ~ 221
  IF ~  !IsValidForPartyDialogue("Glint")
~ THEN REPLY #51512 /* ~Ты молишься камню?~ */ EXTERN ~BDQING~ 1
  IF ~~ THEN REPLY #51513 /* ~Сомневаюсь в этом. Похоже, вы заняты.~ */ EXTERN ~BDQING~ 1
END

IF ~~ THEN BEGIN 2 // from:
  SAY #51515 /* ~Я думал, что святость Каэлар и причина нашего Освободительного похода обеспечит благословением Темпуса. Но до сих пор мы ничего не почувствовали.~ */
  IF ~~ THEN REPLY #51516 /* ~Воля богов не всегда очевидна. Я уверен, что Лорд Битв услышал вашу мольбу.~ */ EXTERN ~BDQING~ 2
  IF ~~ THEN REPLY #51517 /* ~Может быть, Темпус очень, очень занят в данный момент? В последнее время очень много войн.~ */ EXTERN ~BDQING~ 2
  IF ~~ THEN REPLY #51518 /* ~У богов есть более важные дела, чем выслушивать твою болтовню.~ */ GOTO 3
END

IF ~~ THEN BEGIN 3 // from: 2.2
  SAY #51519 /* ~Нет, нет, ты ошибаешься! Боги заботятся о своих поклонников. Мы им нужны!~ */
  IF ~~ THEN EXTERN ~BDQING~ 2
  IF ~  IsValidForPartyDialogue("Dorn")
~ THEN EXTERN ~BDDORNJ~ 28
END

IF ~~ THEN BEGIN 4 // from:
  SAY #51528 /* ~Ни один истинный освободитель не стал бы так говорить о Каэлар!~ */
  IF ~~ THEN DO ~ActionOverride("BDQING",Enemy())
Enemy()
~ EXIT
END

IF ~~ THEN BEGIN 5 // from:
  SAY #51529 /* ~Постой! Возможно, ты сможешь помочь нам донести наши молитвы до ушей Темпуса.~ */
  IF ~~ THEN GOTO 6
END

IF ~~ THEN BEGIN 6 // from: 5.0
  SAY #51530 /* ~Это изображение очень старое. Видишь трещины здесь? Два куска выпали из камня. Может быть в этом причина?~ */
  IF ~~ THEN EXTERN ~BDQING~ 3
END

IF ~~ THEN BEGIN 7 // from:
  SAY #51535 /* ~Спасибо! Мы нашли изображение под развалинами к северу отсюда, но фрагменты могут быть где угодно в лагере - проверь любые развалины, которые попадутся на пути. Я видел, как офицер по морали Денелд бродил по этой местности. Возможно, он что-то видел.~ */
  IF ~~ THEN DO ~AddJournalEntry(61873,QUEST)
~ EXTERN ~BDQING~ 4
END

IF ~~ THEN BEGIN 8 // from:
  SAY #51582 /* ~Темпус услышал наши молитвы!~ */
  IF ~~ THEN EXTERN ~BDVOICE1~ 1
END

IF ~~ THEN BEGIN 9 // from:
  SAY #51594 /* ~Подвергнуться испытанию Темпусом это честь!~ */
  IF ~~ THEN EXTERN ~BDVOICE1~ 5
END

IF ~  Global("BD_FOEHAMMER_BLESSING","GLOBAL",1)
OR(2)
!Contains("BDMISC18","Stone_icon")
!Contains("BDMISC19","Stone_icon")
~ THEN BEGIN 10 // from:
  SAY #51596 /* ~Темпус благодарит тебя!~ */
  IF ~  PartyHasItem("BDMISC18")
PartyHasItem("BDMISC19")
~ THEN REPLY #51597 /* ~Я нашёл два каменных осколка.~ */ EXTERN ~BDQING~ 7
  IF ~  PartyHasItem("BDMISC20")
~ THEN REPLY #51598 /* ~Осколки были благословлены священником Темпуса.~ */ EXTERN ~BDQING~ 8
  IF ~  !PartyHasItem("BDMISC20")
!PartyHasItem("BDMISC18")
!PartyHasItem("BDMISC19")
~ THEN REPLY #59509 /* ~Зачем? Я ещё ничего не сделал.~ */ EXTERN ~BDQING~ 9
  IF ~~ THEN REPLY #51599 /* ~И я благодарю Темпуса.~ */ EXTERN ~BDQING~ 9
END

IF ~~ THEN BEGIN 11 // from:
  SAY #51601 /* ~По крайне мере мы можем восстановить икону. Пойдём, она здесь возле палатки.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 12 // from:
  SAY #51606 /* ~Ты был во вражеском лагере? Ты не освободитель...~ */
  IF ~~ THEN DO ~ActionOverride("BDQING",Enemy())
Enemy()
~ EXIT
END

IF ~~ THEN BEGIN 13 // from:
  SAY #51607 /* ~Это замечательные новости. Быстрее помести освящённые осколки, где им и место! Икона рядом с этой палаткой.~ */
  IF ~~ THEN DO ~AddJournalEntry(61879,QUEST)
~ EXIT
END

IF ~  Global("BD_FOEHAMMER_BLESSING","GLOBAL",1)
Contains("BDMISC18","Stone_icon")
Contains("BDMISC19","Stone_icon")
~ THEN BEGIN 14 // from:
  SAY #62458 /* ~Спасибо за помощь. Жаль только, что осколки не освящены священником Темпуса.~ */
  IF ~~ THEN DO ~AddJournalEntry(62460,QUEST)
~ EXIT
END

IF ~  Global("BD_FOEHAMMER_BLESSING","GLOBAL",2)
~ THEN BEGIN 15 // from:
  SAY #62374 /* ~Для меня было честью услышать голос нашего бога. Темпус, спасибо тебе!~ */
  IF ~~ THEN EXIT
END
