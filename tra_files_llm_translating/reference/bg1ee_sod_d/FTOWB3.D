// creator  : /tmp/.mount_NearInHPgIKG/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate - Enhanced Edition
// resource : FTOWB3.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : lang/en_US/dialogf.tlk

BEGIN ~FTOWB3~

IF ~  NumberOfTimesTalkedTo(0)
~ THEN BEGIN 0 // from:
  SAY #8375 /* ~Клянусь, если я сегодня не верну себе свое золото... уйду в Нижний Погреб. Это унизительный способ зарабатывать деньги, но девушкам тоже нужно что-то есть.~ */
  IF ~~ THEN EXIT
END

IF ~  NumberOfTimesTalkedTo(1)
~ THEN BEGIN 1 // from:
  SAY #8376 /* ~Пожалуй, некоторым из этих тупиц за столами стоило бы освободить свои места. Леди Удачу так величают неспроста.~ */
  IF ~~ THEN EXIT
END

IF ~  NumberOfTimesTalkedTo(2)
~ THEN BEGIN 2 // from:
  SAY #8377 /* ~Я не в настроении сейчас разговаривать. Мой глупый муж проиграл все наши сбережения до последней монеты.~ */
  IF ~~ THEN EXIT
END

IF ~  True()
~ THEN BEGIN 3 // from:
  SAY #8378 /* ~Тьфу! Все игроки — глупцы. Научись держать меч в руках и никогда не будешь голодать. Особенно во Вратах Балдура, где аллеи всегда полны добычей.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 4 // from:
  SAY #8379 /* ~Симпотяжка, может, дашь немного денег даме, которая переживает не лучшие времена? Я ведь твоя хорошая подруга, верно?~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 5 // from:
  SAY #8993 /* ~Убирайся с глаз моих! Я ничего для тебя делать не буду!~ */
  IF ~~ THEN EXIT
END
