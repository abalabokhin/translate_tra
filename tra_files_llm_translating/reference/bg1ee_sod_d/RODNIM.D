// creator  : /tmp/.mount_NearInHPgIKG/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate - Enhanced Edition
// resource : RODNIM.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : lang/en_US/dialogf.tlk

BEGIN ~RODNIM~

IF ~  True()
~ THEN BEGIN 0 // from:
  SAY #11786 /* ~Эй, <GIRLBOY>. Если хочешь попасть во дворец, то тебе не повезло. Простонародью туда вход закрыт. Великие Герцоги никого не пускают, если только там не проходит какое-то особое событие.~ */
  IF ~~ THEN DO ~EscapeArea()
~ EXIT
END
