// creator  : /tmp/.mount_NearInHPgIKG/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate - Enhanced Edition
// resource : INNKN2.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : lang/en_US/dialogf.tlk

BEGIN ~INNKN2~

IF ~  True()
~ THEN BEGIN 0 // from:
  SAY #3586 /* ~Окажи себе услугу, не выходи на улицу сегодня вечером. Я слышал, по ночам творятся очень странные вещи.~ */
  IF ~~ THEN REPLY #15275 /* ~Что ты можешь сегодня предложить?~ */ DO ~StartStore("Inn4801",LastTalkedToBy(Myself))
~ EXIT
  IF ~~ THEN REPLY #15276 /* ~На данный момент мне ничего не нужно.~ */ EXIT
END

IF ~  False()
~ THEN BEGIN 1 // from:
  SAY #3587 /* ~Тебе когда-нибудь приходилось танцевать с дьяволом при бледном свете луны? Ну, и мне нет.~ */
  IF ~~ THEN EXIT
END
