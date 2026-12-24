// creator  : /tmp/.mount_NearInHPgIKG/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate - Enhanced Edition
// resource : BDPOOL06.DLG
// source   : sod-dlc/Dialog.bif
// dialog   : lang/en_US/dialog.tlk
// dialogF  : lang/en_US/dialogf.tlk

BEGIN ~BDPOOL06~

IF ~  RandomNum(14,1)
~ THEN BEGIN 0 // from:
  SAY #62718 /* ~Я слышал о тебе. Как можем мы доверять тому, в чьих венах течёт кровь Баала?~ */
  IF ~~ THEN EXIT
END

IF ~  RandomNum(14,2)
~ THEN BEGIN 1 // from:
  SAY #62719 /* ~Мне нечего сказать таким как ты.~ */
  IF ~~ THEN EXIT
END

IF ~  RandomNum(14,3)
~ THEN BEGIN 2 // from:
  SAY #62720 /* ~Ты больше никого не одурачишь. Мы следим за тобой.~ */
  IF ~~ THEN EXIT
END

IF ~  RandomNum(14,4)
~ THEN BEGIN 3 // from:
  SAY #62721 /* ~Саревок жив, и ты его марионетка! Я докажу это!~ */
  IF ~~ THEN EXIT
END

IF ~  RandomNum(14,5)
~ THEN BEGIN 4 // from:
  SAY #62722 /* ~Кровь расскажет. Ты не можешь сражаться с своей сущностью. Я скажу, все слухи о тебе правдивы!~ */
  IF ~~ THEN EXIT
END

IF ~  RandomNum(14,6)
~ THEN BEGIN 5 // from:
  SAY #62723 /* ~Яблоко от яблони недалёко падает. И если слухи верны, то твоё яблоко действительно падает с испорченной яблони.~ */
  IF ~~ THEN EXIT
END

IF ~  RandomNum(14,7)
~ THEN BEGIN 6 // from:
  SAY #62724 /* ~Журнал Саревока утверждает, что вы родственники! Что ты на это скажешь, дитя убийств?~ */
  IF ~~ THEN EXIT
END

IF ~  RandomNum(14,8)
~ THEN BEGIN 7 // from:
  SAY #62725 /* ~Почему мы должны верить всему, что ты говоришь?~ */
  IF ~~ THEN EXIT
END

IF ~  RandomNum(14,9)
~ THEN BEGIN 8 // from:
  SAY #62726 /* ~Сильвершилд глупец, доверяя тебе. Он пригрел змею на своей груди.~ */
  IF ~~ THEN EXIT
END

IF ~  RandomNum(14,10)
~ THEN BEGIN 9 // from:
  SAY #62727 /* ~Если бы я был в Пламенном Кулаке, я бы больше беспокоился о тебе, чем о походе.~ */
  IF ~~ THEN EXIT
END

IF ~  RandomNum(14,11)
~ THEN BEGIN 10 // from:
  SAY #62728 /* ~От тебя несет тёмным богом! Слухи верны!~ */
  IF ~~ THEN EXIT
END

IF ~  RandomNum(14,12)
~ THEN BEGIN 11 // from:
  SAY #62730 /* ~Ты выше, чем я думал.~ */
  IF ~~ THEN EXIT
END

IF ~  RandomNum(14,13)
~ THEN BEGIN 12 // from:
  SAY #62731 /* ~Какой-то ты не такой, не так ли? Я могу сказать это, просто глядя на тебя.~ */
  IF ~~ THEN EXIT
END

IF ~  RandomNum(14,14)
~ THEN BEGIN 13 // from:
  SAY #62732 /* ~Проваливай из нашего города! Вратам Балдура не нужен еще один Саревок!~ */
  IF ~~ THEN EXIT
END
