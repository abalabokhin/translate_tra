// creator  : /tmp/.mount_NearInHPgIKG/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate - Enhanced Edition
// resource : BDPOOL32.DLG
// source   : sod-dlc/Dialog.bif
// dialog   : lang/en_US/dialog.tlk
// dialogF  : lang/en_US/dialogf.tlk

BEGIN ~BDPOOL32~

IF ~  RandomNum(15,1)
~ THEN BEGIN 0 // from:
  SAY #63075 /* ~Мы спасены!~ */
  IF ~~ THEN EXIT
END

IF ~  RandomNum(15,2)
~ THEN BEGIN 1 // from:
  SAY #63076 /* ~Теперь мы можем покинуть этот форт и найти место, чтобы начать все сначала.~ */
  IF ~~ THEN EXIT
END

IF ~  RandomNum(15,3)
~ THEN BEGIN 2 // from:
  SAY #63077 /* ~Вы нанесли освободителям удар, без сомнения, но они далеко не побеждены. Боюсь, я никогда не смогу вернуться домой.~ */
  IF ~~ THEN EXIT
END

IF ~  RandomNum(15,4)
~ THEN BEGIN 3 // from:
  SAY #63078 /* ~Я больше не хочу видеть битв. То, что я испытал, будет преследовать меня до конца дней.~ */
  IF ~~ THEN EXIT
END

IF ~  RandomNum(15,5)
~ THEN BEGIN 4 // from:
  SAY #63079 /* ~Я останусь в форте, пока не решу, куда идти дальше. Все равно дороги сейчас небезопасны.~ */
  IF ~~ THEN EXIT
END

IF ~  RandomNum(15,6)
~ THEN BEGIN 5 // from:
  SAY #63080 /* ~Как думаете, дорога во Врата Балдура безопасна?~ */
  IF ~~ THEN EXIT
END

IF ~  RandomNum(15,7)
~ THEN BEGIN 6 // from:
  SAY #63081 /* ~Я всю битву прятался под кроватью. Кто победил?~ */
  IF ~~ THEN EXIT
END

IF ~  RandomNum(15,8)
~ THEN BEGIN 7 // from:
  SAY #63082 /* ~Если бы я мог найти ферму, нуждающуюся в паре рабочих рук, удалось бы сэкономить немного денег. Тогда однажды у меня снова появится своя ферма.~ */
  IF ~~ THEN EXIT
END

IF ~  RandomNum(15,9)
~ THEN BEGIN 8 // from:
  SAY #63083 /* ~Благодарю за помощь, <PRO_SIRMAAM>. ~ */
  IF ~~ THEN EXIT
END

IF ~  RandomNum(15,10)
~ THEN BEGIN 9 // from:
  SAY #63084 /* ~Я слышал рассказы о вашей смелости, милорд.~ */
  IF ~~ THEN EXIT
END

IF ~  RandomNum(15,11)
~ THEN BEGIN 10 // from:
  SAY #63085 /* ~Битва окончена. Время праздновать, верно? Нужно взять бочонок гномьего эля! Или эльфийского сидр. Нет, нет, определенно эль.~ */
  IF ~~ THEN EXIT
END

IF ~  RandomNum(15,12)
~ THEN BEGIN 11 // from:
  SAY #63086 /* ~Сколько убийств. Я бежал сюда, чтобы убежать от них, но они последовали за мной. Я боюсь идти в крупный город.~ */
  IF ~~ THEN EXIT
END

IF ~  RandomNum(15,13)
~ THEN BEGIN 12 // from:
  SAY #63087 /* ~Интересно, каким будет следующий шаг освободителей. Надеюсь, они оставят нас в покое на время.~ */
  IF ~~ THEN EXIT
END

IF ~  RandomNum(15,14)
~ THEN BEGIN 13 // from:
  SAY #63088 /* ~Ты, наверное, наслаждался. Я слышал рассказы о твоей кровожадности.~ */
  IF ~~ THEN EXIT
END

IF ~  RandomNum(15,15)
~ THEN BEGIN 14 // from:
  SAY #63089 /* ~Насколько я могу судить, каждый в этом форте заслужил бочку золота.~ */
  IF ~~ THEN EXIT
END
