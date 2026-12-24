// creator  : /tmp/.mount_NearInHPgIKG/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate - Enhanced Edition
// resource : BDYAROK.DLG
// source   : sod-dlc/Dialog.bif
// dialog   : lang/en_US/dialog.tlk
// dialogF  : lang/en_US/dialogf.tlk

BEGIN ~BDYAROK~

IF ~  Global("bd_battle","global",12)
~ THEN BEGIN 0 // from:
  SAY #60367 /* ~Убейте их всех! А если они выживут, задавите их своим натиском!~ */
  IF ~~ THEN REPLY #60368 /* ~Стой, огр! Ты постарался на славу, раз смог продвинуться так далеко, но, даю слово, дальше ты не пройдёшь!~ */ GOTO 3
  IF ~  Global("bd_battle_team3","global",13)
~ THEN REPLY #60369 /* ~Аузиэль! В атаку!~ */ GOTO 1
  IF ~  Global("bd_battle_team1","global",13)
~ THEN REPLY #60370 /* ~Лучники! Огненными стрелами по троллям, пли!~ */ EXTERN ~BDWAVE11~ 0
  IF ~  Global("bd_battle_team4","global",13)
~ THEN REPLY #60371 /* ~Боевые маги! Покажите этим монстрам силу магии!~ */ EXTERN ~BDWAVE11~ 1
  IF ~  Global("bd_battle_team2","global",13)
~ THEN REPLY #60372 /* ~Стайсич! Руби этих монстров!~ */ GOTO 2
  IF ~  Global("bd_battle_team5","global",13)
~ THEN REPLY #69165 /* ~Слуги Думатойна, убить этих зверей!~ */ GOTO 3
  IF ~  Global("bd_battle_team6","global",13)
~ THEN REPLY #69166 /* ~Слуги Колдхерта, убить этих монстров! Никого не оставлять в живых!~ */ GOTO 3
  IF ~~ THEN REPLY #60373 /* ~О, простите, кажется, я свернул не туда. Я уже ухожу.~ */ GOTO 3
  IF ~~ THEN REPLY #60374 /* ~Ну как вам это нравится, твари? Вы падёте ещё до того, как бой окончится!~ */ GOTO 3
END

IF ~~ THEN BEGIN 1 // from: 0.1
  SAY #60375 /* ~Что это?~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 2 // from: 0.4
  SAY #60378 /* ~Глупцы! Вы только затупите свои мечи, пытаясь убить орду троллей, и в конце они всё равно сожрут вас!~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 3 // from: 0.0 0.5 0.6 0.7 0.8
  SAY #60379 /* ~Убейте их! Убейте всех, кто восстал против света Каэлар!~ */
  IF ~~ THEN EXIT
END
