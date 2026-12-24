// creator  : /tmp/.mount_NearInHPgIKG/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate - Enhanced Edition
// resource : SHALAS.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : lang/en_US/dialogf.tlk

BEGIN ~SHALAS~

IF ~  True()
~ THEN BEGIN 0 // from:
  SAY #19605 /* ~Что привело тебя в это унылое место?~ */
  IF ~~ THEN REPLY #19606 /* ~А, просто охочусь за слухами...~ */ GOTO 1
  IF ~~ THEN REPLY #19607 /* ~Мне показалось было бы неплохо выпить перед смертью.~ */ GOTO 2
END

IF ~~ THEN BEGIN 1 // from: 0.0
  SAY #19608 /* ~За слухами, значит? Что ж, как бы там ни было, остерегайся торговой компании Семь Солнц. С ними явно что-то не так... Но я не могу разглашать городские секреты незнакомым, даже у стен есть уши. Желаю приятного пребывания в этом унылом месте, <GIRLBOY>, а у меня такое чувство, что мне пора уходить.~ */
  IF ~~ THEN DO ~EscapeArea()
~ EXIT
END

IF ~~ THEN BEGIN 2 // from: 0.1
  SAY #19609 /* ~Значит, и тебе тоже. Иногда я чувствую, что смерть нависает над этим городом как пелена. Когда-нибудь она придет за всеми нами, и вряд ли выпивка ее остановит. Но я не собираюсь учить тебя жизни. Счастливо, <GIRLBOY>, надеюсь, ты найдешь здесь то, что ищешь.~ */
  IF ~~ THEN DO ~EscapeArea()
~ EXIT
END
