// creator  : /tmp/.mount_NearInHPgIKG/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate - Enhanced Edition
// resource : BDVESSAN.DLG
// source   : sod-dlc/Dialog.bif
// dialog   : lang/en_US/dialog.tlk
// dialogF  : lang/en_US/dialogf.tlk

BEGIN ~BDVESSAN~

IF ~  Global("finally_dead","LOCALS",2)
~ THEN BEGIN 0 // from:
  SAY #69534 /* ~Я помню, как пошёл в лес, а потом... ничего. Я заснул?~ */
  IF ~~ THEN GOTO 1
END

IF ~~ THEN BEGIN 1 // from: 0.0
  SAY #69535 /* ~Я думаю, мне лучше вернуться в лагерь. Я уверен, ко мне придёт новое богатство. Не нужно соваться в этот опасный лес.~ */
  IF ~~ THEN DO ~SetGlobal("finally_dead","LOCALS",3)
~ EXIT
END

IF ~  True()
~ THEN BEGIN 2 // from:
  SAY #43386 /* ~Боги, помогите мне, хватит, прошу. Я столько пережил. Я больше не могу...~ */
  IF ~~ THEN REPLY #43387 /* ~Что произошло? Может, я смогу помочь.~ */ GOTO 3
  IF ~~ THEN REPLY #43388 /* ~О, боги, ты испачкал свою шелковую мантию?~ */ GOTO 3
  IF ~~ THEN REPLY #43389 /* ~Перестань хныкать или пожалеешь об этом.~ */ GOTO 3
  IF ~  Global("BD_PET_MAIN","MYAREA",80)
~ THEN REPLY #43390 /* ~Простите, милорд. Может быть вы расскажете, как выглядят ваши дворянские знаки отличия?~ */ GOTO 4
END

IF ~~ THEN BEGIN 3 // from: 2.0 2.1 2.2 4.1
  SAY #43391 /* ~Оставь меня с моими страданиями. Мое имущество украдено. Мой дом сгорел. У меня не осталось ничего, ради чего жить. Ничего!~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 4 // from: 2.3
  SAY #43392 /* ~Герб семьи Вессанал — это четырехкрылый пегас со скрещенными мечами. Но теперь это ничего не значит.~ */
  IF ~~ THEN REPLY #43393 /* ~Возможно не всё так плохо, как ты думаешь. Прямо на краю леса, на поляне, мне попался закрытый сундук. На его крышке очень похожая печать.~ */ GOTO 5
  IF ~~ THEN REPLY #62125 /* ~Не сдавайся, друг. Каэлар может забрать наше богатство или нашу жизнь, но мы не можем позволить ей забрать у нас надежду.~ */ GOTO 3
END

IF ~~ THEN BEGIN 5 // from: 4.0
  SAY #43396 /* ~О, спасибо тебе, незнаком<PRO_MALEFEMALE>! В этом сундуке есть серебряная монета с твоим именем!~ */
  IF ~  !GlobalGT("bd_move_brielle","MYAREA",0)
~ THEN DO ~AddJournalEntry(61727,QUEST)
SetGlobal("bd_move_vessan","MYAREA",1)
~ EXIT
  IF ~  GlobalGT("bd_move_brielle","MYAREA",0)
~ THEN DO ~AddJournalEntry(61728,QUEST)
SetGlobal("bd_move_vessan","MYAREA",1)
~ EXIT
END
