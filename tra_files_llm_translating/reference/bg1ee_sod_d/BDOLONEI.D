// creator  : /tmp/.mount_NearInHPgIKG/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate - Enhanced Edition
// resource : BDOLONEI.DLG
// source   : sod-dlc/Dialog.bif
// dialog   : lang/en_US/dialog.tlk
// dialogF  : lang/en_US/dialogf.tlk

BEGIN ~BDOLONEI~

IF ~  AreaCheck("bd2000")
~ THEN BEGIN 0 // from:
  SAY #59749 /* ~Что?~ [BD59749] */
  IF ~~ THEN GOTO 1
  IF ~  IsValidForPartyDialogue("corwin")
GlobalLT("bd_plot","global",240)
~ THEN EXTERN ~BDCORWIJ~ 117
END

IF ~~ THEN BEGIN 1 // from: 0.0
  SAY #59751 /* ~Ну?~ */
  IF ~~ THEN REPLY #59752 /* ~Я ошибся. Я принял тебя за другого.~ */ GOTO 2
  IF ~~ THEN REPLY #59753 /* ~Я слышал, ты меня ищешь, волшебник. Так вот он я, перед тобой. Если ты хочешь драки, ты её получишь.~ */ GOTO 3
  IF ~~ THEN REPLY #59754 /* ~Моё имя <CHARNAME>. Я здесь, чтобы убить тебя и всех, кто участвует в этом Освободительном походе.~ */ GOTO 3
END

IF ~~ THEN BEGIN 2 // from: 1.0
  SAY #59755 /* ~Тогда - прочь.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 3 // from: 1.1 1.2
  SAY #59756 /* ~Это ублюдок Баала! Ко мне, освободители! Взять их живыми!~ [BD59756] */
  IF ~~ THEN DO ~SetGlobal("BD_Proud_of_Yourself","GLOBAL",1)
SetGlobal("bd_enemy_gone_hostile","bd2000",1)
Enemy()
~ EXIT
END

IF ~~ THEN BEGIN 4 // from:
  SAY #59757 /* ~Я узнал тебя. Но никто больше не сможет этого сделать, когда я сожгу твои кости в пепел. Освободители! Ко мне!~ [BD59757] */
  IF ~~ THEN DO ~SetGlobal("bd_enemy_gone_hostile","bd2000",1)
Enemy()
~ EXIT
END

IF ~~ THEN BEGIN 5 // from:
  SAY #36859 /* ~<CHARNAME>? Здесь?~ */
  IF ~~ THEN EXTERN ~BDBARGHE~ 29
END

IF ~~ THEN BEGIN 6 // from:
  SAY #65943 /* ~<CHARNAME>? Здесь?~ */
  IF ~~ THEN EXTERN ~BDBARGHE~ 31
END

IF ~~ THEN BEGIN 7 // from:
  SAY #36883 /* ~Нет. Ты не можешь. Каэлар...~ [BD36883] */
  IF ~~ THEN EXTERN ~BDBARGHE~ 33
END

IF ~~ THEN BEGIN 8 // from:
  SAY #36885 /* ~Их присутствие всё меняет. Ты не понимаешь. Ты не можешь так поступить.~ [BD36885] */
  IF ~~ THEN EXTERN ~BDBARGHE~ 34
END

IF ~~ THEN BEGIN 9 // from:
  SAY #36887 /* ~Конечно, милорд.~ [BD36887] */
  IF ~~ THEN DO ~ActionOverride("cutspy",DestroySelf())
~ EXTERN ~BDBFORT2~ 0
END

IF ~~ THEN BEGIN 10 // from:
  SAY #36988 /* ~Будь ты проклят, Баргест. Ты не понимаешь. У Леди есть планы на их счет.~ [BD36988] */
  IF ~~ THEN EXTERN ~BDBARGHE~ 38
END

IF ~~ THEN BEGIN 11 // from:
  SAY #36990 /* ~Нет!~ [BD36990] */
  IF ~~ THEN DO ~StartCutSceneMode()
ActionOverride(Player1,FaceObject("bdolonei"))
StartCutSceneEx("bdcut25",FALSE)
~ EXIT
END

IF ~~ THEN BEGIN 12 // from:
  SAY #37194 /* ~Это же спасите<PRO_SONDAUGHTER> Врат Балдура! Хватайте <PRO_HIMHER> сейчас же, во имя Каэлар! Приведите <PRO_HIMHER> живьем!~ */
  IF ~~ THEN DO ~SetGlobal("bd_enemy_gone_hostile","bd2000",1)
SetGlobal("bd_bridgefort_plot","global",24)
SetGlobal("bd_bf_attack","global",10)
AddJournalEntry(58037,QUEST_DONE)
Enemy()
~ EXIT
END

IF ~~ THEN BEGIN 13 // from:
  SAY #37203 /* ~Убейте <PRO_HIMHER> и отрежьте язык!~ */
  IF ~~ THEN DO ~SetGlobal("bd_enemy_gone_hostile","bd2000",1)
SetGlobal("bd_bridgefort_plot","global",24)
SetGlobal("bd_bf_attack","global",10)
AddJournalEntry(58037,QUEST_DONE)
Enemy()
~ EXIT
END
