// creator  : /tmp/.mount_NearInHPgIKG/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate - Enhanced Edition
// resource : BDPOOL45.DLG
// source   : sod-dlc/Dialog.bif
// dialog   : lang/en_US/dialog.tlk
// dialogF  : lang/en_US/dialogf.tlk

BEGIN ~BDPOOL45~

IF ~  RandomNum(15,1)
~ THEN BEGIN 0 // from:
  SAY #63162 /* ~Я все потерял... все.~ */
  IF ~~ THEN EXIT
END

IF ~  RandomNum(15,2)
~ THEN BEGIN 1 // from:
  SAY #63163 /* ~Наших домов больше нет. Где мы должны жить?~ */
  IF ~~ THEN EXIT
END

IF ~  RandomNum(15,3)
~ THEN BEGIN 2 // from:
  SAY #63164 /* ~Поход забрал все, что хотел и бросил меня на пепелище.~ */
  IF ~~ THEN EXIT
END

IF ~  RandomNum(15,4)
~ THEN BEGIN 3 // from:
  SAY #63165 /* ~Приятно видеть, как три сильные армии работают вместе. Ну, две сильные и даггерфордцы.~ */
  IF ~~ THEN EXIT
END

IF ~  RandomNum(15,5)
~ THEN BEGIN 4 // from:
  SAY #63166 /* ~Когда дороги освободятся, я уйду в Даггерфорд с ополчением. Может там начну сначала.~ */
  IF ~~ THEN EXIT
END

IF ~  RandomNum(15,6)
~ THEN BEGIN 5 // from:
  SAY #63167 /* ~По крайней мере мы живы. Это уже много.~ */
  IF ~~ THEN EXIT
END

IF ~  RandomNum(15,7)
~ THEN BEGIN 6 // from:
  SAY #63168 /* ~Заставьте освободителей заплатить за содеянное над нами.~ */
  IF ~~ THEN EXIT
END

IF ~  RandomNum(15,8)
~ THEN BEGIN 7 // from:
  SAY #63169 /* ~Эта битва войдет в учебники истории.~ */
  IF ~~ THEN EXIT
END

IF ~  RandomNum(15,9)
~ THEN BEGIN 8 // from:
  SAY #63170 /* ~Все равно я хотел уходить.~ */
  IF ~~ THEN EXIT
END

IF ~  RandomNum(15,10)
~ THEN BEGIN 9 // from:
  SAY #63171 /* ~Если мы проиграем, освободители возьмут нас в плен, как думаешь? Не то, чтобы я думал, что мы проиграем. Но если мы действительно проиграем... Плен? Вы думаешь?~ */
  IF ~~ THEN EXIT
END

IF ~  RandomNum(15,11)
~ THEN BEGIN 10 // from:
  SAY #63172 /* ~Приветствую, милорд.~ */
  IF ~~ THEN EXIT
END

IF ~  RandomNum(15,12)
~ THEN BEGIN 11 // from:
  SAY #63173 /* ~Отличный день, не так ли?~ */
  IF ~~ THEN EXIT
END

IF ~  RandomNum(15,13)
~ THEN BEGIN 12 // from:
  SAY #63174 /* ~Герой Врат Балдура. Спасибо богам. Нам сейчас пригодится герой.~ */
  IF ~~ THEN EXIT
END

IF ~  RandomNum(15,14)
~ THEN BEGIN 13 // from:
  SAY #63175 /* ~Я уверен, у тебя есть другие дела кроме болтовни со мной.~ */
  IF ~~ THEN EXIT
END

IF ~  RandomNum(15,15)
~ THEN BEGIN 14 // from:
  SAY #63176 /* ~Приветствую, <SIRMAAM>.~ */
  IF ~~ THEN EXIT
END
