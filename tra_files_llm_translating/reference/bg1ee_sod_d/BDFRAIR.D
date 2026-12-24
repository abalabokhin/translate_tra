// creator  : /tmp/.mount_NearInHPgIKG/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate - Enhanced Edition
// resource : BDFRAIR.DLG
// source   : sod-dlc/Dialog.bif
// dialog   : lang/en_US/dialog.tlk
// dialogF  : lang/en_US/dialogf.tlk

BEGIN ~BDFRAIR~

IF ~~ THEN BEGIN 0 // from:
  SAY #43667 /* ~Успокойся, Каллан. Я помогу Роарку.~ */
  IF ~~ THEN DO ~SetGlobal("bd_205_status","global",2)
SetGlobal("bd_205_frair_heals_roark","global",1)
~ EXIT
END

IF ~~ THEN BEGIN 1 // from:
  SAY #43679 /* ~Что это такое, камень обёрнут в послание? Что там написано?~ */
  IF ~~ THEN EXTERN ~BDBFORT4~ 7
END

IF ~~ THEN BEGIN 2 // from:
  SAY #43687 /* ~Такого языка я раньше не встречал, а повидал я их больше, чем хотелось бы.~ */
  IF ~~ THEN GOTO 3
  IF ~  IsValidForPartyDialogue("Corwin")
~ THEN EXTERN ~BDCORWIJ~ 51
END

IF ~~ THEN BEGIN 3 // from: 2.0
  SAY #43689 /* ~Отнеси свиток волшебнику Винану Хессу, он на нижнем уровне форта. Если кто-то здесь и сможет перевести сообщение, так это он.~ */
  IF ~~ THEN EXIT
END

IF ~  True()
~ THEN BEGIN 4 // from:
  SAY #46847 /* ~Приятно познакомиться. Как тебе наш маленький форт?~ */
  IF ~~ THEN REPLY #46848 /* ~Он в лучшем состоянии, чем я ожидал, учитывая действия Освободительного похода.~ */ GOTO 6
  IF ~~ THEN REPLY #70429 /* ~Мне нужно лечение. Ты можешь мне помочь?~ */ GOTO 8
  IF ~~ THEN REPLY #46850 /* ~Я проводил время в худших местах. Но не долго.~ */ GOTO 7
  IF ~~ THEN REPLY #46851 /* ~Разочаровывающе. Он больше не может противостоять Освободительному походу.~ */ GOTO 5
  IF ~  CheckStatGT(Player1,13,WIS)
~ THEN REPLY #46852 /* ~Неоправданно, во всех смыслах этого слова.~ */ GOTO 5
END

IF ~~ THEN BEGIN 5 // from: 4.3 4.4
  SAY #46853 /* ~Я боюсь, вы правы...но я надеюсь что вы ошибаетесь. Если я могу вам чем-то помочь, пожалуйста, дайте мне знать.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 6 // from: 4.0
  SAY #46854 /* ~За это мы должны поблагодарить Кхалида. Без него мы бы давно пали. Если я могу вам чем-то помочь, пожалуйста, дайте мне знать.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 7 // from: 4.2
  SAY #46856 /* ~Сейчас трудные времена. Мы делаем все, что в наших силах, в сложившихся обстоятельствах. Что ж, мне лучше вернуться к своим обязанностям. Если я могу вам чем-то помочь, пожалуйста, дайте мне знать.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 8 // from: 4.1
  SAY #70430 /* ~Конечно. Благословение Владыки Утра осенит тебя, дитя.~ */
  IF ~~ THEN DO ~StartStore("bdfrair",LastTalkedToBy)
~ EXIT
END
