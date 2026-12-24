// creator  : /tmp/.mount_NearInHPgIKG/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate - Enhanced Edition
// resource : MTOWN5.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : lang/en_US/dialogf.tlk

BEGIN ~MTOWN5~
//////////////////////////////////////////////////
// WARNING: this file contains non-trivial WEIGHTs
//////////////////////////////////////////////////

IF WEIGHT #1 /* Triggers after states #: 3 even though they appear after this state */
~  RandomNum(3,1)
~ THEN BEGIN 0 // from:
  SAY #3764 /* ~Я азартный парень, да, это так. В начале у меня было 20 золотых, а теперь уже 40. И я заработаю еще, если удача не отвернется от меня. Не одолжишь пару монет, а? Нет, так я и думал.~ */
  IF ~~ THEN EXIT
END

IF WEIGHT #2 /* Triggers after states #: 3 even though they appear after this state */
~  RandomNum(3,2)
~ THEN BEGIN 1 // from:
  SAY #3769 /* ~Да, я толстый, и что с того? Меня это совсем не волнует. Однако я не люблю, когда всякие тощие скелетины постоянно мне об этом напоминают.~ */
  IF ~~ THEN EXIT
END

IF WEIGHT #3 /* Triggers after states #: 3 even though they appear after this state */
~  RandomNum(3,3)
~ THEN BEGIN 2 // from:
  SAY #3772 /* ~ЭЙ! Я не толстый, у меня просто кости широкие.~ */
  IF ~~ THEN EXIT
END

IF WEIGHT #0 ~  StateCheck(Myself,STATE_CHARMED)
~ THEN BEGIN 3 // from:
  SAY #6295 /* ~Хоть мы с тобой и хорошие друзья, но я не особо слежу за событиями. Боюсь, не смогу рассказать тебе ничего интересного.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 4 // from:
  SAY #9169 /* ~Отвали! Я ни капли не доверяю тебе!~ */
  IF ~~ THEN EXIT
END
