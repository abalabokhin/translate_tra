// creator  : /tmp/.mount_NearInHPgIKG/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate - Enhanced Edition
// resource : BDPOOL24.DLG
// source   : sod-dlc/Dialog.bif
// dialog   : lang/en_US/dialog.tlk
// dialogF  : lang/en_US/dialogf.tlk

BEGIN ~BDPOOL24~

IF ~  RandomNum(15,1)
~ THEN BEGIN 0 // from:
  SAY #62917 /* ~Каэлар приведет нас к победе! Погибшие восстанут!~ */
  IF ~~ THEN EXIT
END

IF ~  RandomNum(15,2)
~ THEN BEGIN 1 // from:
  SAY #62918 /* ~Мы на правильной стороне истории, <PRO_RACE>. Наши враги просто не понимают, к чему мы стремимся.~ */
  IF ~~ THEN EXIT
END

IF ~  RandomNum(15,3)
~ THEN BEGIN 2 // from:
  SAY #62919 /* ~У меня болят ноги. Я не привык так много маршировать, но все это будет стоить того, если я смогу спасти свою возлюбленную.~ */
  IF ~~ THEN EXIT
END

IF ~  RandomNum(15,4)
~ THEN BEGIN 3 // from:
  SAY #62920 /* ~Я был чистильщиком стоков. Здесь лучше.~ */
  IF ~~ THEN EXIT
END

IF ~  RandomNum(15,5)
~ THEN BEGIN 4 // from:
  SAY #62921 /* ~Ты уже видел Каэлар? Говорят она блистает как солнце.~ */
  IF ~~ THEN EXIT
END

IF ~  RandomNum(15,6)
~ THEN BEGIN 5 // from:
  SAY #62922 /* ~Божественная защита, дарованная Каэлар и её последователям, приведет нас к триумфу. Никогда не забывайте, боги с нами.~ */
  IF ~~ THEN EXIT
END

IF ~  RandomNum(15,7)
~ THEN BEGIN 6 // from:
  SAY #62923 /* ~Некоторые из командиров Похода имеют... проблемное прошлое. Но я доверяю правосудию Сияющей Леди. Она знает, как лучше.~ */
  IF ~~ THEN EXIT
END

IF ~  RandomNum(15,8)
~ THEN BEGIN 7 // from:
  SAY #62924 /* ~Мы возьмем этот форт или умрём, пытаясь это сделать! Все, кто бросает вызов нашему праведному Освободительному походу, должны быть наказаны!~ */
  IF ~~ THEN EXIT
END

IF ~  RandomNum(15,9)
~ THEN BEGIN 8 // from:
  SAY #62925 /* ~Я скучаю по своей семье, но я здесь делаю нужную работу. Они понимают.~ */
  IF ~~ THEN EXIT
END

IF ~  RandomNum(15,10)
~ THEN BEGIN 9 // from:
  SAY #62926 /* ~Выглядишь знакомо. Мы встречались?~ */
  IF ~~ THEN EXIT
END

IF ~  RandomNum(15,11)
~ THEN BEGIN 10 // from:
  SAY #62927 /* ~Добрый день, <PRO_SIRMAAM>.~ */
  IF ~~ THEN EXIT
END

IF ~  RandomNum(15,12)
~ THEN BEGIN 11 // from:
  SAY #62928 /* ~Мы делаем всё, что нужно Каэлар. ~ */
  IF ~~ THEN EXIT
END

IF ~  RandomNum(15,13)
~ THEN BEGIN 12 // from:
  SAY #62929 /* ~Простите, я не могу сейчасговорить с вами. У меня много дел.~ */
  IF ~~ THEN EXIT
END

IF ~  RandomNum(15,14)
~ THEN BEGIN 13 // from:
  SAY #62930 /* ~Ты выглядишь потерянным.Если тебе нечем заняться, обратись к одному из командиров.~ */
  IF ~~ THEN EXIT
END

IF ~  RandomNum(15,15)
~ THEN BEGIN 14 // from:
  SAY #62931 /* ~Наш Освободительный поход будут помнить на сотни лет. Здесь произойдет перелом в великой войне против зла! ~ */
  IF ~~ THEN EXIT
END
