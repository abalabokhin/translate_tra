// creator  : /tmp/.mount_NearInHPgIKG/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate - Enhanced Edition
// resource : BDAUZIEL.DLG
// source   : sod-dlc/Dialog.bif
// dialog   : lang/en_US/dialog.tlk
// dialogF  : lang/en_US/dialogf.tlk

BEGIN ~BDAUZIEL~

IF ~~ THEN BEGIN 0 // from:
  SAY #60347 /* ~«Спецподразделение». Благодаря этому названию кажется, что обычный удар в спину - занятие эффектное и привлекательное. Андрус, что там с нашим врагом?~ */
  IF ~~ THEN EXTERN ~BDANDRUS~ 5
END

IF ~~ THEN BEGIN 1 // from:
  SAY #69151 /* ~«Спецподразделение». Это название воров, колющих в спину, звучит так гламурно...~ */
  IF ~~ THEN EXTERN ~BDGARRUS~ 5
  IF ~  Global("bd_battle_team5","global",0)
~ THEN EXTERN ~BDGARRUS~ 3
END

IF ~~ THEN BEGIN 2 // from:
  SAY #60359 /* ~Мы готовы следовать твоим командам, <CHARNAME>, но тролли в разы превосходят нас в размерах, и, по моему скромному мнению, тыкать в них ножом - не самый эффективный способ одолеть их.~ */
  IF ~  Global("bd_sdd305_rhynwis_aiding","global",0)
~ THEN REPLY #60360 /* ~Мне не нужны отговорки, Аузиэль. Делай, как я сказал!~ */ DO ~SetGlobal("bd_battle_team3","global",12)
~ GOTO 3
  IF ~  !Global("bd_sdd305_rhynwis_aiding","global",0)
~ THEN REPLY #60360 /* ~Мне не нужны отговорки, Аузиэль. Делай, как я сказал!~ */ DO ~SetGlobal("bd_battle_team3","global",12)
~ GOTO 4
  IF ~  Global("bd_battle_team6","global",0)
~ THEN REPLY #69160 /* ~Отлично. Слуги Колдхерта, покажите этим троллям, на что способны настоящие монстры. Уничтожьте их!~ */ DO ~SetGlobal("bd_battle_team6","global",12)
~ EXTERN ~BDANDRUS~ 7
  IF ~  Global("bd_battle_team5","global",0)
~ THEN REPLY #69159 /* ~Отлично. Слуги Думатойна, готовьте сталь и заклинания - мы убьём троллей.~ */ DO ~SetGlobal("bd_battle_team5","global",12)
~ EXTERN ~BDDEEP~ 0
  IF ~~ THEN REPLY #60361 /* ~Это верно. Гаррус, держи огненные стрелы твоих лучников наготове - мы будем сражаться с троллями.~ */ DO ~SetGlobal("bd_achievement_option","global",1)
SetGlobal("bd_battle_team1","global",12)
~ EXTERN ~BDGARRUS~ 8
  IF ~~ THEN REPLY #60362 /* ~Ты прав. Мордаус, ты и твои боевые маги идут со мной.~ */ DO ~SetGlobal("bd_battle_team4","global",12)
~ EXTERN ~BDMORDAU~ 0
  IF ~~ THEN REPLY #60363 /* ~Тогда Стайсич. Бери своих убийц волшебников и помогите мне разобраться с этими монстрами.~ */ DO ~SetGlobal("bd_battle_team2","global",12)
~ EXTERN ~BDSTYSIC~ 0
END

IF ~~ THEN BEGIN 3 // from: 2.0
  SAY #60364 /* ~Вы слышали <PRO_HIMHER>, парни. Сделаем это.~ */
  IF ~~ THEN EXTERN ~BDANDRUS~ 7
END

IF ~~ THEN BEGIN 4 // from: 2.1
  SAY #60365 /* ~Кстати, я должна сказать, что Ринвис послала нам на подмогу людей из своей жалкой воровской гильдии. Похоже, ты внушил ей страх перед богами. Они здесь и готовы к атаке. Так давай сделаем это!~ */
  IF ~~ THEN EXTERN ~BDANDRUS~ 7
END

IF ~~ THEN BEGIN 5 // from:
  SAY #60392 /* ~Если так надо... По твоей команде мы атакуем.~ */
  IF ~~ THEN DO ~SetGlobal("bd_battle","global",22)
StartCutSceneMode()
StartCutSceneEx("bdcut40c",TRUE)
~ EXIT
END

IF ~~ THEN BEGIN 6 // from:
  SAY #60428 /* ~Пора освободителям отведать нашей стали. По твоей команде мы атакуем.~ */
  IF ~~ THEN DO ~SetGlobal("bd_battle","global",32)
StartCutSceneMode()
StartCutSceneEx("bdcut40d",TRUE)
~ EXIT
END

IF ~~ THEN BEGIN 7 // from:
  SAY #60440 /* ~Бейте их!~ */
  IF ~~ THEN EXIT
END

IF ~  AreaCheck("bd3000")
!Global("bd_battle","global",0)
~ THEN BEGIN 8 // from:
  SAY #62612 /* ~Мои ребята готовы - просто скажи, какие спины надо продырявить.~ */
  IF ~~ THEN EXIT
END
