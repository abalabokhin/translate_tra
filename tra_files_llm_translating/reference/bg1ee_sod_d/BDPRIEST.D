// creator  : /tmp/.mount_NearInHPgIKG/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate - Enhanced Edition
// resource : BDPRIEST.DLG
// source   : sod-dlc/Dialog.bif
// dialog   : lang/en_US/dialog.tlk
// dialogF  : lang/en_US/dialogf.tlk

BEGIN ~BDPRIEST~

IF ~  RandomNum(4,1)
~ THEN BEGIN 0 // from:
  SAY #66619 /* ~Жаль, что мы не можем принять больше беженцев, но наши ресурсы ограничены.~ */
  IF ~~ THEN EXIT
END

IF ~  RandomNum(4,2)
~ THEN BEGIN 1 // from:
  SAY #66620 /* ~Я только хочу, чтобы Великие Герцоги посетили нас здесь. Иногда я боюсь, что они слепы к этим страданиям.~ */
  IF ~~ THEN EXIT
END

IF ~  RandomNum(4,3)
~ THEN BEGIN 2 // from:
  SAY #66621 /* ~Мужчина Калишита оказал нам большую помощь, даже если я нахожу его проповедником.~ */
  IF ~~ THEN EXIT
END

IF ~  RandomNum(4,4)
~ THEN BEGIN 3 // from:
  SAY #66622 /* ~Мир тебе, мой друг. Я надеюсь, что ты сможешь поднять настроение этим душам.~ */
  IF ~~ THEN EXIT
END
