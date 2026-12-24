// creator  : /tmp/.mount_NearInHPgIKG/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate - Enhanced Edition
// resource : MERSIL.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : lang/en_US/dialogf.tlk

BEGIN ~MERSIL~

IF ~~ THEN BEGIN 0 // from:
  SAY #786 /* ~Приветствуем тебя, Силке. Мы пришли, как ты и просила, и у нас есть...~ */
  IF ~~ THEN EXTERN ~CUTSILK~ 1
END

IF ~~ THEN BEGIN 1 // from:
  SAY #787 /* ~О чём ты говоришь? Мы принесли драгоценные камни, которые...~ */
  IF ~~ THEN EXTERN ~CUTSILK~ 2
END

IF ~  StateCheck(Myself,STATE_CHARMED)
Global("SilkeFightOver","GLOBAL",0)
~ THEN BEGIN 2 // from:
  SAY #788 /* ~Помогите, кто-то должен остановить эту кровожадную ведьму.~ */
  IF ~~ THEN EXIT
END

IF ~  StateCheck(Myself,STATE_CHARMED)
Global("SilkeFightOver","GLOBAL",1)
~ THEN BEGIN 3 // from:
  SAY #6300 /* ~Я много чего слышал в последнее время. Железа, похоже, не достать, а всё из-за бандитов и плохой руды из Нашкеля. Кажется, между Вратами Балдура и Амном назревает конфликт. Я даже не удивлюсь, если между ними вспыхнет война.~ */
  IF ~~ THEN JOURNAL #27264 /* ~Неприятности в регионе
Под воздействием очарования торговец рассказал мне что-то невнятное о нехватке железа, бандитах и возможной войне.~ */ EXIT
  IF ~  GlobalGT("chapter","GLOBAL",2)
~ THEN EXIT
END

IF ~  Global("TalkedToMerchant","GLOBAL",0)
Global("SilkeFightOver","GLOBAL",1)
~ THEN BEGIN 4 // from:
  SAY #6301 /* ~Мы благодарны тебе за спасение от этой злой ведьмы, иначе она убила бы нас. Вот, возьми это в знак нашей признательности.~ */
  IF ~~ THEN DO ~SetGlobal("TalkedToMerchant","GLOBAL",1)
GiveItemCreate("POTN24",LastTalkedToBy,1,0,0)
ActionOverride("Merchant1",EscapeAreaDestroy(5))
ActionOverride("Merchant2",EscapeAreaDestroy(5))
ActionOverride("Merchant3",EscapeAreaDestroy(5))
~ EXIT
END

IF ~~ THEN BEGIN 5 // from:
  SAY #9161 /* ~После такого поступка тебе нет оправдания! Убирайся!~ */
  IF ~~ THEN EXIT
END
