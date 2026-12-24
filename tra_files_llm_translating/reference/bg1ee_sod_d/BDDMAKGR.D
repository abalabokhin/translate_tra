// creator  : /tmp/.mount_NearInHPgIKG/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate - Enhanced Edition
// resource : BDDMAKGR.DLG
// source   : sod-dlc/Dialog.bif
// dialog   : lang/en_US/dialog.tlk
// dialogF  : lang/en_US/dialogf.tlk

BEGIN ~BDDMAKGR~

IF ~~ THEN BEGIN 0 // from:
  SAY #47336 /* ~Я с тобой, Гар. Я тоже хочу знать, что происходит.~ [BD47336] */
  IF ~~ THEN EXTERN ~BDMKHIIJ~ 24
END

IF ~~ THEN BEGIN 1 // from:
  SAY #47337 /* ~Убьёшь нас во второй раз...? А, не, не-не-не. Дурной Глаз - мы мертвы.~ [BD47337] */
  IF ~~ THEN EXTERN ~BDRGOSZ~ 1
END

IF ~~ THEN BEGIN 2 // from:
  SAY #47368 /* ~Мы должны рассказать ей, Гар. Мне не нравится, как она смотрит на нас.~ [BD47368] */
  IF ~~ THEN EXTERN ~BDGARFOU~ 4
END

IF ~~ THEN BEGIN 3 // from:
  SAY #47378 /* ~Итак, как мы умерли? Я помню, как целая куча орала и потом... ничего.~ [BD47378] */
  IF ~~ THEN EXTERN ~BDSOTDAR~ 4
END

IF ~~ THEN BEGIN 4 // from:
  SAY #47384 /* ~Гар? Это правда? Ты... ты убил меня...?~ [BD47384] */
  IF ~~ THEN EXTERN ~BDGARFOU~ 5
END

IF ~  Global("BD_SDD221","GLOBAL",4)
~ THEN BEGIN 5 // from:
  SAY #47399 /* ~Пощады! Пожалуйста, помилуй!~ [BD47399] */
  IF ~~ THEN REPLY #47400 /* ~Ты мёртв, гоблин. Возвращайся туда, откуда пришёл.~ */ GOTO 6
  IF ~  IsValidForPartyDialogue("MKHIIN")
~ THEN REPLY #47401 /* ~М'Кхиин? Тебе решать. Проявим мы милосердие или покончим с ними раз и навсегда?~ */ EXTERN ~BDMKHIIJ~ 36
  IF ~~ THEN REPLY #47402 /* ~Я покажу вам такое же милосердие, какое вы показали нам!~ */ GOTO 8
  IF ~~ THEN REPLY #47404 /* ~Не может быть милосердия таким, как вы.~ */ EXTERN ~BDRGOSZ~ 9
END

IF ~~ THEN BEGIN 6 // from: 5.0
  SAY #47405 /* ~Мы уйдём, просто... перестань причинять нам боль. Мы достаточно страдали, когда были живы. Не нужно страдать теперь.~ [BD47405] */
  IF ~~ THEN DO ~StartCutSceneMode()
SetGlobal("BD_SDD221","GLOBAL",5)
StartCutSceneEx("BDCUT222",FALSE)
AddJournalEntry(56508,INFO)
~ EXIT
END

IF ~~ THEN BEGIN 7 // from:
  SAY #47408 /* ~Мы спрятали вещи недалеко отсюда - в кустах к северо-западу от моста. Ничего подходящего для тебя, но идеально для гоблина.~ [BD47408] */
  IF ~  IsValidForPartyDialogue("MKHIIN")
~ THEN REPLY #47409 /* ~Вам они точно больше не нужны. Благодарю.~ */ EXTERN ~BDMKHIIJ~ 39
  IF ~  IsValidForPartyDialogue("MKHIIN")
~ THEN REPLY #47411 /* ~Мы будем иметь это в виду. И что же нам с ними теперь сделать, М'Кхиин?~ */ EXTERN ~BDMKHIIJ~ 38
  IF ~  IsValidForPartyDialogue("MKHIIN")
~ THEN REPLY #47412 /* ~Возможно, вы правы. Покончи с ними, М'Кхиин.~ */ GOTO 9
END

IF ~~ THEN BEGIN 8 // from: 5.2
  SAY #47446 /* ~Неа, ну же, чуть больше, чем ЭТО...~ [BD47446] */
  IF ~~ THEN EXTERN ~BDRGOSZ~ 9
  IF ~  IsValidForPartyDialogue("MKHIIN")
~ THEN EXTERN ~BDMKHIIJ~ 36
END

IF ~~ THEN BEGIN 9 // from: 7.2
  SAY #47447 /* ~Ах, неа, ну же...~ [BD47447] */
  IF ~~ THEN DO ~StartCutSceneMode()
SetGlobal("BD_SDD221","GLOBAL",5)
StartCutSceneEx("BDCUT223",FALSE)
~ EXIT
END
