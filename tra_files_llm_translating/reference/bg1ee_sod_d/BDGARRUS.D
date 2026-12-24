// creator  : /tmp/.mount_NearInHPgIKG/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate - Enhanced Edition
// resource : BDGARRUS.DLG
// source   : sod-dlc/Dialog.bif
// dialog   : lang/en_US/dialog.tlk
// dialogF  : lang/en_US/dialogf.tlk

BEGIN ~BDGARRUS~

IF ~~ THEN BEGIN 0 // from:
  SAY #60342 /* ~Милорд. Пока военачальники командуют армией, ты можешь командовать нами для защиты лагеря.~ */
  IF ~~ THEN GOTO 1
END

IF ~~ THEN BEGIN 1 // from: 0.0
  SAY #65400 /* ~Андрус сообщит тебе о продвижении войск противника. Когда она это сделает, ты сможешь взять один из наших отрядов себе в подмогу. Постарайтесь мыслить стратегически. Мы поможем, чем сможем.~ */
  IF ~~ THEN REPLY #60343 /* ~Отлично. Расскажи мне вкратце о силах, которые есть у меня в распоряжении.~ */ GOTO 2
  IF ~~ THEN REPLY #60344 /* ~Хотите, чтобы я командовал вами? Ну, дело ваше. Ладно, рассказывайте, кто есть кто?~ */ GOTO 2
  IF ~~ THEN REPLY #60345 /* ~Мне не нужна твоя помощь, только войска.~ */ GOTO 2
END

IF ~~ THEN BEGIN 2 // from: 1.0 1.1 1.2
  SAY #60346 /* ~Кроме лучников я дам тебе отряд убийц волшебников, одно подразделение боевых магов и... ну, давай назовём их «спецподразделением».~ */
  IF ~~ THEN EXTERN ~BDAUZIEL~ 0
  IF ~  OR(2)
Global("bd_battle_team5","global",0)
Global("bd_battle_team6","global",0)
~ THEN EXTERN ~BDAUZIEL~ 1
END

IF ~~ THEN BEGIN 3 // from:
  SAY #69152 /* ~Группа дварфов вошла в лагерь незадолго до штурма. Они сказали, что откликнулись на твой призыв о помощи против Освободительного похода.~ */
  IF ~~ THEN GOTO 4
END

IF ~~ THEN BEGIN 4 // from: 3.0
  SAY #69153 /* ~Похоже, что присутствие героя Врат Балдура приносит дивиденды. Андрус, что там у нас с врагом?~ */
  IF ~~ THEN DO ~AddJournalEntry(69162,INFO)
ReputationInc(1)
~ EXTERN ~BDANDRUS~ 5
END

IF ~~ THEN BEGIN 5 // from:
  SAY #69154 /* ~Ещё одна вещь. Незадолго до твоего возвращения группа нежити приблизилась к лагерю. Мы послали отряд солдат уничтожить их... всё пошло не так, но монстры их пощадили. Они сказали, что их хозяин, лич из окрестностей Врат Балдура, послал их сюда, чтобы помочь тебе в битве с Каэлар.~ */
  IF ~~ THEN GOTO 6
END

IF ~~ THEN BEGIN 6 // from: 5.0
  SAY #69155 /* ~Торсин де Ленси сказал, что мы не должны отказываться от любой помощи, и, я думаю, он в этом прав, но всё же... Это тревожит.~ */
  IF ~~ THEN GOTO 7
END

IF ~~ THEN BEGIN 7 // from: 6.0
  SAY #69156 /* ~Большая часть наших войск сдерживает вражеские силы у Драконьего Копья, поэтому наши новые... союзники... были отправлены защищать лагерь, да помогут нам боги. Кстати, Андрус, что там у нас с врагом?~ */
  IF ~~ THEN DO ~AddJournalEntry(69163,INFO)
ReputationInc(-1)
~ EXTERN ~BDANDRUS~ 5
END

IF ~~ THEN BEGIN 8 // from:
  SAY #60357 /* ~Мы с тобой.~ */
  IF ~~ THEN EXTERN ~BDANDRUS~ 7
  IF ~  Global("BD_TRAINED_TAIELD","BD3000",2)
!Dead("bdtaield")
~ THEN EXTERN ~BDTAIELD~ 10
END

IF ~~ THEN BEGIN 9 // from:
  SAY #60394 /* ~Стрелы против магии? Мы сделаем всё, что в наших силах, <CHARNAME>, но не стоит возлагать на нас слишком большие надежды.~ */
  IF ~~ THEN DO ~SetGlobal("bd_battle","global",22)
StartCutSceneMode()
StartCutSceneEx("bdcut40c",TRUE)
~ EXIT
END

IF ~~ THEN BEGIN 10 // from:
  SAY #60424 /* ~Мы покажем всё, на что способны. А если после этого они выживут, ну... тогда запасной план за тобой.~ */
  IF ~~ THEN DO ~SetGlobal("bd_battle","global",32)
StartCutSceneMode()
StartCutSceneEx("bdcut40d",TRUE)
~ EXIT
END

IF ~  AreaCheck("bd3000")
!Global("bd_battle","global",0)
~ THEN BEGIN 11 // from:
  SAY #62607 /* ~Огненный Залп готов встретить Освободительный поход!~ */
  IF ~~ THEN EXIT
END
