// creator  : /tmp/.mount_NearInHPgIKG/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate - Enhanced Edition
// resource : BDPOOL47.DLG
// source   : sod-dlc/Dialog.bif
// dialog   : lang/en_US/dialog.tlk
// dialogF  : lang/en_US/dialogf.tlk

BEGIN ~BDPOOL47~

IF ~  RandomNum(12,1)
~ THEN BEGIN 0 // from:
  SAY #63192 /* ~Здесь важнейшее место. Мы не можем впустить никого, кроме освободителей. Остальные зависят от нас!~ */
  IF ~~ THEN EXIT
END

IF ~  RandomNum(12,2)
~ THEN BEGIN 1 // from:
  SAY #63193 /* ~Огры жили здесь, когда мы прибыли. Некоторые умерли, некоторые бежали. Обратить их в бегство - лучшее веселье за последние дни.~ */
  IF ~~ THEN EXIT
END

IF ~  RandomNum(12,3)
~ THEN BEGIN 2 // from:
  SAY #63194 /* ~Приветствую, <PRO_SIRMAAM>.~ */
  IF ~~ THEN EXIT
END

IF ~  RandomNum(12,4)
~ THEN BEGIN 3 // from:
  SAY #63195 /* ~Мне нравится здесь. Более мирно, чем в замке.~ */
  IF ~~ THEN EXIT
END

IF ~  RandomNum(12,5)
~ THEN BEGIN 4 // from:
  SAY #63196 /* ~Здешние белки любят стащить твой ужин, стоит отвернуться. Я убиваю их, когда замечаю. Тебе стоит делать также.~ */
  IF ~~ THEN EXIT
END

IF ~  RandomNum(12,6)
~ THEN BEGIN 5 // from:
  SAY #63197 /* ~Что вам нужно, <PRO_SIRMAAM>?~ */
  IF ~~ THEN EXIT
END

IF ~  RandomNum(12,7)
~ THEN BEGIN 6 // from:
  SAY #63198 /* ~Держите ухо востро. Враги могут использовать деревья как прикрытие.~ */
  IF ~~ THEN EXIT
END

IF ~  RandomNum(12,8)
~ THEN BEGIN 7 // from:
  SAY #63199 /* ~Мы удержим пещеры или умрем пытаясь.~ */
  IF ~~ THEN EXIT
END

IF ~  RandomNum(12,9)
~ THEN BEGIN 8 // from:
  SAY #63200 /* ~Я поклялся служить Каэлар. Что бы она не приказала, я исполню.~ */
  IF ~~ THEN EXIT
END

IF ~  RandomNum(12,10)
~ THEN BEGIN 9 // from:
  SAY #63201 /* ~Эти пещеры принадлежат Сияющей Леди.~ */
  IF ~~ THEN EXIT
END

IF ~  RandomNum(12,11)
~ THEN BEGIN 10 // from:
  SAY #63202 /* ~Я слышал, что тем, кто работает в пещерах, нечего делать. Разве это не здорово?~ */
  IF ~~ THEN EXIT
END

IF ~  RandomNum(12,12)
~ THEN BEGIN 11 // from:
  SAY #63203 /* ~Будьте осторожны, если пойдете в лес. Вокруг полно волков. И чего похуже.~ */
  IF ~~ THEN EXIT
END
