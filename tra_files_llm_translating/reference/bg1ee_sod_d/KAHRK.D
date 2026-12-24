// creator  : /tmp/.mount_NearInHPgIKG/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate - Enhanced Edition
// resource : KAHRK.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : lang/en_US/dialogf.tlk

BEGIN ~KAHRK~

IF ~  True()
~ THEN BEGIN 0 // from:
  SAY #18432 /* ~Я свободен... наконец-то. Прежде чем умереть, смертное существо, знай, что тебе посчастливилось оказать услугу КАРКУ, величайшему из огров-магов. Твоя смерть напитает меня силой, потому что пока я еще слаб.~ */
  IF ~~ THEN DO ~Enemy()
~ EXIT
END
