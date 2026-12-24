// creator  : /tmp/.mount_NearInHPgIKG/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate - Enhanced Edition
// resource : BDPOOL23.DLG
// source   : sod-dlc/Dialog.bif
// dialog   : lang/en_US/dialog.tlk
// dialogF  : lang/en_US/dialogf.tlk

BEGIN ~BDPOOL23~

IF ~  RandomNum(15,1)
~ THEN BEGIN 0 // from:
  SAY #62902 /* ~Освободители окопались лучше, чем мы думали. Они захватили мост Боарескира и осадили Бриджфорт.~ */
  IF ~~ THEN EXIT
END

IF ~  RandomNum(15,2)
~ THEN BEGIN 1 // from:
  SAY #62903 /* ~Когда мы начнем что-то делать?Мы должны выступить против освободителей, осаждающим Бриджфорт~ */
  IF ~~ THEN EXIT
END

IF ~  RandomNum(15,3)
~ THEN BEGIN 2 // from:
  SAY #62904 /* ~Похоже, Бриджфорт сдерживает освободителей, но это не продлится вечно.~ */
  IF ~~ THEN EXIT
END

IF ~  RandomNum(15,4)
~ THEN BEGIN 3 // from:
  SAY #62905 /* ~Мы должны снять эту осаду. Нам нужно пересечь Мост Боарескира, если мы хотим идти на запад и соединиться с нашими союзниками.~ */
  IF ~~ THEN EXIT
END

IF ~  RandomNum(15,5)
~ THEN BEGIN 4 // from:
  SAY #62906 /* ~Крысиное рагу на ужин? ОПЯТЬ?~ */
  IF ~~ THEN EXIT
END

IF ~  RandomNum(15,6)
~ THEN BEGIN 5 // from:
  SAY #62907 /* ~Я порвал свою счастливую тетиву. Для меня все кончено. Мне конец.~ */
  IF ~~ THEN EXIT
END

IF ~  RandomNum(15,7)
~ THEN BEGIN 6 // from:
  SAY #62908 /* ~Есть ли успехи с осадой Бриджфорта? Мы готовы помочь, чем сможем.~ */
  IF ~~ THEN EXIT
END

IF ~  RandomNum(15,8)
~ THEN BEGIN 7 // from:
  SAY #62909 /* ~С вами на нашей стороне, я уверен в победе.~ */
  IF ~~ THEN EXIT
END

IF ~  RandomNum(15,9)
~ THEN BEGIN 8 // from:
  SAY #62910 /* ~Говорят, именно на мосту Боярескира Кирик поразил Повелителя Убийств. С тех пор вода ниже по течению отравлена.~ */
  IF ~~ THEN EXIT
END

IF ~  RandomNum(15,10)
~ THEN BEGIN 9 // from:
  SAY #62911 /* ~Этот лагерь освободителей заставляет меня нервничать. Что они замышляют?~ */
  IF ~~ THEN EXIT
END

IF ~  RandomNum(15,11)
~ THEN BEGIN 10 // from:
  SAY #62912 /* ~У нас одни из лучших солдат Побережья Меча. Отдайте приказ и мы снесем оборону освободителей!~ */
  IF ~~ THEN EXIT
END

IF ~  RandomNum(15,12)
~ THEN BEGIN 11 // from:
  SAY #62913 /* ~После железного кризиса я всегда ношу запасной меч, на случай если первый сломается. ~ */
  IF ~~ THEN EXIT
END

IF ~  RandomNum(15,13)
~ THEN BEGIN 12 // from:
  SAY #62914 /* ~Я слышал, командир освободителей под Бриджфортом практически легенда за его свершения в последней войне Драконьего Копья.~ */
  IF ~~ THEN EXIT
END

IF ~  RandomNum(15,14)
~ THEN BEGIN 13 // from:
  SAY #62915 /* ~Приятного вам дня, и будь проклят Освободительный поход!~ */
  IF ~~ THEN EXIT
END

IF ~  RandomNum(15,15)
~ THEN BEGIN 14 // from:
  SAY #62916 /* ~У меня есть чем заняться и без болтовни с тобой.~ */
  IF ~~ THEN EXIT
END
