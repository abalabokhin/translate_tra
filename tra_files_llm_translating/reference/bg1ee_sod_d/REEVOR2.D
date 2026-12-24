// creator  : /tmp/.mount_NearInHPgIKG/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate - Enhanced Edition
// resource : REEVOR2.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : lang/en_US/dialogf.tlk

BEGIN ~REEVOR2~

IF ~  NumberOfTimesTalkedTo(0)
~ THEN BEGIN 0 // from:
  SAY #16849 /* ~Тебе вздумалось покинуть свой пост без разрешения, солдат! Ты ждешь прощения? Ты ждешь освобождения? Ну, уж нет! Ты сделаешь пятьсот отжиманий, и сделаешь их НЕМЕДЛЕННО!~ */
  IF ~~ THEN EXIT
END

IF ~  True()
~ THEN BEGIN 1 // from:
  SAY #16850 /* ~Жалкое и поганое крысиное дерьмо, вот ты кто...~ */
  IF ~~ THEN EXIT
END
