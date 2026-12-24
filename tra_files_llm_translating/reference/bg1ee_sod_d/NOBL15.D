// creator  : /tmp/.mount_NearInHPgIKG/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate - Enhanced Edition
// resource : NOBL15.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : lang/en_US/dialogf.tlk

BEGIN ~NOBL15~

IF ~~ THEN BEGIN 0 // from:
  SAY #8851 /* ~Мне казалось, я заплатил за отдельную комнату. Ты ведь исчезнешь отсюда, не так ли?~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 1 // from:
  SAY #8852 /* ~Если ты не из прислуги, то у меня нет желания с тобой разговаривать.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 2 // from:
  SAY #8853 /* ~Нынче в гостиницах мало народу. Ты без труда сможешь найти себе другую комнату.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 3 // from:
  SAY #9141 /* ~Не подходи! Я отлуплю тебя, вот увидишь!~ */
  IF ~~ THEN EXIT
END
