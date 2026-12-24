// creator  : /tmp/.mount_NearInHPgIKG/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate - Enhanced Edition
// resource : BDRHAYLA.DLG
// source   : sod-dlc/Dialog.bif
// dialog   : lang/en_US/dialog.tlk
// dialogF  : lang/en_US/dialogf.tlk

BEGIN ~BDRHAYLA~

IF ~  Global("bd_battle","global",32)
~ THEN BEGIN 0 // from:
  SAY #60430 /* ~Солдаты Выжигающего Луча! Эти мерзавцы восстали против нашей леди. Так пусть же они заплатят цену за их злодеяния!~ */
  IF ~~ THEN REPLY #60431 /* ~Только боги могут судить смертных, освободитель. Не Каэлар Аргент и уж тем более не ты.~ */ GOTO 1
  IF ~  Global("bd_battle_team3","global",33)
~ THEN REPLY #60432 /* ~Ты заплатишь за этот день, освободитель! Аузиэль, в атаку!~ */ GOTO 2
  IF ~  Global("bd_battle_team1","global",33)
~ THEN REPLY #60433 /* ~Гаррус, выпускай стрелы, пли!~ */ GOTO 1
  IF ~  Global("bd_battle_team4","global",33)
~ THEN REPLY #60434 /* ~Боевые маги, дайте магии свободу! Пусть эти глупцы почувствуют силу, которуя пробудила их госпожа!~ */ GOTO 1
  IF ~  Global("bd_battle_team2","global",33)
~ THEN REPLY #60435 /* ~Стайсич! Среди этого сброда должны быть маги. Найди и убей их!~ */ GOTO 1
  IF ~  Global("bd_battle_team5","global",33)
~ THEN REPLY #69177 /* ~Дипвейн, не жалей этих пешек Каэлар!~ */ EXTERN ~BDDEEP~ 5
  IF ~  Global("bd_battle_team6","global",33)
~ THEN REPLY #69178 /* ~Ты не знаешь, с чем столкнёшься здесь, дурак. Слуги Колдхерта заберут вас в могилу, откуда они пришли!~ */ GOTO 1
  IF ~~ THEN REPLY #60436 /* ~Я с удовольствием заплачу такую цену, но у меня всего лишь один золотой, так что мне потребуется сдача.~ */ GOTO 1
  IF ~~ THEN REPLY #60437 /* ~Сегодня придётся заплатить кровью, освободитель... ТВОЕЙ кровью!~ */ GOTO 1
END

IF ~~ THEN BEGIN 1 // from: 0.0 0.2 0.3 0.4 0.6 0.7 0.8
  SAY #60438 /* ~Во имя Каэлар, убить неверных!~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 2 // from: 0.1
  SAY #60439 /* ~1,000 золотых тому, кто принесёт мне голову этого еретика!~ */
  IF ~~ THEN EXTERN ~BDAUZIEL~ 7
END
