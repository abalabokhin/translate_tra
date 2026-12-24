// creator  : /tmp/.mount_NearInHPgIKG/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate - Enhanced Edition
// resource : BDFIST64.DLG
// source   : sod-dlc/Dialog.bif
// dialog   : lang/en_US/dialog.tlk
// dialogF  : lang/en_US/dialogf.tlk

BEGIN ~BDFIST64~

IF ~  Global("bd_sdd1248_plot","global",0)
~ THEN BEGIN 0 // from:
  SAY #66152 /* ~Каждый получит свою долю. Не беспокойся. Разрежьте матрас, вдруг мы что-то пропустили... О, привет, милорд <CHARNAME>. Мы можем чем-то помочь?~ */
  IF ~  Class(Player1,THIEF_ALL)
IsValidForPartyDialogue("SAFANA")
~ THEN REPLY #66153 /* ~Я думаю, можешь, да. Мне кажется, что вы очистите этот замок лучше, чем освободители. Я хочу принять участие в деле.~ */ DO ~SetGlobal("bd_sdd1248_plot","global",1)
~ EXTERN ~BDSAFANJ~ 118
  IF ~  Class(Player1,THIEF_ALL)
!IsValidForPartyDialogue("SAFANA")
~ THEN REPLY #66153 /* ~Я думаю, можешь, да. Мне кажется, что вы очистите этот замок лучше, чем освободители. Я хочу принять участие в деле.~ */ DO ~SetGlobal("bd_sdd1248_plot","global",1)
~ GOTO 2
  IF ~~ THEN REPLY #66154 /* ~Что тут происходит?~ */ DO ~SetGlobal("bd_sdd1248_plot","global",1)
~ GOTO 1
  IF ~~ THEN REPLY #66155 /* ~Кажется, вы уже сами себе помогаете.~ */ DO ~SetGlobal("bd_sdd1248_plot","global",1)
~ GOTO 1
  IF ~~ THEN REPLY #66156 /* ~Не сейчас. Занимайтесь своими делами.~ */ DO ~SetGlobal("bd_sdd1248_plot","global",1)
~ GOTO 7
END

IF ~~ THEN BEGIN 1 // from: 0.2 0.3 11.2 11.3
  SAY #66157 /* ~Нет ничего плохого в том, чтобы взять несколько безделушек, раз уж мы взяли замок, не так ли? Освободителям они всё равно уже не понадобятся.~ */
  IF ~  Class(Player1,PALADIN_ALL)
!Kit(Player1,Blackguard)
~ THEN REPLY #66158 /* ~Слабое оправдание для бесчестных поступков. Вы солдаты, борющиеся за правое дело. Будьте выше таких обстоятельств. Верните вещи, которые вы взяли.~ */ EXTERN ~BDWTR62~ 1
  IF ~  CheckStatGT(Player1,15,CHR)
~ THEN REPLY #66159 /* ~Мародерство идет вразрез с военными соглашениями, которые заключили ваши города. Верните всё, что вы взяли немедленно.~ */ EXTERN ~BDWTR62~ 1
  IF ~  CheckStatLT(Player1,16,CHR)
~ THEN REPLY #66159 /* ~Мародерство идет вразрез с военными соглашениями, которые заключили ваши города. Верните всё, что вы взяли немедленно.~ */ EXTERN ~BDDAGF61~ 1
  IF ~  IsValidForPartyDialogue("SAFANA")
~ THEN REPLY #66160 /* ~Я не вижу в этом вреда. На самом деле, я хотел бы участвовать.~ */ EXTERN ~BDSAFANJ~ 118
  IF ~  !IsValidForPartyDialogue("SAFANA")
~ THEN REPLY #66160 /* ~Я не вижу в этом вреда. На самом деле, я хотел бы участвовать.~ */ GOTO 2
  IF ~~ THEN REPLY #66161 /* ~Довольно верно. Тогда занимайтесь своими делами. Мне надо найти Каэлар.~ */ GOTO 7
END

IF ~~ THEN BEGIN 2 // from: 0.1 1.4 11.1
  SAY #66163 /* ~Что ты имеешь в виду?~ */
  IF ~  IsValidForPartyDialogue("RASAAD")
~ THEN REPLY #66164 /* ~Во сколько ты оценишь моё молчание о ваших лёгких пальцах?~ */ EXTERN ~BDRASAAJ~ 56
  IF ~  !IsValidForPartyDialogue("RASAAD")
~ THEN REPLY #66164 /* ~Во сколько ты оценишь моё молчание о ваших лёгких пальцах?~ */ EXTERN ~BDDAGF61~ 2
  IF ~  CheckStatGT(Player1,15,CHR)
~ THEN REPLY #66165 /* ~Мародёрство - это бесчестный поступок. Верните то, что вы украли. Сейчас же.~ */ EXTERN ~BDWTR62~ 1
  IF ~  CheckStatLT(Player1,16,CHR)
~ THEN REPLY #66165 /* ~Мародёрство - это бесчестный поступок. Верните то, что вы украли. Сейчас же.~ */ EXTERN ~BDDAGF61~ 1
  IF ~~ THEN REPLY #66166 /* ~Ничего. Делайте, что хотите. Мне нужно найти Сияющую Леди.~ */ GOTO 7
END

IF ~~ THEN BEGIN 3 // from:
  SAY #66169 /* ~Да, оставь нас и делай то, зачем ты сюда пришёл. А мы продолжим свои дела.~ */
  IF ~~ THEN DO ~AddJournalEntry(66181,QUEST)
SetGlobal("bd_sdd1248_plot","global",2)
CreateCreature("bdff1248",[556.1018],NWW)
~ EXIT
END

IF ~~ THEN BEGIN 4 // from:
  SAY #66171 /* ~Ладно, если ты так хочешь. Оставьте эти вещи, друзья. Вернёмся к преследованию освободителей.~ */
  IF ~~ THEN DO ~AddJournalEntry(66182,QUEST_DONE)
SetGlobal("bd_sdd1248_plot","global",3)
DropItem("RING18",[-1.-1])
DropItem("MISC37",[-1.-1])
DropItem("BDMISC58",[-1.-1])
AddexperienceParty(1000)
~ EXIT
END

IF ~~ THEN BEGIN 5 // from:
  SAY #66178 /* ~В этом нет необходимости, герой. Вот, возьми это. Справедливая доля, я думаю. Теперь иди своей дорогой, а мы пойдем своей.~ */
  IF ~~ THEN DO ~AddJournalEntry(66183,QUEST_DONE)
SetGlobal("bd_sdd1248_plot","global",3)
GiveItem("RING18",LastTalkedToBy(Myself))
AddexperienceParty(500)
~ EXIT
END

IF ~~ THEN BEGIN 6 // from:
  SAY #66179 /* ~Разве ты не должен охотиться на руководителей этого Освободительного похода? Оставь нам наши дела и иди занимайся своими.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 7 // from: 0.4 1.5 2.4 11.4
  SAY #66180 /* ~Мы продолжим, <PRO_SIRMAAM>.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 8 // from:
  SAY #66157 /* ~Нет ничего плохого в том, чтобы взять несколько безделушек, раз уж мы взяли замок, не так ли? Освободителям они всё равно уже не понадобятся.~ */
  IF ~~ THEN EXTERN ~BDFF1248~ 2
END

IF ~~ THEN BEGIN 9 // from:
  SAY #66171 /* ~Ладно, если ты так хочешь. Оставьте эти вещи, друзья. Вернёмся к преследованию освободителей.~ */
  IF ~~ THEN DO ~AddJournalEntry(65605,QUEST_DONE)
SetGlobal("bd_sdd1248_plot","global",3)
DropItem("RING18",[-1.-1])
DropItem("MISC37",[-1.-1])
DropItem("BDMISC58",[-1.-1])
AddexperienceParty(1000)
~ EXTERN ~BDFF1248~ 3
END

IF ~  GlobalGT("bd_sdd1248_plot","global",1)
~ THEN BEGIN 10 // from:
  SAY #66186 /* ~Разве у тебя нет каких-нибудь важных дел?~ */
  IF ~~ THEN EXIT
END

IF ~  Global("bd_sdd1248_plot","global",1)
~ THEN BEGIN 11 // from:
  SAY #66189 /* ~Что это, <PRO_SIRMAAM>?~ */
  IF ~  IsValidForPartyDialogue("SAFANA")
~ THEN REPLY #66190 /* ~Кому-то из моих товарищей может показаться, что вы грабите этот замок, хотя вы его очищаете. Возможно, я мог бы принять участие в деле.~ */ EXTERN ~BDSAFANJ~ 118
  IF ~  !IsValidForPartyDialogue("SAFANA")
~ THEN REPLY #66190 /* ~Кому-то из моих товарищей может показаться, что вы грабите этот замок, хотя вы его очищаете. Возможно, я мог бы принять участие в деле.~ */ GOTO 2
  IF ~~ THEN REPLY #66154 /* ~Что тут происходит?~ */ GOTO 1
  IF ~~ THEN REPLY #66191 /* ~Мне любопытно, какую кучу ценностей вы собрали.~ */ GOTO 1
  IF ~~ THEN REPLY #66192 /* ~Ничего такого. Занимайся своим делом.~ */ GOTO 7
END
