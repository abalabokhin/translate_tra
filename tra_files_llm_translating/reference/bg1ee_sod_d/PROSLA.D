// creator  : /tmp/.mount_NearInHPgIKG/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate - Enhanced Edition
// resource : PROSLA.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : lang/en_US/dialogf.tlk

BEGIN ~PROSLA~

IF ~  NumberOfTimesTalkedTo(0)
~ THEN BEGIN 0 // from:
  SAY #8228 /* ~О-о, какая бесцеремонность! Хочешь посмотреть, плати отдельно, дорогуша.~ */
  IF ~~ THEN EXIT
END

IF ~  True()
~ THEN BEGIN 1 // from:
  SAY #9105 /* ~Он настаивает на том, чтобы я называла себя «Британией». Чтобы я отдалась ему на всю ночь, я так думаю.~ */
  IF ~~ THEN EXIT
END
