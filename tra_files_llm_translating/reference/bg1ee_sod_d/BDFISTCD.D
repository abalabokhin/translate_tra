// creator  : /tmp/.mount_NearInHPgIKG/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate - Enhanced Edition
// resource : BDFISTCD.DLG
// source   : sod-dlc/Dialog.bif
// dialog   : lang/en_US/dialog.tlk
// dialogF  : lang/en_US/dialogf.tlk

BEGIN ~BDFISTCD~

IF ~  AreaCheck("bd0104")
Global("bd_player_exiled","global",1)
RandomNum(2,1)
~ THEN BEGIN 0 // from:
  SAY #69843 /* ~Это позор. Ты сделал всё, что мог для этого города, и такова твоя награда? Это неправильно, скажу я тебе.~ [BD69843] */
  IF ~~ THEN EXIT
END

IF ~  AreaCheck("bd0104")
Global("bd_player_exiled","global",1)
RandomNum(2,2)
Gender(Player1,FEMALE)
~ THEN BEGIN 1 // from:
  SAY #69845 /* ~Мне всё равно, что они говорят о девице Сильвершилд. Ты убил Саревока. Ты закрыл врата Девяти Адов. Нужно быть стальным человеком, чтобы сделать такое...~ [BD69845] */
  IF ~~ THEN EXIT
END

IF ~  AreaCheck("bd0104")
Global("bd_player_exiled","global",1)
RandomNum(2,2)
~ THEN BEGIN 2 // from:
  SAY #70378 /* ~Меня не волнует, что говорят о девице Сильвершилд. Ты убил Саревока. Ты закрыл портал в Девять Адов. Нужно быть стальным человеком, чтобы сделать такое.~ [BD70378] */
  IF ~~ THEN EXIT
END
