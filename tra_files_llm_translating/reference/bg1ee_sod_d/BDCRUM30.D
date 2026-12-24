// creator  : /tmp/.mount_NearInHPgIKG/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate - Enhanced Edition
// resource : BDCRUM30.DLG
// source   : sod-dlc/Dialog.bif
// dialog   : lang/en_US/dialog.tlk
// dialogF  : lang/en_US/dialogf.tlk

BEGIN ~BDCRUM30~

IF ~~ THEN BEGIN 0 // from:
  SAY #58617 /* ~Мы выполняем приказы Каэлар Аргент, а не твои, девочка!~ */
  IF ~~ THEN REPLY #58618 /* ~Что тут происходит?~ */ EXTERN ~BDSKIE~ 38
  IF ~~ THEN REPLY #58619 /* ~Отпусти девушку, наёмник, или Каэлар узнает о твоих сегодняшних делах - и она не будет ими довольна, я тебе обещаю.~ */ GOTO 3
  IF ~~ THEN REPLY #58620 /* ~Ты ответишь за это сейчас, покойник.~ */ EXTERN ~BDSKIE~ 38
END

IF ~~ THEN BEGIN 1 // from:
  SAY #65490 /* ~Хватит этой ерунды. Бей их!~ */
  IF ~~ THEN DO ~EraseJournalEntry(59782)
EraseJournalEntry(59783)
AddJournalEntry(59788,INFO)
Enemy()
~ EXIT
END

IF ~~ THEN BEGIN 2 // from: 3.0
  SAY #58622 /* ~Герой Врат Балдура здесь? Убить его, быстрее!~ */
  IF ~~ THEN DO ~EraseJournalEntry(59782)
EraseJournalEntry(59783)
AddJournalEntry(59788,INFO)
Enemy()
~ EXIT
END

IF ~~ THEN BEGIN 3 // from: 0.1
  SAY #58623 /* ~Да кто ты такой?~ */
  IF ~  !IsValidForPartyDialogue("viconia")
~ THEN REPLY #58624 /* ~Я <CHARNAME>, бич Железного Трона и убийца Саревока.~ */ GOTO 2
  IF ~  IsValidForPartyDialogue("viconia")
~ THEN REPLY #58624 /* ~Я <CHARNAME>, бич Железного Трона и убийца Саревока.~ */ EXTERN ~BDVICONJ~ 41
  IF ~  OR(2)
Class(Player1,BARD_ALL)
Class(Player1,THIEF_ALL)
~ THEN REPLY #58625 /* ~Я Энслер из Вотердипа, советник Сияющей Леди Каэлар Аргент. А теперь отпусти девушку, иначе я расскажу ей об этом, о твоём отвратительном нарушении доверия, которое она тебе оказала.~ */ GOTO 5
  IF ~  Global("bd_pc_knows_barghest","global",1)
~ THEN REPLY #58626 /* ~Ты не узнаёшь Баргеста?~ */ GOTO 4
  IF ~~ THEN REPLY #58627 /* ~Я последнее, что ты увидишь в этой жизни, если ты не отпустишь эту женщину и не уйдёшь отсюда. НЕМЕДЛЕННО.~ */ EXTERN ~BDSKIE~ 38
END

IF ~~ THEN BEGIN 4 // from: 3.3
  SAY #58628 /* ~О, я узнаю Баргеста, порядок. Но ты не он. Убить его!~ */
  IF ~~ THEN DO ~EraseJournalEntry(59782)
EraseJournalEntry(59783)
AddJournalEntry(59788,INFO)
Enemy()
~ EXIT
END

IF ~~ THEN BEGIN 5 // from: 3.2
  SAY #58630 /* ~Простите нас, милорд. Мы не собирались причинить никакого вреда. Мы... мы лучше пойдём заниматься своим делом, да...? Да. Ладно, народ, эти леса не будут патрулировать сами себя.~ */
  IF ~~ THEN DO ~SetGlobal("bd_skie_plot","global",6)
EraseJournalEntry(59782)
EraseJournalEntry(59783)
AddJournalEntry(59788,INFO)
AddexperienceParty(2000)
~ EXIT
END
