// creator  : /tmp/.mount_NearInHPgIKG/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate - Enhanced Edition
// resource : TORLOB.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : lang/en_US/dialogf.tlk

BEGIN ~TORLOB~
//////////////////////////////////////////////////
// WARNING: this file contains non-trivial WEIGHTs
//////////////////////////////////////////////////

IF WEIGHT #1 /* Triggers after states #: 2 even though they appear after this state */
~  NumberOfTimesTalkedTo(0)
~ THEN BEGIN 0 // from:
  SAY #8470 /* ~Я хочу поговорить с тобой! Ты вымогаешь деньги у одной моей подруги, и она наняла меня, чтобы с тобой разобраться! Она покинула город, но я остался здесь, чтобы отбить тебе голову! Тебе не уйти отсюда живьем, не уйти!~ */
  IF ~~ THEN DO ~Enemy()
~ EXIT
END

IF WEIGHT #2 /* Triggers after states #: 2 even though they appear after this state */
~  True()
~ THEN BEGIN 1 // from:
  SAY #8471 /* ~Пора отправляться на покой!~ */
  IF ~~ THEN DO ~Enemy()
~ EXIT
END

IF WEIGHT #0 ~  StateCheck(Myself,STATE_CHARMED)
~ THEN BEGIN 2 // from:
  SAY #8472 /* ~Теперь я твой друг! Итак, о чём поговорим? Тебе доводилось видеть какие-нибудь симпатичные блестящие вещички в последнее время?~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 3 // from:
  SAY #9067 /* ~Я прибью тебя прямо сейчас! Получишь по заслугам!~ */
  IF ~~ THEN EXIT
END
