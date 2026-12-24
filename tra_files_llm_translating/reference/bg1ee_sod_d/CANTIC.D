// creator  : /tmp/.mount_NearInHPgIKG/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate - Enhanced Edition
// resource : CANTIC.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : lang/en_US/dialogf.tlk

BEGIN ~CANTIC~

IF ~  True()
~ THEN BEGIN 0 // from:
  SAY #18758 /* ~Когда-то я был бардом. Я знал все когда-либо написанные песни и мог прекрасно их исполнять. Но теперь мое горло забито пылью, а мои легкие зачахли в этом холодном воздухе. Тысяча проклятий на этого Даваэорна и на того, кто его нанял!~ */
  IF ~~ THEN EXIT
END
