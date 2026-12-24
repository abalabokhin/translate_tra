// creator  : /tmp/.mount_NearInHPgIKG/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate - Enhanced Edition
// resource : BAELOTHP.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : lang/en_US/dialogf.tlk

BEGIN ~BAELOTHP~

IF ~  !InParty(Myself)
Global("KickedOut","LOCALS",1)
~ THEN BEGIN 0 // from:
  SAY #31935 /* ~Надеюсь, теперь ты порадуешься. Взгляни на мою одежду! Она вся заляпана грязью! Ты хоть представляешь, от скольких мохнатых, четвероногих ТВАРЕЙ мне пришлось убегать, чтобы добраться сюда? Волки это были? Или ворги? Я не знаю.~ [bab027] */
  IF ~~ THEN REPLY #31936 /* ~И тебе привет, Баэлот. Ты мне нужен. Пойдешь со мной?~ */ GOTO 1
  IF ~~ THEN REPLY #31937 /* ~Что ж, продолжай в том же духе. Пока что у тебя это неплохо получается.~ */ GOTO 2
END

IF ~~ THEN BEGIN 1 // from: 0.0
  SAY #31938 /* ~ДА! Наконец-то, хоть какая-нибудь защита! Защита для ТЕБЯ, я имею в виду. Я присоединюсь к тебе. Так что можешь чувствовать себя в безопасности.~ [bab028] */
  IF ~~ THEN DO ~SetGlobal("KickedOut","LOCALS",0)
SetDialogue("BAELOTHJ")
JoinParty()
~ EXIT
END

IF ~~ THEN BEGIN 2 // from: 0.1
  SAY #31939 /* ~Нет! НЕТ! НЕТ, НЕТ, НЕТ! Не ОСТАВЛЯЙ меня здесь, мерзав<MALEFEMALE> ты без мозгов! Не дай мне умереть от рук бледнокожих варваров!~ [bab029] */
  IF ~~ THEN REPLY #31940 /* ~Сожалею.~ */ EXIT
END

IF ~  !InParty(Myself)
Global("KickedOut","LOCALS",0)
~ THEN BEGIN 3 // from:
  SAY #31939 /* ~Нет! НЕТ! НЕТ, НЕТ, НЕТ! Не ОСТАВЛЯЙ меня здесь, мерзав<MALEFEMALE> ты без мозгов! Не дай мне умереть от рук бледнокожих варваров!~ [bab029] */
  IF ~~ THEN REPLY #31931 /* ~Иди к гостинице «Дружеская рука». Это недалеко, и если ты спрячешься снаружи за восточной стеной, скорее всего, тебя не найдут и не убьют. Скорее всего.~ */ DO ~SetGlobal("KickedOut","LOCALS",1)
SetDialogue("BAELOTHP")
EscapeAreaMove("AR2300",4721,3045,S)
~ EXIT
  IF ~~ THEN REPLY #31932 /* ~А впрочем, ладно. Твое нытье убедило меня.~ */ DO ~SetGlobal("KickedOut","LOCALS",0)
SetDialogue("BAELOTHJ")
JoinParty()
~ EXIT
END
