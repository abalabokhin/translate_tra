// creator  : /tmp/.mount_NearInHPgIKG/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate - Enhanced Edition
// resource : CUTCHAR.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : lang/en_US/dialogf.tlk

BEGIN ~CUTCHAR~

IF ~~ THEN BEGIN 0 // from:
  SAY #14136 /* ~Хороший вопрос, парень. Полагаю, мы первые, кто войдет в эту комнату за последние пять тысяч лет. Сами боги Нетерила в те времена были еще молоды.~ */
  IF ~~ THEN EXTERN ~DIGGER~ 7
END

IF ~  True()
~ THEN BEGIN 1 // from:
  SAY #14137 /* ~Теперь, мы сможем получить достоверную информацию о том, какими на самом деле были представители этой расы!~ */
  IF ~~ THEN EXTERN ~DIGGER~ 6
END
