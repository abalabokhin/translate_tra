// creator  : /tmp/.mount_NearInHPgIKG/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate - Enhanced Edition
// resource : BDCCSAR.DLG
// source   : sod-dlc/Dialog.bif
// dialog   : lang/en_US/dialog.tlk
// dialogF  : lang/en_US/dialogf.tlk

BEGIN ~BDCCSAR~

IF ~  Global("bd_ddd1_scene","BD0072",1)
~ THEN BEGIN 0 // from:
  SAY #67200 /* ~Ты ведь не думаешь, что я действительно умер?~ [BD67200] */
  IF ~~ THEN GOTO 1
END

IF ~~ THEN BEGIN 1 // from: 0.0
  SAY #67201 /* ~Между нами, тобой и мной, есть связь, которую не сможет разорвать даже самый острый клинок. Связь, закаленная в крови, ненависти и смерти.~ [BD67201] */
  IF ~~ THEN GOTO 2
END

IF ~~ THEN BEGIN 2 // from: 1.0
  SAY #67202 /* ~Я держал Побережье Меча за горло. Оно извивалось и визжало в моей хватке, а затем... ТЫ.~ [BD67202] */
  IF ~~ THEN GOTO 3
END

IF ~~ THEN BEGIN 3 // from: 2.0
  SAY #67203 /* ~Я должен был убить тебя, как и многих других. Но что-то остановило мою руку, слабость, которую я никогда не знал раньше.~ [BD67203] */
  IF ~~ THEN DO ~StartCutSceneMode()
StartCutSceneEx("bdddd1b",TRUE)
~ EXIT
END

IF ~  Global("bd_ddd1_scene","BD0072",2)
Gender(Player1,MALE)
~ THEN BEGIN 4 // from:
  SAY #67204 /* ~Мы одно целое, брат мой? Одна душа в двух телах, дети Владыки Убийств?~ [BD67204] */
  IF ~~ THEN GOTO 6
END

IF ~  Global("bd_ddd1_scene","BD0072",2)
Gender(Player1,FEMALE)
~ THEN BEGIN 5 // from:
  SAY #34895 /* ~Мы одно целое, сестра моя? Одна душа в двух телах, дети Владыки Убийств?~ [BD34895] */
  IF ~~ THEN GOTO 6
END

IF ~~ THEN BEGIN 6 // from: 4.0 5.0
  SAY #67205 /* ~Мы никогда не исчезнем, ты и я. Даже после смерти.~ [BD67205] */
  IF ~~ THEN REPLY #67206 /* ~Докажи, если сможешь. Однажды я тебя сразил<PRO_HIMHER>. И сделаю это снова.~ */ EXTERN ~BDCCIRE~ 0
  IF ~~ THEN REPLY #67207 /* ~Всё закончилось, брат. С меня хватит мести.~ */ EXTERN ~BDCCIRE~ 1
  IF ~~ THEN REPLY #67208 /* ~Ты всего лишь прах. Возвращайся туда, откуда пришёл, и больше не беспокой меня.~ */ EXTERN ~BDCCIRE~ 2
END
