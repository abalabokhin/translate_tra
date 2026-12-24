// creator  : /tmp/.mount_NearInHPgIKG/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate - Enhanced Edition
// resource : FTOWWI.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : lang/en_US/dialogf.tlk

BEGIN ~FTOWWI~

IF ~  Global("kaishas1","GLOBAL",0)
~ THEN BEGIN 0 // from:
  SAY #21234 /* ~Мне нельзя с тобой разговаривать. Тебе нужно поговорить с нашей предводительницей.~ */
  IF ~~ THEN EXIT
END

IF ~  !Dead("KAROUG")
RandomNum(3,1)
~ THEN BEGIN 1 // from:
  SAY #21235 /* ~Ты с земли предков наших прабабушек. Для меня большая честь, что ты будешь сражаться за нашу общину.~ */
  IF ~~ THEN EXIT
END

IF ~  !Dead("KAROUG")
RandomNum(3,2)
~ THEN BEGIN 2 // from:
  SAY #21236 /* ~Ладно, чужезем<MALEFEMALE>, мне нужно работать.~ */
  IF ~~ THEN EXIT
END

IF ~  !Dead("KAROUG")
RandomNum(3,3)
~ THEN BEGIN 3 // from:
  SAY #21237 /* ~Ты спасешь нас от этих тварей?~ */
  IF ~~ THEN REPLY #21256 /* ~Я уничтожу этих мерзких существ.~ */ GOTO 4
  IF ~~ THEN REPLY #21257 /* ~Боюсь, у меня нет желания утруждать себя во время отпуска. Думаю, вам самим стоит заняться этими волкоподобными монстрами.~ */ GOTO 5
END

IF ~~ THEN BEGIN 4 // from: 3.0
  SAY #21238 /* ~Ты воплощение храбрости и благородства.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 5 // from: 3.1
  SAY #21239 /* ~Я в замешательстве от твоих шуток.~ */
  IF ~~ THEN EXIT
END

IF ~  Dead("KAROUG")
RandomNum(3,1)
~ THEN BEGIN 6 // from:
  SAY #21240 /* ~Возможно, теперь у нас появится немного свободы. Спасибо тебе, чужезем<MALEFEMALE>.~ */
  IF ~~ THEN EXIT
END

IF ~  Dead("KAROUG")
RandomNum(3,2)
~ THEN BEGIN 7 // from:
  SAY #21241 /* ~<CHARNAME>, тебя всегда будут почитать в этой общине.~ */
  IF ~~ THEN EXIT
END

IF ~  Dead("KAROUG")
RandomNum(3,3)
~ THEN BEGIN 8 // from:
  SAY #21242 /* ~Сегодня состоится большое празднование. Мне нужно готовить еду.~ */
  IF ~~ THEN EXIT
END
