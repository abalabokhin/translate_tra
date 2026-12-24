// creator  : /tmp/.mount_NearInHPgIKG/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate - Enhanced Edition
// resource : BARSLIM.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : lang/en_US/dialogf.tlk

BEGIN ~BARSLIM~

IF ~  True()
~ THEN BEGIN 0 // from:
  SAY #19616 /* ~Покинь это место! Ух! Зеленая слизь... выползает из подвалов! Беги, пока *задыхается* еще можешь.~ */
  IF ~~ THEN DO ~ActionOverride("MTWSLIM",EscapeArea())
ActionOverride("MTWSLIM2",EscapeArea())
ActionOverride("MTWSLIM3",EscapeArea())
~ EXIT
END
