// creator  : /tmp/.mount_NearInHPgIKG/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate - Enhanced Edition
// resource : BDPOOL43.DLG
// source   : sod-dlc/Dialog.bif
// dialog   : lang/en_US/dialog.tlk
// dialogF  : lang/en_US/dialogf.tlk

BEGIN ~BDPOOL43~

IF ~  OR(3)
Name("bdfist97",Myself)
Name("bdfist98",Myself)
Name("bdfist99",Myself)
GlobalGT("bd_plot","GLOBAL",299)
GlobalLT("bd_plot","GLOBAL",396)
RandomNum(13,1)
~ THEN BEGIN 0 // from:
  SAY #63135 /* ~Не все из нас доверяют вам. Например я.~ */
  IF ~~ THEN EXIT
END

IF ~  OR(3)
Name("bdfist97",Myself)
Name("bdfist98",Myself)
Name("bdfist99",Myself)
GlobalGT("bd_plot","GLOBAL",299)
GlobalLT("bd_plot","GLOBAL",396)
RandomNum(13,2)
~ THEN BEGIN 1 // from:
  SAY #63136 /* ~Просто прохожу.~ */
  IF ~~ THEN EXIT
END

IF ~  OR(3)
Name("bdfist97",Myself)
Name("bdfist98",Myself)
Name("bdfist99",Myself)
GlobalGT("bd_plot","GLOBAL",299)
GlobalLT("bd_plot","GLOBAL",396)
RandomNum(13,3)
~ THEN BEGIN 2 // from:
  SAY #63137 /* ~Ты знаешь, что о тебе говорят. Как мы можем тебе доверять?~ */
  IF ~~ THEN EXIT
END

IF ~  OR(3)
Name("bdfist97",Myself)
Name("bdfist98",Myself)
Name("bdfist99",Myself)
GlobalGT("bd_plot","GLOBAL",299)
GlobalLT("bd_plot","GLOBAL",396)
RandomNum(13,4)
~ THEN BEGIN 3 // from:
  SAY #63138 /* ~Мне не нравится взгляд твоих глаз. Что-то в тебе вызывает во мне дрожь.~ */
  IF ~~ THEN EXIT
END

IF ~  OR(3)
Name("bdfist97",Myself)
Name("bdfist98",Myself)
Name("bdfist99",Myself)
GlobalGT("bd_plot","GLOBAL",299)
GlobalLT("bd_plot","GLOBAL",396)
RandomNum(13,5)
~ THEN BEGIN 4 // from:
  SAY #63139 /* ~Я не понимаю, почему Совет Четверых так верит в тебя.~ */
  IF ~~ THEN EXIT
END

IF ~  OR(3)
Name("bdfist97",Myself)
Name("bdfist98",Myself)
Name("bdfist99",Myself)
GlobalGT("bd_plot","GLOBAL",299)
GlobalLT("bd_plot","GLOBAL",396)
RandomNum(13,6)
~ THEN BEGIN 5 // from:
  SAY #63140 /* ~Не можешь дождаться, чтобы выйти туда и начать убивать людей, не так ли?~ */
  IF ~~ THEN EXIT
END

IF ~  OR(3)
Name("bdfist97",Myself)
Name("bdfist98",Myself)
Name("bdfist99",Myself)
GlobalGT("bd_plot","GLOBAL",299)
GlobalLT("bd_plot","GLOBAL",396)
RandomNum(13,7)
~ THEN BEGIN 6 // from:
  SAY #63141 /* ~Не хочу, чтобы меня видели говорящим с тобой.~ */
  IF ~~ THEN EXIT
END

IF ~  OR(3)
Name("bdfist97",Myself)
Name("bdfist98",Myself)
Name("bdfist99",Myself)
GlobalGT("bd_plot","GLOBAL",299)
GlobalLT("bd_plot","GLOBAL",396)
RandomNum(13,8)
~ THEN BEGIN 7 // from:
  SAY #63142 /* ~Я, хм... Я должен идти.~ */
  IF ~~ THEN EXIT
END

IF ~  OR(3)
Name("bdfist97",Myself)
Name("bdfist98",Myself)
Name("bdfist99",Myself)
GlobalGT("bd_plot","GLOBAL",299)
GlobalLT("bd_plot","GLOBAL",396)
RandomNum(13,9)
~ THEN BEGIN 8 // from:
  SAY #63143 /* ~Говорят, ты герой. Увидим.~ */
  IF ~~ THEN EXIT
END

IF ~  OR(3)
Name("bdfist97",Myself)
Name("bdfist98",Myself)
Name("bdfist99",Myself)
GlobalGT("bd_plot","GLOBAL",299)
GlobalLT("bd_plot","GLOBAL",396)
RandomNum(13,10)
~ THEN BEGIN 9 // from:
  SAY #63144 /* ~«Герой.» Допустим. Ты принес Вратам Балдура дурную славу.~ */
  IF ~~ THEN EXIT
END

IF ~  OR(3)
Name("bdfist97",Myself)
Name("bdfist98",Myself)
Name("bdfist99",Myself)
GlobalGT("bd_plot","GLOBAL",299)
GlobalLT("bd_plot","GLOBAL",396)
RandomNum(13,11)
~ THEN BEGIN 10 // from:
  SAY #63145 /* ~Мы можем победить и без тебя.~ */
  IF ~~ THEN EXIT
END

IF ~  OR(3)
Name("bdfist97",Myself)
Name("bdfist98",Myself)
Name("bdfist99",Myself)
GlobalGT("bd_plot","GLOBAL",299)
GlobalLT("bd_plot","GLOBAL",396)
RandomNum(13,12)
~ THEN BEGIN 11 // from:
  SAY #63146 /* ~По моему, ты вызываешь больше проблем, чем решаешь.~ */
  IF ~~ THEN EXIT
END

IF ~  OR(3)
Name("bdfist97",Myself)
Name("bdfist98",Myself)
Name("bdfist99",Myself)
GlobalGT("bd_plot","GLOBAL",299)
GlobalLT("bd_plot","GLOBAL",396)
RandomNum(13,13)
~ THEN BEGIN 12 // from:
  SAY #63147 /* ~У меня есть дела поважнее, чем болтать с тобой. И даже если бы дел не было, желания болтать с тобой у меня нет.~ */
  IF ~~ THEN EXIT
END
