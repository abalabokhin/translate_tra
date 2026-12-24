// creator  : /tmp/.mount_NearInHPgIKG/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate - Enhanced Edition
// resource : BDRHONDA.DLG
// source   : sod-dlc/Dialog.bif
// dialog   : lang/en_US/dialog.tlk
// dialogF  : lang/en_US/dialogf.tlk

BEGIN ~BDRHONDA~

IF ~  Global("BD_SDD215_RHONDA","GLOBAL",0)
~ THEN BEGIN 0 // from:
  SAY #49985 /* ~Ох! Кто ты?~ [BD49985] */
  IF ~  IsValidForPartyDialogue("Glint")
~ THEN REPLY #49986 /* ~Не бойся. Я <CHARNAME>. Ты с Освободительным походом?~ */ EXTERN ~BDGLINTJ~ 46
  IF ~  !IsValidForPartyDialogue("Glint")
~ THEN REPLY #49986 /* ~Не бойся. Я <CHARNAME>. Ты с Освободительным походом?~ */ GOTO 2
  IF ~  IsValidForPartyDialogue("Glint")
~ THEN REPLY #49987 /* ~<CHARNAME>. Герой Врат Балдура. Возможно, ты слышала обо мне? Нет? Как долго ты находишься в этом убогом месте?~ */ EXTERN ~BDGLINTJ~ 46
  IF ~  !IsValidForPartyDialogue("Glint")
~ THEN REPLY #49987 /* ~<CHARNAME>. Герой Врат Балдура. Возможно, ты слышала обо мне? Нет? Как долго ты находишься в этом убогом месте?~ */ GOTO 1
  IF ~  IsValidForPartyDialogue("Glint")
~ THEN REPLY #49988 /* ~Тот, кто ценит уединение. Возвращайся к своему делу и оставь меня в покое.~ */ EXTERN ~BDGLINTJ~ 46
  IF ~  !IsValidForPartyDialogue("Glint")
~ THEN REPLY #49988 /* ~Тот, кто ценит уединение. Возвращайся к своему делу и оставь меня в покое.~ */ GOTO 3
END

IF ~~ THEN BEGIN 1 // from: 0.3 11.0
  SAY #49990 /* ~Я даже не знаю, как долго здесь нахожусь. Освободительный поход забрал мою семью, моего отца и братьев... я не знаю, что с ними случилось.~ [BD49990] */
  IF ~~ THEN GOTO 4
END

IF ~~ THEN BEGIN 2 // from: 0.1
  SAY #49991 /* ~Это не мой выбор. Они забрали мою семью, моего отца и братьев... я не знаю, что с ними случилось.~ */
  IF ~~ THEN GOTO 4
END

IF ~~ THEN BEGIN 3 // from: 0.5
  SAY #49992 /* ~Да, <PRO_SIRMAAM>. Я так и сделаю.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 4 // from: 1.0 2.0
  SAY #49993 /* ~Они выяснили, что я знаю, как пользоваться иглой с ниткой, и засунули меня сюда штопать их одежду.~ */
  IF ~  !GlobalGT("bd_plot","global",350)
~ THEN REPLY #49994 /* ~Не похоже, что у тебя будет лучше шанс, чем этот, чтобы сбежать. Я устранил значительную часть тех, кто мог остановить тебя. Ступай, доберись до выхода из речных пещер.~ */ GOTO 6
  IF ~  GlobalGT("bd_plot","global",350)
~ THEN REPLY #49994 /* ~Не похоже, что у тебя будет лучше шанс, чем этот, чтобы сбежать. Я устранил значительную часть тех, кто мог остановить тебя. Ступай, доберись до выхода из речных пещер.~ */ GOTO 5
  IF ~~ THEN REPLY #49995 /* ~Убирайся отсюда. Беги, как можно быстрее и дальше, насколько это возможно.~ */ GOTO 5
  IF ~~ THEN REPLY #49996 /* ~Туда, куда я собираюсь их отправить, одежда не понадобится.~ */ GOTO 5
END

IF ~~ THEN BEGIN 5 // from: 4.1 4.2 4.3
  SAY #49997 /* ~Значит, ты не с Освободительным походом? Точно, я вижу, что нет. Твой взгляд... отличается от их.~ */
  IF ~~ THEN GOTO 8
  IF ~  OR(3)
Race(Player1,GNOME)
Race(Player1,DWARF)
Race(Player1,HALFLING)
~ THEN GOTO 7
END

IF ~~ THEN BEGIN 6 // from: 4.0
  SAY #49998 /* ~Ты пойдёшь со мной?~ */
  IF ~  !Race(Player1,GNOME)
!Race(Player1,DWARF)
!Race(Player1,HALFLING)
~ THEN REPLY #49999 /* ~Боюсь, что нет. Мне ещё есть чем здесь заняться.~ */ GOTO 8
  IF ~  OR(3)
Race(Player1,GNOME)
Race(Player1,DWARF)
Race(Player1,HALFLING)
~ THEN REPLY #49999 /* ~Боюсь, что нет. Мне ещё есть чем здесь заняться.~ */ GOTO 7
  IF ~  !Race(Player1,GNOME)
!Race(Player1,DWARF)
!Race(Player1,HALFLING)
~ THEN REPLY #50000 /* ~Если бы я был в состоянии. Но я не могу, так что...~ */ GOTO 8
  IF ~  OR(3)
Race(Player1,GNOME)
Race(Player1,DWARF)
Race(Player1,HALFLING)
~ THEN REPLY #50000 /* ~Если бы я был в состоянии. Но я не могу, так что...~ */ GOTO 7
  IF ~  !Race(Player1,GNOME)
!Race(Player1,DWARF)
!Race(Player1,HALFLING)
~ THEN REPLY #50001 /* ~Я дал тебе шанс быть свободной, но тебе всё ещё мало? Ну уж нет, ты сама по себе.~ */ GOTO 8
  IF ~  OR(3)
Race(Player1,GNOME)
Race(Player1,DWARF)
Race(Player1,HALFLING)
~ THEN REPLY #50001 /* ~Я дал тебе шанс быть свободной, но тебе всё ещё мало? Ну уж нет, ты сама по себе.~ */ GOTO 7
END

IF ~~ THEN BEGIN 7 // from: 5.1 6.1 6.3 6.5
  SAY #50002 /* ~Тогда возьми эти перчатки. Я сдела их сама. Уверена, они тебе подойдут. Ты не найдёшь лучшую пару по эту сторону Вотердипа.~ */
  IF ~~ THEN DO ~GiveItem("BDBRAC03",LastTalkedToBy)
SetGlobal("BD_SDD215_RHONDA","GLOBAL",2)
~ GOTO 9
END

IF ~~ THEN BEGIN 8 // from: 5.0 6.0 6.2 6.4
  SAY #50003 /* ~Хотелось бы иметь что-нибудь, что могла бы дать тебе... Но всё, что у меня есть - эти перчатки. Они выглядят слишком маленькими для твоих рук, и всё же возьми их, хотя бы на удачу.~ */
  IF ~~ THEN DO ~GiveItem("BDBRAC03",LastTalkedToBy)
SetGlobal("BD_SDD215_RHONDA","GLOBAL",2)
~ GOTO 9
END

IF ~~ THEN BEGIN 9 // from: 7.0 8.0
  SAY #50004 /* ~Успехов в твоей миссии. Прощай.~ */
  IF ~~ THEN DO ~AddJournalEntry(52054,INFO)
EscapeArea()
~ EXIT
END

IF ~~ THEN BEGIN 10 // from:
  SAY #50005 /* ~Глинт? Освободительный поход тебя тоже поймал?~ */
  IF ~  Gender(Player1,MALE)
~ THEN EXTERN ~BDGLINTJ~ 47
  IF ~  Gender(Player1,FEMALE)
~ THEN EXTERN ~BDGLINTJ~ 48
END

IF ~~ THEN BEGIN 11 // from:
  SAY #50007 /* ~Ты должен выбираться отсюда, Глинт.~ */
  IF ~~ THEN GOTO 1
END

IF ~~ THEN BEGIN 12 // from:
  SAY #50007 /* ~Ты должен выбираться отсюда, Глинт.~ */
  IF ~~ THEN REPLY #50008 /* ~Ты единственная, которая должна выбираться отсюда, миледи. Это место не безопасно, и оно станет ещё менее безопасным, к тому моменту, когда я покончу с ним.~ */ GOTO 13
  IF ~~ THEN REPLY #50009 /* ~Не может. По крайне мере, пока наша миссия не будет окончена.~ */ GOTO 13
  IF ~~ THEN REPLY #50010 /* ~Он выберется отсюда... после того, как мы покончим с тем, зачем пришли сюда.~ */ GOTO 13
END

IF ~~ THEN BEGIN 13 // from: 12.0 12.1 12.2
  SAY #50011 /* ~Что вы задумали?~ */
  IF ~~ THEN EXTERN ~BDGLINTJ~ 50
  IF ~  OR(2)
GlobalGT("bd_ogres_plot","bd5200",0)
GlobalGT("bd_ogres_chat","bd5200",0)
Global("bd_ogres_hostile","bd5200",0)
~ THEN EXTERN ~BDGLINTJ~ 49
END

IF ~~ THEN BEGIN 14 // from:
  SAY #50013 /* ~Огров? Вы имеете в виду Эйнера и Бетрора?~ [BD50013] */
  IF ~~ THEN REPLY #50014 /* ~Ты знаешь их?~ */ GOTO 15
  IF ~  Global("bd_ogres_plot","bd5200",0)
~ THEN REPLY #50015 /* ~Насколько мне известно, они находятся вниз по лестнице и спорят друг с другом.~ */ GOTO 16
  IF ~~ THEN REPLY #50016 /* ~Меня не интересовали их имена. Ты можешь уговорить их пропустить нас?~ */ GOTO 15
END

IF ~~ THEN BEGIN 15 // from: 14.0 14.2
  SAY #50017 /* ~Конечно. Ты хочешь пройти в Драконье Копьё? Дай мне с ними поговорить, я проведу вас наверх.~ */
  IF ~~ THEN DO ~AddJournalEntry(52053,QUEST)
SetGlobal("BD_SDD215_RHONDA","GLOBAL",1)
SaveLocation("LOCALS","bd_default_loc",[1435.770])
SetGlobal("bd_retreat","locals",1)
~ EXIT
  IF ~  IsValidForPartyDialogue("Corwin")
~ THEN DO ~AddJournalEntry(52053,QUEST)
SetGlobal("BD_SDD215_RHONDA","GLOBAL",1)
SaveLocation("LOCALS","bd_default_loc",[1435.770])
SetGlobal("bd_retreat","locals",1)
~ EXTERN ~BDCORWIJ~ 72
END

IF ~~ THEN BEGIN 16 // from: 14.1
  SAY #50019 /* ~Точно, это Эйнер и Бетрор. Ты хочешь пройти в Драконье Копьё? Дай мне с ними поговорить, я проведу вас наверх.~ [BD50019] */
  IF ~~ THEN DO ~AddJournalEntry(52053,QUEST)
SetGlobal("BD_SDD215_RHONDA","GLOBAL",1)
SaveLocation("LOCALS","bd_default_loc",[1435.770])
SetGlobal("bd_retreat","locals",1)
~ EXIT
  IF ~  IsValidForPartyDialogue("Corwin")
~ THEN DO ~AddJournalEntry(52053,QUEST)
SetGlobal("BD_SDD215_RHONDA","GLOBAL",1)
SaveLocation("LOCALS","bd_default_loc",[1435.770])
SetGlobal("bd_retreat","locals",1)
~ EXTERN ~BDCORWIJ~ 72
END

IF ~~ THEN BEGIN 17 // from:
  SAY #60199 /* ~Тогда вам стоит сходить в подвал замка.~ */
  IF ~~ THEN REPLY #60201 /* ~Как отсюда попасть в подвал?~ */ GOTO 18
  IF ~~ THEN REPLY #60202 /* ~И как интересно мы должны это сделать?~ */ GOTO 18
  IF ~~ THEN REPLY #60203 /* ~Хотеть получить что-то не так здорово, как иметь это.~ */ GOTO 18
END

IF ~~ THEN BEGIN 18 // from: 17.0 17.1 17.2
  SAY #60200 /* ~Вам нужно найти Эйнера и Бетрора, они отведут вас. Проблем было бы больше, если бы не я. Но я с вами, а Эйнер и Бетрор любят меня, впрочем, как и всех остальных. Пойдём, я замолвлю за тебя словечко.~ [BD60200] */
  IF ~~ THEN DO ~AddJournalEntry(52053,QUEST)
SetGlobal("BD_SDD215_RHONDA","GLOBAL",1)
SaveLocation("LOCALS","bd_default_loc",[1435.770])
SetGlobal("bd_retreat","locals",1)
~ EXIT
  IF ~  IsValidForPartyDialogue("Corwin")
~ THEN DO ~AddJournalEntry(52053,QUEST)
SetGlobal("BD_SDD215_RHONDA","GLOBAL",1)
SaveLocation("LOCALS","bd_default_loc",[1435.770])
SetGlobal("bd_retreat","locals",1)
~ EXTERN ~BDCORWIJ~ 72
END

IF ~  Global("BD_SDD215_RHONDA","GLOBAL",1)
See("BDEINER")
Global("bd_ogres_hostile","bd5200",0)
~ THEN BEGIN 19 // from:
  SAY #37737 /* ~Счастливый работник — более продуктивный работник, Бетрор. Это факт. Я могу доказать это цифрами.~ [BD37737] */
  IF ~~ THEN DO ~SetGlobal("BD_SDD215_RHONDA","GLOBAL",2)
~ EXTERN ~BDEINER~ 0
END

IF ~~ THEN BEGIN 20 // from:
  SAY #37739 /* ~Я тут подумала, можешь ли ты оказать мне услугу. Моему двоюродному брату нужно подняться на основание.~ [BD37739] */
  IF ~  NumInPartyAliveGT(2)
~ THEN EXTERN ~BDEINER~ 1
  IF ~  NumInPartyAlive(2)
~ THEN EXTERN ~BDEINER~ 2
END

IF ~~ THEN BEGIN 21 // from:
  SAY #37747 /* ~Хорошо, Глинт. И ты тоже.~ [BD37747] */
  IF ~~ THEN DO ~AddJournalEntry(59793,QUEST)
EscapeArea()
~ EXIT
END

IF ~~ THEN BEGIN 22 // from:
  SAY #37749 /* ~Спасибо, парни.~ */
  IF ~~ THEN EXTERN ~BDEINER~ 4
END
