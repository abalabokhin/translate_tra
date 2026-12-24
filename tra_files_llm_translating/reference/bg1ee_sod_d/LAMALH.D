// creator  : /tmp/.mount_NearInHPgIKG/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate - Enhanced Edition
// resource : LAMALH.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : lang/en_US/dialogf.tlk

BEGIN ~LAMALH~

IF ~  True()
~ THEN BEGIN 0 // from:
  SAY #18181 /* ~Эй, ты, твое имя <CHARNAME>? Поторопись с ответом! Тебе лучше сказать правду, от этого зависит твоя жизнь.~ */
  IF ~~ THEN REPLY #18182 /* ~Полегче, девочка. Я не собираюсь называть тебе свое имя, так что почему бы тебе и твоим маленьким амазонкам не убраться туда, откуда вы пришли?~ */ GOTO 1
  IF ~~ THEN REPLY #18183 /* ~Да, мое имя <CHARNAME>, и что с того?~ */ GOTO 2
  IF ~~ THEN REPLY #18184 /* ~Нет, это не мое имя. Думаю, ты обозналась.~ */ GOTO 3
END

IF ~~ THEN BEGIN 1 // from: 0.0
  SAY #18185 /* ~Дерзкая свинья! Ты понятия не имеешь, с кем разговариваешь. Твоя наглость будет стоить тебе жизни.~ */
  IF ~~ THEN DO ~ActionOverride("ZEELA",Enemy())
ActionOverride("TELKA",Enemy())
ActionOverride("MANEIRA",Enemy())
Enemy()
~ EXIT
END

IF ~~ THEN BEGIN 2 // from: 0.1
  SAY #18186 /* ~Это хорошо. Я со своими спутницами выслеживала тебя много дней, чтобы передать одно сообщение. Тебе суждено умереть. Твое вмешательство в дела Железного Трона, возможно, и принесло им некоторые незначительные неудобства, но ты умрешь, зная, что все твои усилия были напрасны.~ */
  IF ~~ THEN DO ~ActionOverride("ZEELA",Enemy())
ActionOverride("TELKA",Enemy())
ActionOverride("MANEIRA",Enemy())
Enemy()
~ EXIT
END

IF ~~ THEN BEGIN 3 // from: 0.2
  SAY #18187 /* ~Ты лжешь! Вспомни, что я говорила тебе насчет лжи. Глупо было даже пытаться, ибо мой бог Сирик позволяет мне распознать любой обман. Теперь ты умрешь, <CHARNAME>. И больше никогда не будешь вмешиваться в дела Железного Трона.~ */
  IF ~~ THEN DO ~ActionOverride("ZEELA",Enemy())
ActionOverride("TELKA",Enemy())
ActionOverride("MANEIRA",Enemy())
Enemy()
~ EXIT
END
