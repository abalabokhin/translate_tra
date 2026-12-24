// creator  : /tmp/.mount_NearInHPgIKG/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate - Enhanced Edition
// resource : BDCRUS5.DLG
// source   : sod-dlc/Dialog.bif
// dialog   : lang/en_US/dialog.tlk
// dialogF  : lang/en_US/dialogf.tlk

BEGIN ~BDCRUS5~

IF ~  Global("bd_sdd318_drows_hostile","bd5100",0)
Global("bd_sdd318_drows_leave","bd5100",0)
RandomNum(13,1)
~ THEN BEGIN 0 // from:
  SAY #63239 /* ~С твоей помощью мы осилим этих дроу.~ */
  IF ~~ THEN EXIT
END

IF ~  Global("bd_sdd318_drows_hostile","bd5100",0)
Global("bd_sdd318_drows_leave","bd5100",0)
RandomNum(13,2)
~ THEN BEGIN 1 // from:
  SAY #63240 /* ~Вы уже нашли этих беглецов?~ */
  IF ~~ THEN EXIT
END

IF ~  Global("bd_sdd318_drows_hostile","bd5100",0)
Global("bd_sdd318_drows_leave","bd5100",0)
RandomNum(13,3)
~ THEN BEGIN 2 // from:
  SAY #63241 /* ~Ситуация здесь становится напряженной.~ */
  IF ~~ THEN EXIT
END

IF ~  Global("bd_sdd318_drows_hostile","bd5100",0)
Global("bd_sdd318_drows_leave","bd5100",0)
RandomNum(13,4)
~ THEN BEGIN 3 // from:
  SAY #63242 /* ~Эти проклятые дроу больше не убьют никого из нас!~ */
  IF ~~ THEN EXIT
END

IF ~  Global("bd_sdd318_drows_hostile","bd5100",0)
Global("bd_sdd318_drows_leave","bd5100",0)
RandomNum(13,5)
~ THEN BEGIN 4 // from:
  SAY #63243 /* ~Еще пару минут и мы бы победили.~ */
  IF ~~ THEN EXIT
END

IF ~  Global("bd_sdd318_drows_hostile","bd5100",0)
Global("bd_sdd318_drows_leave","bd5100",0)
RandomNum(13,6)
~ THEN BEGIN 5 // from:
  SAY #63244 /* ~Если ты разрешишь этот бардак дипломатически, мы будем благодарны.~ */
  IF ~~ THEN EXIT
END

IF ~  Global("bd_sdd318_drows_hostile","bd5100",0)
Global("bd_sdd318_drows_leave","bd5100",0)
RandomNum(13,7)
~ THEN BEGIN 6 // from:
  SAY #63245 /* ~Боги, ненавижу пауков. Ненавижу!~ */
  IF ~~ THEN EXIT
END

IF ~  Global("bd_sdd318_drows_hostile","bd5100",0)
Global("bd_sdd318_drows_leave","bd5100",0)
RandomNum(13,8)
~ THEN BEGIN 7 // from:
  SAY #63246 /* ~Ну и повезло же нам наткнуться на дроу.~ */
  IF ~~ THEN EXIT
END

IF ~  Global("bd_sdd318_drows_hostile","bd5100",0)
Global("bd_sdd318_drows_leave","bd5100",0)
RandomNum(13,9)
~ THEN BEGIN 8 // from:
  SAY #63247 /* ~Не уверен, сколько еще это ничья продлится.~ */
  IF ~~ THEN EXIT
END

IF ~  Global("bd_sdd318_drows_hostile","bd5100",0)
Global("bd_sdd318_drows_leave","bd5100",0)
RandomNum(13,10)
~ THEN BEGIN 9 // from:
  SAY #63248 /* ~Эти дроу просто выжидают момент, чтобы убить нас!~ */
  IF ~~ THEN EXIT
END

IF ~  Global("bd_sdd318_drows_hostile","bd5100",0)
Global("bd_sdd318_drows_leave","bd5100",0)
RandomNum(13,11)
~ THEN BEGIN 10 // from:
  SAY #63249 /* ~Дроу пожалеют, что помешали слугам Сияющей Леди.~ */
  IF ~~ THEN EXIT
END

IF ~  Global("bd_sdd318_drows_hostile","bd5100",0)
Global("bd_sdd318_drows_leave","bd5100",0)
RandomNum(13,12)
~ THEN BEGIN 11 // from:
  SAY #63250 /* ~Ты ищещ беглецов, не так ли?? Быстрее!~ */
  IF ~~ THEN EXIT
END

IF ~  Global("bd_sdd318_drows_hostile","bd5100",0)
Global("bd_sdd318_drows_leave","bd5100",0)
RandomNum(13,13)
~ THEN BEGIN 12 // from:
  SAY #63251 /* ~Ты собираешься что-то делать или просто стоять здесь?~ */
  IF ~~ THEN EXIT
END

IF ~  Dead("bdshapur")
RandomNum(13,1)
~ THEN BEGIN 13 // from:
  SAY #63252 /* ~Я знал, что мы можем это сделать!~ */
  IF ~~ THEN EXIT
END

IF ~  Dead("bdshapur")
RandomNum(13,2)
~ THEN BEGIN 14 // from:
  SAY #63253 /* ~Мы победили ... но какой ценой?~ */
  IF ~~ THEN EXIT
END

IF ~  Dead("bdshapur")
RandomNum(13,3)
~ THEN BEGIN 15 // from:
  SAY #63254 /* ~Спасибо запомощь, <PRO_SIRMAAM>.~ */
  IF ~~ THEN EXIT
END

IF ~  Dead("bdshapur")
RandomNum(13,4)
~ THEN BEGIN 16 // from:
  SAY #63255 /* ~Что за кровавая баня.~ */
  IF ~~ THEN EXIT
END

IF ~  Dead("bdshapur")
RandomNum(13,5)
~ THEN BEGIN 17 // from:
  SAY #63256 /* ~Здесь много опасных существ. Нужно быть осторожным.~ */
  IF ~~ THEN EXIT
END

IF ~  Dead("bdshapur")
RandomNum(13,6)
~ THEN BEGIN 18 // from:
  SAY #63257 /* ~Освободители всегда побеждают!~ */
  IF ~~ THEN EXIT
END

IF ~  Dead("bdshapur")
RandomNum(13,7)
~ THEN BEGIN 19 // from:
  SAY #63258 /* ~Дроу должны дважды подумать, кому бросать вызов.~ */
  IF ~~ THEN EXIT
END

IF ~  Dead("bdshapur")
RandomNum(13,8)
~ THEN BEGIN 20 // from:
  SAY #63259 /* ~Здесь так темно. Я не могу увидеть свою вытянутую руку.~ */
  IF ~~ THEN EXIT
END

IF ~  Dead("bdshapur")
RandomNum(13,9)
~ THEN BEGIN 21 // from:
  SAY #63260 /* ~Тяжкий бой, но необходимый.~ */
  IF ~~ THEN EXIT
END

IF ~  Dead("bdshapur")
RandomNum(13,10)
~ THEN BEGIN 22 // from:
  SAY #63261 /* ~Кому нужна дипломатия, если есть меч?~ */
  IF ~~ THEN EXIT
END

IF ~  Dead("bdshapur")
RandomNum(13,11)
~ THEN BEGIN 23 // from:
  SAY #63262 /* ~Теперь, когда противостояние разрешилось, нам стоит вернуться к своим обязанностям.~ */
  IF ~~ THEN EXIT
END

IF ~  Dead("bdshapur")
RandomNum(13,12)
~ THEN BEGIN 24 // from:
  SAY #63263 /* ~Я думал нам конец.~ */
  IF ~~ THEN EXIT
END

IF ~  Dead("bdshapur")
RandomNum(13,13)
~ THEN BEGIN 25 // from:
  SAY #63264 /* ~Огромная благодарность, вы нас очень выручили, <PRO_SIRMAAM>.~ */
  IF ~~ THEN EXIT
END

IF ~  Global("bd_sdd318_drows_leave","bd5100",1)
RandomNum(14,1)
~ THEN BEGIN 26 // from:
  SAY #63265 /* ~Благодарение Леди, я рад, что все кончилось.~ */
  IF ~~ THEN EXIT
END

IF ~  Global("bd_sdd318_drows_leave","bd5100",1)
RandomNum(14,2)
~ THEN BEGIN 27 // from:
  SAY #63266 /* ~Вы нас очень выручили, <PRO_SIRMAAM>.~ */
  IF ~~ THEN EXIT
END

IF ~  Global("bd_sdd318_drows_leave","bd5100",1)
RandomNum(14,3)
~ THEN BEGIN 28 // from:
  SAY #63267 /* ~Я думаю, мы все-таки должны были убить их.~ */
  IF ~~ THEN EXIT
END

IF ~  Global("bd_sdd318_drows_leave","bd5100",1)
RandomNum(14,4)
~ THEN BEGIN 29 // from:
  SAY #63268 /* ~Ха! Смотрите, как бегут дроу.~ */
  IF ~~ THEN EXIT
END

IF ~  Global("bd_sdd318_drows_leave","bd5100",1)
RandomNum(14,5)
~ THEN BEGIN 30 // from:
  SAY #63269 /* ~Спасибо за твою помощь.~ */
  IF ~~ THEN EXIT
END

IF ~  Global("bd_sdd318_drows_leave","bd5100",1)
RandomNum(14,6)
~ THEN BEGIN 31 // from:
  SAY #63270 /* ~Теперь мы можем вернуться к обязанностям.~ */
  IF ~~ THEN EXIT
END

IF ~  Global("bd_sdd318_drows_leave","bd5100",1)
RandomNum(14,7)
~ THEN BEGIN 32 // from:
  SAY #63271 /* ~Здесь много опасных существ. Нужно быть осторожным.~ */
  IF ~~ THEN EXIT
END

IF ~  Global("bd_sdd318_drows_leave","bd5100",1)
RandomNum(14,8)
~ THEN BEGIN 33 // from:
  SAY #63272 /* ~Я был уверен, что мы будем кормить червей.~ */
  IF ~~ THEN EXIT
END

IF ~  Global("bd_sdd318_drows_leave","bd5100",1)
RandomNum(14,9)
~ THEN BEGIN 34 // from:
  SAY #63273 /* ~Наконец все кончилось. Ситуация была крайне напряженной.~ */
  IF ~~ THEN EXIT
END

IF ~  Global("bd_sdd318_drows_leave","bd5100",1)
RandomNum(14,10)
~ THEN BEGIN 35 // from:
  SAY #63274 /* ~Вернусь к патрулированию.~ */
  IF ~~ THEN EXIT
END

IF ~  Global("bd_sdd318_drows_leave","bd5100",1)
RandomNum(14,11)
~ THEN BEGIN 36 // from:
  SAY #63275 /* ~Да, валите отсюда! Тупые дроу.~ */
  IF ~~ THEN EXIT
END

IF ~  Global("bd_sdd318_drows_leave","bd5100",1)
RandomNum(14,12)
~ THEN BEGIN 37 // from:
  SAY #63276 /* ~Здесь так темно, что я собственных рук не вижу.~ */
  IF ~~ THEN EXIT
END

IF ~  Global("bd_sdd318_drows_leave","bd5100",1)
RandomNum(14,13)
~ THEN BEGIN 38 // from:
  SAY #63277 /* ~Моя вера была слаба. На мгновение я подумал, что нам конец.~ */
  IF ~~ THEN EXIT
END

IF ~  Global("bd_sdd318_drows_leave","bd5100",1)
RandomNum(14,14)
~ THEN BEGIN 39 // from:
  SAY #63278 /* ~Спасибо, что разобрался с дроу. Я впечатлён.~ */
  IF ~~ THEN EXIT
END
