// creator  : /tmp/.mount_NearInHPgIKG/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate - Enhanced Edition
// resource : BDDAGF22.DLG
// source   : sod-dlc/Dialog.bif
// dialog   : lang/en_US/dialog.tlk
// dialogF  : lang/en_US/dialogf.tlk

BEGIN ~BDDAGF22~

IF ~  Global("SDD215_KILL_PRITCHARD","GLOBAL",0)
OR(2)
GlobalGT("BD_SDD215_PRITCHARD","GLOBAL",5)
Dead("bdpritch")
~ THEN BEGIN 0 // from:
  SAY #49799 /* ~Просто постарайтесь игнорировать Дамиус, <PRO_SIRMAAM>. Он не держит зуб на гномов, как это могло показаться, у него просто сейчас трудные времена.~ */
  IF ~~ THEN EXIT
END

IF ~  Global("SDD215_KILL_PRITCHARD","GLOBAL",0)
~ THEN BEGIN 1 // from:
  SAY #49793 /* ~Хорошего времени суток тебе. Я Семпек из ополченцев Даггерфорда. Это Дамиус. Присоединяйся к нам - выпей.~ */
  IF ~  IsValidForPartyDialogue("Voghiln")
~ THEN REPLY #49794 /* ~Рад встрече, Семпек, Дамиус. Я бы с радостью присоединился к вам, но, к сожалению, у меня есть дела.~ */ EXTERN ~BDVOGHIJ~ 4
  IF ~  !IsValidForPartyDialogue("Voghiln")
~ THEN REPLY #49794 /* ~Рад встрече, Семпек, Дамиус. Я бы с радостью присоединился к вам, но, к сожалению, у меня есть дела.~ */ GOTO 3
  IF ~  IsValidForPartyDialogue("Voghiln")
~ THEN REPLY #49795 /* ~Звучит неплохо.~ */ EXTERN ~BDVOGHIJ~ 3
  IF ~  !IsValidForPartyDialogue("Voghiln")
~ THEN REPLY #49795 /* ~Звучит неплохо.~ */ EXTERN ~BDDAGF21~ 5
  IF ~  Race([PC],GNOME)
~ THEN REPLY #49796 /* ~Я не стану тратить своё время на вас.~ */ EXTERN ~BDDAGF21~ 2
  IF ~  !Race([PC],GNOME)
~ THEN REPLY #49796 /* ~Я не стану тратить своё время на вас.~ */ GOTO 3
END

IF ~~ THEN BEGIN 2 // from:
  SAY #49799 /* ~Просто постарайтесь игнорировать Дамиус, <PRO_SIRMAAM>. Он не держит зуб на гномов, как это могло показаться, у него просто сейчас трудные времена.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 3 // from: 1.1 1.5
  SAY #49802 /* ~Как пожелаешь. Он сделан не из кожи моей задницы. Нам больше достанется, да, Дамиус? Подай мне этот бурдюк.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 4 // from:
  SAY #49810 /* ~Последнее, что я слышал, он приставал к Стоунхенд насчёт стратегии, как будто он что-то знает о ней. Найдёшь её и найдёшь его. Или, по крайне мере, части от него. Стоунхенд не отличается большим терпением.~ */
  IF ~~ THEN DO ~AddJournalEntry(71134,QUEST)
AddJournalEntry(71135,QUEST)
~ EXIT
  IF ~  InParty("glint")
~ THEN DO ~AddJournalEntry(52037,QUEST)
AddJournalEntry(71135,QUEST)
~ EXIT
END

IF ~~ THEN BEGIN 5 // from:
  SAY #49830 /* ~Чёрт возьми, Дамиус. Вот ты и проболтался. Давай бысро выбираться отсюда, пока он не сообщил никому!~ */
  IF ~~ THEN DO ~AddJournalEntry(71134,QUEST)
AddJournalEntry(71135,QUEST)
SetGlobal("SDD215_KILL_PRITCHARD","GLOBAL",4)
ActionOverride("bddagf21",EscapeArea())
EscapeArea()
~ EXIT
  IF ~  InParty("glint")
~ THEN DO ~AddJournalEntry(52038,QUEST)
AddJournalEntry(71135,QUEST)
SetGlobal("SDD215_KILL_PRITCHARD","GLOBAL",4)
ActionOverride("bddagf21",EscapeArea())
EscapeArea()
~ EXIT
END

IF ~  GlobalGT("SDD215_KILL_PRITCHARD","GLOBAL",0)
GlobalLT("SDD215_KILL_PRITCHARD","GLOBAL",10)
~ THEN BEGIN 6 // from:
  SAY #49799 /* ~Просто постарайтесь игнорировать Дамиус, <PRO_SIRMAAM>. Он не держит зуб на гномов, как это могло показаться, у него просто сейчас трудные времена.~ */
  IF ~~ THEN EXIT
END

IF ~  Global("SDD215_KILL_PRITCHARD","GLOBAL",10)
~ THEN BEGIN 7 // from:
  SAY #60780 /* ~Эй, <CHARNAME>—от имени детей, которых у меня никогда не будет благодаря взбучке Стоунхэнда, спасибо, что сдал нас.~ */
  IF ~  !IsValidForPartyDialogue("corwin")
~ THEN REPLY #60781 /* ~Ты замышлял заговор против старшего по званию. Я не мог поступить иначе.~ */ DO ~SetGlobal("SDD215_KILL_PRITCHARD","GLOBAL",11)
~ GOTO 8
  IF ~  IsValidForPartyDialogue("corwin")
~ THEN REPLY #60781 /* ~Ты замышлял заговор против старшего по званию. Я не мог поступить иначе.~ */ DO ~SetGlobal("SDD215_KILL_PRITCHARD","GLOBAL",11)
~ EXTERN ~BDCORWIJ~ 71
  IF ~  !IsValidForPartyDialogue("corwin")
~ THEN REPLY #60782 /* ~Прости. Я говорил со Стоунхэндом и хотел спросить, где находится столовая, но совершил оплошность.~ */ DO ~SetGlobal("SDD215_KILL_PRITCHARD","GLOBAL",11)
~ EXTERN ~BDDAGF21~ 25
  IF ~  IsValidForPartyDialogue("corwin")
~ THEN REPLY #60782 /* ~Прости. Я говорил со Стоунхэндом и хотел спросить, где находится столовая, но совершил оплошность.~ */ DO ~SetGlobal("SDD215_KILL_PRITCHARD","GLOBAL",11)
~ EXTERN ~BDCORWIJ~ 71
  IF ~  !IsValidForPartyDialogue("dorn")
~ THEN REPLY #60783 /* ~После всего того, что произошло, мудрый человек уже научился бы держать язык за зубами, но, похоже, к тебе это не относится. Возможно, тебе стоит преподать ещё один урок.~ */ DO ~SetGlobal("SDD215_KILL_PRITCHARD","GLOBAL",11)
~ EXTERN ~BDDAGF21~ 24
  IF ~  IsValidForPartyDialogue("dorn")
~ THEN REPLY #60783 /* ~После всего того, что произошло, мудрый человек уже научился бы держать язык за зубами, но, похоже, к тебе это не относится. Возможно, тебе стоит преподать ещё один урок.~ */ DO ~SetGlobal("SDD215_KILL_PRITCHARD","GLOBAL",11)
~ EXTERN ~BDDORNJ~ 35
END

IF ~~ THEN BEGIN 8 // from: 7.0
  SAY #60787 /* ~Да, верно. Что же ещё нужно сделать? Смириться и заткнуться. Ведь именно это и есть удел хорошего солдата? Проваливай. Больше не хочу видеть твоё ухмыляющееся лицо.~ */
  IF ~~ THEN EXIT
END

IF ~  Global("SDD215_KILL_PRITCHARD","GLOBAL",11)
~ THEN BEGIN 9 // from:
  SAY #60790 /* ~Мне нечего сказать тебе. Ни тебе, ни другим.~ */
  IF ~~ THEN EXIT
END
