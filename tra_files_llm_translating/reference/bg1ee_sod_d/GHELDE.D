// creator  : /tmp/.mount_NearInHPgIKG/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate - Enhanced Edition
// resource : GHELDE.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : lang/en_US/dialogf.tlk

BEGIN ~GHELDE~

IF ~  False()
~ THEN BEGIN 0 // from:
  SAY #15499 /* ~Иди и проявляй свое благочестие где-нибудь еще, тупица. Здесь этому не место.~ */
  IF ~~ THEN EXIT
END

IF ~  False()
~ THEN BEGIN 1 // from:
  SAY #15500 /* ~Одной моей старой «подруге» слишком сильно приглянулись мои сапоги. Ее зовут Пилар, и она, скорее всего, скрывается в гостинице «Дружеская рука», насколько я ее знаю. Я хочу получить назад свои сапоги, и мне всё равно, как ты это сделаешь.~ */
  IF ~~ THEN JOURNAL #15797 /* ~Сегодня в переулке я случайно натолкнулся на грязного мелкого гнома по имени Гелдехар. Он заявил, что Пилар, его давняя «подруга», которая в настоящее время остановилась в гостинице «Дружеская рука», украла его сапоги и теперь он хочет получить их обратно. Похоже, Гелдехара совершенно не волнует, каким путем я их раздобуду, и подозреваю, что слово «подруга» он употребил исключительно для отвода глаз.~ */ EXIT
END

IF ~  False()
~ THEN BEGIN 2 // from:
  SAY #15501 /* ~Вижу, моих сапог у тебя нет. Не испытывай мое терпение, со мной лучше не связываться.~ */
  IF ~~ THEN EXIT
END

IF ~  False()
~ THEN BEGIN 3 // from:
  SAY #15502 /* ~Мои сапоги... Погоди секунду, дай-ка я их надену...~ */
  IF ~~ THEN EXIT
END

IF ~  False()
~ THEN BEGIN 4 // from:
  SAY #15503 /* ~Твоя услуга была очень кстати. Вот 90 золотых на черный день...~ */
  IF ~~ THEN DO ~AddexperienceParty(400)
~ EXIT
END

IF ~~ THEN BEGIN 5 // from:
  SAY #15504 /* ~А, мои сапоги. Отличная работа. В благодарность за это, позволь я исцелю твои раны.~ */
  IF ~~ THEN DO ~AddexperienceParty(400)
~ EXIT
END

IF ~  False()
~ THEN BEGIN 6 // from:
  SAY #15505 /* ~Твои постоянные визиты не очень-то благоразумны. Я требую прекратить их немедленно.~ */
  IF ~~ THEN EXIT
END

IF ~  False()
~ THEN BEGIN 7 // from:
  SAY #15506 /* ~Храбрость зашкаливает, да?~ */
  IF ~~ THEN EXIT
END
