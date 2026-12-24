// creator  : /tmp/.mount_NearInHPgIKG/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate - Enhanced Edition
// resource : BDPOOL28.DLG
// source   : sod-dlc/Dialog.bif
// dialog   : lang/en_US/dialog.tlk
// dialogF  : lang/en_US/dialogf.tlk

BEGIN ~BDPOOL28~

IF ~  RandomNum(15,1)
~ THEN BEGIN 0 // from:
  SAY #62970 /* ~Как здесь идут дела? Напряженность, похоже, выше чем обычно.~ */
  IF ~~ THEN EXIT
END

IF ~  RandomNum(15,2)
~ THEN BEGIN 1 // from:
  SAY #62971 /* ~Почти наступило время моей смены. Извините меня.~ */
  IF ~~ THEN EXIT
END

IF ~  RandomNum(15,3)
~ THEN BEGIN 2 // from:
  SAY #62972 /* ~Мы последняя линия обороны на случай, если освободители прорвутся через стены. Если мы их не удержим, нас всех просто вырежут.~ */
  IF ~~ THEN EXIT
END

IF ~  RandomNum(15,4)
~ THEN BEGIN 3 // from:
  SAY #62973 /* ~Освободителям лучше понадеяться не встречаться с лезвием моего клинка.~ */
  IF ~~ THEN EXIT
END

IF ~  RandomNum(15,5)
~ THEN BEGIN 4 // from:
  SAY #62974 /* ~Мой собственный брат среди осаждающих. Я пытался поговорить говорить с ним издалека, но его глаза... как у одержимого. Как он мог так отвернуться от меня? Наша мать погибла во время последней Войны Драконьего Копья, но... я отказываюсь верить, что он зашёл так далеко.~ */
  IF ~~ THEN EXIT
END

IF ~  RandomNum(15,6)
~ THEN BEGIN 5 // from:
  SAY #62975 /* ~Приветствую, <PRO_SIRMAAM>.~ */
  IF ~~ THEN EXIT
END

IF ~  RandomNum(15,7)
~ THEN BEGIN 6 // from:
  SAY #62976 /* ~Если мы не остановим освободителей здесь, неизвестно, как далеко они продвинутся. Наши припасы могут обеспечить их на недели или месяцы. ~ */
  IF ~~ THEN EXIT
END

IF ~  RandomNum(15,8)
~ THEN BEGIN 7 // from:
  SAY #62977 /* ~Я знаю, некоторые говорят, что тебе нельзя доверять, но я думаю, что ты здесь, чтобы помочь нам. Я отказываюсь верить слухам.~ */
  IF ~~ THEN EXIT
END

IF ~  RandomNum(15,9)
~ THEN BEGIN 8 // from:
  SAY #62978 /* ~Я бы рад поговорить с вами, но мои обязанности не ждут.~ */
  IF ~~ THEN EXIT
END

IF ~  RandomNum(15,10)
~ THEN BEGIN 9 // from:
  SAY #62979 /* ~Я знаю, кто ты, и предпочел бы не говорить с тобой. ~ */
  IF ~~ THEN EXIT
END

IF ~  RandomNum(15,11)
~ THEN BEGIN 10 // from:
  SAY #62980 /* ~Прошлой ночью мне приснилось, как Кхалид разговаривает со мной, но всё, что он сказал, вывернулось наизнанку. Думаешь, это предзнаменование? ~ */
  IF ~~ THEN EXIT
END

IF ~  RandomNum(15,12)
~ THEN BEGIN 11 // from:
  SAY #62981 /* ~Снаружи вы можете видеть небо, но смерть может обрушиться сверху в любое время. Здесь же есть только тени. Не уверен, какой вариант хуже.~ */
  IF ~~ THEN EXIT
END

IF ~  RandomNum(15,13)
~ THEN BEGIN 12 // from:
  SAY #62982 /* ~Я поминаю тех, кто пал от рук освободителей.~ */
  IF ~~ THEN EXIT
END

IF ~  RandomNum(15,14)
~ THEN BEGIN 13 // from:
  SAY #62983 /* ~Присоединись к каравану, говорили они. Посмотришь Фаэрун, говорили они. Нужно было идти в моряки.~ */
  IF ~~ THEN EXIT
END

IF ~  RandomNum(15,15)
~ THEN BEGIN 14 // from:
  SAY #62984 /* ~Здесь начинает вонять потными спальниками.~ */
  IF ~~ THEN EXIT
END
