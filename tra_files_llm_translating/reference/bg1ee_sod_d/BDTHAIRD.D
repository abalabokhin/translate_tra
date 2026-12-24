// creator  : /tmp/.mount_NearInHPgIKG/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate - Enhanced Edition
// resource : BDTHAIRD.DLG
// source   : sod-dlc/Dialog.bif
// dialog   : lang/en_US/dialog.tlk
// dialogF  : lang/en_US/dialogf.tlk

BEGIN ~BDTHAIRD~

IF ~  True()
~ THEN BEGIN 0 // from:
  SAY #65696 /* ~Ищешь место для отдыха, герой? Я могу предложить тебе место в одной из этих палаток.~ */
  IF ~~ THEN REPLY #65697 /* ~Да, я хотел бы отдохнуть.~ */ GOTO 2
  IF ~~ THEN REPLY #65698 /* ~Что ты тут делаешь?~ */ GOTO 1
  IF ~~ THEN REPLY #50953 /* ~Не сейчас.~ */ GOTO 3
END

IF ~~ THEN BEGIN 1 // from: 0.1
  SAY #65699 /* ~Я помогаю интенданту правильно распределить лагерные принадлежности. Я отвечаю за палатки, спальные места, одеяла и тому подобное. Могу я предложить тебе место для сна?~ */
  IF ~~ THEN REPLY #65697 /* ~Да, я хотел бы отдохнуть.~ */ GOTO 2
  IF ~~ THEN REPLY #50953 /* ~Не сейчас.~ */ GOTO 3
END

IF ~~ THEN BEGIN 2 // from: 0.0 1.0
  SAY #65700 /* ~Я уверен, что смогу найти тебе местечко.~ */
  IF ~~ THEN DO ~StartStore("bdthaird",LastTalkedToBy(Myself))
~ EXIT
END

IF ~~ THEN BEGIN 3 // from: 0.2 1.1
  SAY #65701 /* ~Дай мне знать, если ты захочешь отдохнуть позже.~ */
  IF ~~ THEN EXIT
END
