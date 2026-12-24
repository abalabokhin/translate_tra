// creator  : /tmp/.mount_NearInHPgIKG/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate - Enhanced Edition
// resource : BDPOOL44.DLG
// source   : sod-dlc/Dialog.bif
// dialog   : lang/en_US/dialog.tlk
// dialogF  : lang/en_US/dialogf.tlk

BEGIN ~BDPOOL44~

IF ~  RandomNum(14,1)
~ THEN BEGIN 0 // from:
  SAY #63148 /* ~Простите, я не заметил вас.~ */
  IF ~~ THEN EXIT
END

IF ~  RandomNum(14,2)
~ THEN BEGIN 1 // from:
  SAY #63149 /* ~Нужно много усилий, чтобы лагерь такого размера не погряз в хаосе.~ */
  IF ~~ THEN EXIT
END

IF ~  RandomNum(14,3)
~ THEN BEGIN 2 // from:
  SAY #63150 /* ~Приветствую вас, <PRO_SIRMAAM>.~ */
  IF ~~ THEN EXIT
END

IF ~  RandomNum(14,4)
~ THEN BEGIN 3 // from:
  SAY #63151 /* ~Хитрость в облуживании солдат в том, чтобы давать еде интересные названия: Это не суп из белки, это «Лесной сюрприз»~ */
  IF ~~ THEN EXIT
END

IF ~  RandomNum(14,5)
~ THEN BEGIN 4 // from:
  SAY #63152 /* ~Говорят, что ты герой. Знаешь, кто настоящие герои? Солдаты которые сами стирают.~ */
  IF ~~ THEN EXIT
END

IF ~  RandomNum(14,6)
~ THEN BEGIN 5 // from:
  SAY #63153 /* ~Если завтра можешь умереть, вероятно потратишь сегодня побольше.~ */
  IF ~~ THEN EXIT
END

IF ~  RandomNum(14,7)
~ THEN BEGIN 6 // from:
  SAY #63154 /* ~В лагере всегда есть вещи, которые нужно сделать, вот что я тебе скажу.~ */
  IF ~~ THEN EXIT
END

IF ~  RandomNum(14,8)
~ THEN BEGIN 7 // from:
  SAY #63155 /* ~Я буду рад, когда этот злополучный Поход закончится.~ */
  IF ~~ THEN EXIT
END

IF ~  RandomNum(14,9)
~ THEN BEGIN 8 // from:
  SAY #63156 /* ~Может война и плоха для людей, но хороша для бизнеса.~ */
  IF ~~ THEN EXIT
END

IF ~  RandomNum(14,10)
~ THEN BEGIN 9 // from:
  SAY #63157 /* ~Солдаты могут получить припасы в палатке интенданта.~ */
  IF ~~ THEN EXIT
END

IF ~  RandomNum(14,11)
~ THEN BEGIN 10 // from:
  SAY #63158 /* ~Хорошо снабжаемый лагерь поддерживает мораль на высоте.~ */
  IF ~~ THEN EXIT
END

IF ~  RandomNum(14,12)
~ THEN BEGIN 11 // from:
  SAY #63159 /* ~Слава богам здесь нет кавалеристов. Тогда бы у нас была куча работы по уборке.~ */
  IF ~~ THEN EXIT
END

IF ~  RandomNum(14,13)
~ THEN BEGIN 12 // from:
  SAY #63160 /* ~Как решить проблему пленных освободителей? Мечом, вот что я скажу. Решить проблему мечом.~ */
  IF ~~ THEN EXIT
END

IF ~  RandomNum(14,14)
~ THEN BEGIN 13 // from:
  SAY #63161 /* ~Я рад, что мы не идем зимой. Это тяжело.~ */
  IF ~~ THEN EXIT
END
