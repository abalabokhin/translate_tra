// creator  : /tmp/.mount_NearInHPgIKG/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate - Enhanced Edition
// resource : SHOP06.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : lang/en_US/dialogf.tlk

BEGIN ~SHOP06~

IF ~  True()
~ THEN BEGIN 0 // from:
  SAY #15386 /* ~Боюсь, что ассортимент не такой широкий, каким должен быть, но я стараюсь держать под рукой запас основных товаров.~ */
  IF ~~ THEN REPLY #15387 /* ~Думаю, меня это устроит. Давай взглянем, а?~ */ DO ~StartStore("sto1320",LastTalkedToBy(Myself))
~ EXIT
  IF ~~ THEN REPLY #15388 /* ~Пожалуй, я зайду в другой раз, когда на полках будет не так пусто.~ */ EXIT
END
