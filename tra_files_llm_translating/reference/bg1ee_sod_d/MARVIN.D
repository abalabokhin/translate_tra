// creator  : /tmp/.mount_NearInHPgIKG/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate - Enhanced Edition
// resource : MARVIN.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : lang/en_US/dialogf.tlk

BEGIN ~MARVIN~

IF ~  True()
~ THEN BEGIN 0 // from:
  SAY #18595 /* ~При... привет. Тебе что-нибудь нужно?~ */
  IF ~~ THEN REPLY #18596 /* ~Что, по твоему мнению, происходит в шахтах?~ */ GOTO 1
  IF ~~ THEN REPLY #18600 /* ~Мне ничего от тебя не надо. Продолжай копать.~ */ GOTO 3
END

IF ~~ THEN BEGIN 1 // from: 0.0
  SAY #18597 /* ~Разве ты не знаешь? Тут обитают призраки! Призраки тех, кто погиб в шахтах, пришли убить нас всех. Они сказали, что пощадят меня. Сказали, что я им понравился. Это было видно по их маленьким, как бусинки, глазам.~ */
  IF ~~ THEN REPLY #18602 /* ~Ты что-то видел?~ */ GOTO 2
  IF ~~ THEN REPLY #18603 /* ~Ладно, проехали.~ */ GOTO 3
END

IF ~~ THEN BEGIN 2 // from: 1.0
  SAY #18598 /* ~Разумеется, я что-то видел! Долго и мило беседовал с одним мелким зубоскалом. Я попросил бы его прекратить преследовать нас, если бы надсмотрщик не дал мне пинка. Сказал, что я сплю на работе! Можешь себе представить?~ */
  IF ~~ THEN DO ~EscapeArea()
~ UNSOLVED_JOURNAL #26922 /* ~Исследование шахт Нашкеля
Шахтеры поговаривают о каких-то злых существах на нижних уровнях шахт.~ */ EXIT
  IF ~  GlobalGT("CHAPTER","GLOBAL",2)
~ THEN DO ~EscapeArea()
~ EXIT
END

IF ~~ THEN BEGIN 3 // from: 0.1 1.1
  SAY #18599 /* ~Не спускайся ниже, не то призраки схватят тебя!~ */
  IF ~~ THEN DO ~EscapeArea()
~ EXIT
END
