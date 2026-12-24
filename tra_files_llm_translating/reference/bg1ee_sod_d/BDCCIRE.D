// creator  : /tmp/.mount_NearInHPgIKG/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate - Enhanced Edition
// resource : BDCCIRE.DLG
// source   : sod-dlc/Dialog.bif
// dialog   : lang/en_US/dialog.tlk
// dialogF  : lang/en_US/dialogf.tlk

BEGIN ~BDCCIRE~

IF ~~ THEN BEGIN 0 // from:
  SAY #67209 /* ~Цикл продолжился. Интересно.~ [BD67209] */
  IF ~~ THEN GOTO 3
END

IF ~~ THEN BEGIN 1 // from:
  SAY #67210 /* ~Ты серьёзно? В конце концов месть, это всё, что тебе останется.~ [BD67210] */
  IF ~~ THEN GOTO 3
END

IF ~~ THEN BEGIN 2 // from:
  SAY #67211 /* ~Ты ничего из этого не понял, не так ли?~ [BD67211] */
  IF ~~ THEN GOTO 3
END

IF ~~ THEN BEGIN 3 // from: 0.0 1.0 2.0
  SAY #67212 /* ~Теперь ты видишь?~ [BD67212] */
  IF ~~ THEN DO ~StartCutSceneMode()
StartCutSceneEx("bdddd1c",TRUE)
~ EXIT
END

IF ~~ THEN BEGIN 4 // from:
  SAY #67291 /* ~Ты видишь это сейчас? Смерть твое наследие. Она следует за тобой.~ */
  IF ~~ THEN DO ~StartCutSceneMode()
StartCutSceneEx("bdddd1ab",TRUE)
~ EXIT
END

IF ~  Global("bd_ddd1a_scene","BD0072",2)
~ THEN BEGIN 5 // from:
  SAY #67292 /* ~Даже в смерти есть связь между вами, связь крови, насилия, смерти. Если бы у тебя была сила, ты бы разорвал эту связь?~ */
  IF ~~ THEN GOTO 6
END

IF ~~ THEN BEGIN 6 // from: 5.0
  SAY #67293 /* ~Продолжай. Есть только один способ покончить с этим.~ */
  IF ~~ THEN REPLY #67294 /* ~Один раз я убил Саревока. Я могу сделать это снова.~ */ GOTO 7
  IF ~~ THEN REPLY #67295 /* ~Я не мой брат. Я исполнил свою месть.~ */ GOTO 8
  IF ~~ THEN REPLY #67296 /* ~Его конец пришёл и ушёл. Верните его туда, откуда он пришел.~ */ GOTO 9
END

IF ~~ THEN BEGIN 7 // from: 6.0
  SAY #67209 /* ~Цикл продолжился. Интересно.~ [BD67209] */
  IF ~~ THEN GOTO 10
END

IF ~~ THEN BEGIN 8 // from: 6.1
  SAY #67210 /* ~Ты серьёзно? В конце концов месть, это всё, что тебе останется.~ [BD67210] */
  IF ~~ THEN GOTO 10
END

IF ~~ THEN BEGIN 9 // from: 6.2
  SAY #67211 /* ~Ты ничего из этого не понял, не так ли?~ [BD67211] */
  IF ~~ THEN GOTO 10
END

IF ~~ THEN BEGIN 10 // from: 7.0 8.0 9.0
  SAY #67212 /* ~Теперь ты видишь?~ [BD67212] */
  IF ~~ THEN DO ~StartCutSceneMode()
StartCutSceneEx("bdddd1ac",TRUE)
~ EXIT
END

IF ~~ THEN BEGIN 11 // from:
  SAY #67221 /* ~Сделай, как она просит. После всего, что ты натворил, всего, через что заставил её пройти, ты должен ей это.~ [BD67221] */
  IF ~~ THEN REPLY #67222 /* ~Если это то, чего ты хочешь, Имоен... я сделаю это. Для тебя.~ */ GOTO 13
  IF ~~ THEN REPLY #67223 /* ~Никогда! Этого не будет.~ */ GOTO 12
  IF ~~ THEN REPLY #67224 /* ~Я сделаю это, причём с удовольствием. Она мне никогда не нравилась.~ */ GOTO 14
END

IF ~~ THEN BEGIN 12 // from: 11.1
  SAY #67225 /* ~Возможно она погибнет не от твоей руки, но погибнет. Этого нельзя отрицать.~ [BD67225] */
  IF ~~ THEN GOTO 15
END

IF ~~ THEN BEGIN 13 // from: 11.0
  SAY #67226 /* ~Мудрый выбор.~ [BD67226] */
  IF ~~ THEN GOTO 15
END

IF ~~ THEN BEGIN 14 // from: 11.2
  SAY #67227 /* ~Любопытно.~ [BD67227] */
  IF ~~ THEN GOTO 15
END

IF ~~ THEN BEGIN 15 // from: 12.0 13.0 14.0
  SAY #67228 /* ~Как ты себя чувствуешь?~ [BD67228] */
  IF ~~ THEN DO ~StartCutSceneMode()
StartCutSceneEx("bdddd2c",TRUE)
~ EXIT
END

IF ~  Global("bd_ddd3_scene","BD0072",2)
~ THEN BEGIN 16 // from:
  SAY #67232 /* ~Ты видишь, <CHARNAME>? Теперь ты понимаешь?~ [BD67232] */
  IF ~  Dead("corwin")
~ THEN EXTERN ~BDCCCOR~ 2
  IF ~  !Dead("corwin")
~ THEN EXTERN ~BDCCCOR~ 3
END

IF ~~ THEN BEGIN 17 // from:
  SAY #67238 /* ~Ты не можешь отказаться. Слишком поздно для этого.~ [BD67238] */
  IF ~~ THEN GOTO 20
END

IF ~~ THEN BEGIN 18 // from:
  SAY #67239 /* ~Многое ещё предстоит сделать.~ [BD67239] */
  IF ~~ THEN GOTO 20
END

IF ~~ THEN BEGIN 19 // from:
  SAY #67240 /* ~Понимания не требуется. Ты вынужден.~ [BD67240] */
  IF ~~ THEN GOTO 20
END

IF ~~ THEN BEGIN 20 // from: 17.0 18.0 19.0
  SAY #67241 /* ~Давай попробуем ещё раз.~ [BD67241] */
  IF ~~ THEN DO ~StartCutSceneMode()
StartCutSceneEx("bdddd3c",TRUE)
~ EXIT
END

IF ~  Global("bd_ddd4_scene","BD0072",2)
~ THEN BEGIN 21 // from:
  SAY #67244 /* ~Не бывает победы без жертв. Что ты готов потерять, <CHARNAME>? Ты готов кем-нибудь пожертвовать?~ [BD67244] */
  IF ~~ THEN REPLY #67245 /* ~Что бы я ни потерял, я буду служить праведному делу.~ */ GOTO 22
  IF ~~ THEN REPLY #67246 /* ~Должен быть другой путь.~ */ GOTO 24
  IF ~~ THEN REPLY #67247 /* ~Я скорее умру, прежде чем потеряю ещё кого-нибудь.~ */ GOTO 23
END

IF ~~ THEN BEGIN 22 // from: 21.0
  SAY #67248 /* ~Легко это утверждать, но это мало что значит, если не проверено. Правду можно узнать только в суровом испытании.~ [BD67248] */
  IF ~~ THEN GOTO 25
END

IF ~~ THEN BEGIN 23 // from: 21.2
  SAY #67249 /* ~Тогда сражайся и прокладывай себе путь по жизни. Цепляйся за прошлое, как ребенок за титьку своей матери. Ты борешься с неизбежным.~ [BD67249] */
  IF ~~ THEN GOTO 25
END

IF ~~ THEN BEGIN 24 // from: 21.1
  SAY #67250 /* ~Ты можешь идти по единственному пути. Страшные последствия ждут тех, кто пытается найти другой путь. Поверь мне. Я говорю из опыта.~ [BD67250] */
  IF ~~ THEN GOTO 25
END

IF ~~ THEN BEGIN 25 // from: 22.0 23.0 24.0
  SAY #67251 /* ~Ты не хочешь принимать свою судьбу. Но в конечном счёте ты её примешь. Ты больше ничего не можешь сделать.~ [BD67251] */
  IF ~~ THEN DO ~StartCutSceneMode()
StartCutSceneEx("bdddd4c",TRUE)
~ EXIT
END
