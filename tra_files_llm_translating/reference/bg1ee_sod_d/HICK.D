// creator  : /tmp/.mount_NearInHPgIKG/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate - Enhanced Edition
// resource : HICK.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : lang/en_US/dialogf.tlk

BEGIN ~HICK~

IF ~  True()
~ THEN BEGIN 0 // from:
  SAY #18714 /* ~Эй, ты! Кто сказал, что ты можешь войти сюда?! В это здание допускаются только солдаты армии Амна. А всяким выскочкам вроде тебя тут делать нечего. Давай, вали отсюда, пока я тебе задницу не надрал.~ */
  IF ~~ THEN REPLY #18716 /* ~Эй, прошу прощения. Мне не было известно, что это казарма. Я уйду прямо сейчас, хорошо?~ */ GOTO 1
  IF ~~ THEN REPLY #18717 /* ~Кто ты такой, дьявол тебя побери, чтобы мне угрожать?! Не думаю, что ты знаешь, с кем имеешь дело. Заткнись и исчезни, пока с тобой ничего не случилось.~ */ GOTO 2
END

IF ~~ THEN BEGIN 1 // from: 0.0
  SAY #18719 /* ~Отлично, беги, поджав хвост между ног. А теперь, прошу прощения, у меня важное дело. Прочь с дороги!~ */
  IF ~~ THEN DO ~EscapeArea()
~ EXIT
END

IF ~~ THEN BEGIN 2 // from: 0.1
  SAY #18720 /* ~Ох, прости, что накричал на тебя. Я не имел в виду ничего такого. Я уже ухожу, ладно?~ */
  IF ~~ THEN DO ~EscapeArea()
~ EXIT
END
