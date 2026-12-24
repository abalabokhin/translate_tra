// creator  : /tmp/.mount_NearInHPgIKG/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate - Enhanced Edition
// resource : TETHTO3.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : lang/en_US/dialogf.tlk

BEGIN ~TETHTO3~

IF ~~ THEN BEGIN 0 // from:
  SAY #20544 /* ~Мы с Эльминстером какое-то время подозревали это. Когда Саревок удалился из своего логова, Эльминстеру наконец удалось обнаружить твоего приемного отца и доставить в безопасное место... Прости меня, <CHARNAME>. Мне следовало рассказать тебе это раньше. Но должен ли я был возродить в тебе надежду лишь для того, чтобы потом снова обратить ее в прах? Не настолько еще зачерствело мое сердце, чтобы я был способен поступить так.~ [TETHT01] */
  IF ~~ THEN EXTERN ~ELMINS4~ 1
END
