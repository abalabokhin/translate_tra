// creator  : /tmp/.mount_NearInHPgIKG/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate - Enhanced Edition
// resource : MTOWWI.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : lang/en_US/dialogf.tlk

BEGIN ~MTOWWI~

IF ~  Global("kaishas1","GLOBAL",0)
~ THEN BEGIN 0 // from:
  SAY #21265 /* ~Должно быть, ты мореплавате<SONDAUGHTER> из очередного кораблекрушения. Пожалуйста, иди и поговори с Кайшас Ган.~ */
  IF ~~ THEN EXIT
END

IF ~  !Dead("KAROUG")
RandomNum(3,1)
~ THEN BEGIN 1 // from:
  SAY #21266 /* ~Наверное, тебе не занимать храбрости, раз ты собираешься сразиться с целым полчищем волков-оборотней.~ */
  IF ~~ THEN EXIT
END

IF ~  !Dead("KAROUG")
RandomNum(3,2)
~ THEN BEGIN 2 // from:
  SAY #21267 /* ~Спасибо за готовность помочь нам, инозем<MALEFEMALE>.~ */
  IF ~~ THEN EXIT
END

IF ~  !Dead("KAROUG")
RandomNum(3,3)
~ THEN BEGIN 3 // from:
  SAY #21268 /* ~Пусть луна улыбнется тебе, когда будешь сражаться с этими кровожадными тварями.~ */
  IF ~~ THEN EXIT
END

IF ~  Dead("KAROUG")
RandomNum(3,1)
~ THEN BEGIN 4 // from:
  SAY #21269 /* ~Это великий день для нашей скромной общины. Мы в долгу перед тобой.~ */
  IF ~~ THEN EXIT
END

IF ~  Dead("KAROUG")
RandomNum(3,2)
~ THEN BEGIN 5 // from:
  SAY #21271 /* ~Тебе всегда будут рады у моего очага.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 6 // from: 8.0
  SAY #21279 /* ~Если останешься жить на острове, мы с радостью примем тебя в свою общину.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 7 // from: 8.1
  SAY #21283 /* ~Приношу свои извинения, <LADYLORD>.~ */
  IF ~~ THEN EXIT
END

IF ~  Dead("KAROUG")
RandomNum(3,3)
~ THEN BEGIN 8 // from:
  SAY #21288 /* ~Мы надеемся, что ты согласишься присоединиться к нашей общине.~ */
  IF ~~ THEN REPLY #21291 /* ~К вашей общине?~ */ GOTO 6
  IF ~~ THEN REPLY #21292 /* ~Мне нет дела до вашей родовой общины. Оставь меня, или ощутишь мой гнев.~ */ GOTO 7
END
