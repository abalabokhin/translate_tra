// creator  : /tmp/.mount_NearInHPgIKG/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate - Enhanced Edition
// resource : BINKY.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : lang/en_US/dialogf.tlk

BEGIN ~BINKY~

IF ~  True()
~ THEN BEGIN 0 // from:
  SAY #18674 /* ~Ох, как ты ужасно выглядишь! Честно говоря, я имел в виду, что это карнавал, а не арена для гладиаторов...~ */
  IF ~~ THEN REPLY #18699 /* ~Меня зовут <CHARNAME>, а как тебя?~ */ GOTO 1
  IF ~~ THEN REPLY #18700 /* ~Какой восхитительный карнавал!~ */ GOTO 2
END

IF ~~ THEN BEGIN 1 // from: 0.0
  SAY #18681 /* ~Моя звать <CHARNAME>, а как твоя звать?~ */
  IF ~~ THEN REPLY #18683 /* ~Стой, тебе это с рук не сойдет!~ */ GOTO 3
  IF ~~ THEN REPLY #18684 /* ~Ты издеваешься надо мной?~ */ GOTO 4
END

IF ~~ THEN BEGIN 2 // from: 0.1 5.1
  SAY #18682 /* ~Какой восхитительный карнавал, дорогуша!~ */
  IF ~~ THEN REPLY #18685 /* ~Стой, тебе это с рук не сойдет!~ */ GOTO 3
  IF ~~ THEN REPLY #18686 /* ~Ты издеваешься надо мной?~ */ GOTO 4
END

IF ~~ THEN BEGIN 3 // from: 1.0 2.0
  SAY #18687 /* ~Стой, тебе это с рук не сойдет!~ */
  IF ~~ THEN REPLY #18689 /* ~Ладно, этого достаточно!~ */ GOTO 5
  IF ~~ THEN REPLY #18690 /* ~Ну всё, сейчас ты у меня получишь, шутник!~ */ GOTO 6
END

IF ~~ THEN BEGIN 4 // from: 1.1 2.1
  SAY #18688 /* ~Ты издеваешься надо мной? Убирайся, попрошайка!~ */
  IF ~~ THEN DO ~EscapeArea()
~ EXIT
END

IF ~~ THEN BEGIN 5 // from: 3.0
  SAY #18691 /* ~Ладно, как же этого достаточно, а?~ */
  IF ~~ THEN REPLY #18696 /* ~Ну, всё! Ты покойник!~ */ GOTO 6
  IF ~~ THEN REPLY #18697 /* ~Какой восхитительный карнавал, дорогуша...~ */ GOTO 2
END

IF ~~ THEN BEGIN 6 // from: 3.1 5.0
  SAY #18693 /* ~А-а-а! Спасайся, кто может! Спасайся, кто может!~ */
  IF ~~ THEN DO ~EscapeArea()
~ EXIT
END
