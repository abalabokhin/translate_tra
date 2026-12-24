// creator  : /tmp/.mount_NearInHPgIKG/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate - Enhanced Edition
// resource : BDSCRY.DLG
// source   : sod-dlc/Dialog.bif
// dialog   : lang/en_US/dialog.tlk
// dialogF  : lang/en_US/dialogf.tlk

BEGIN ~BDSCRY~

IF ~  True()
~ THEN BEGIN 0 // from:
  SAY #63915 /* ~Хотя воздух в комнате остается неподвижным, вода в бассейне на верху пьедестала рябит и закручивается. Ты задумываешься о людях, которые повлияли на тебя в последнее время, особенно...~ */
  IF ~  Global("bd_sddd12_imoen","LOCALS",0)
~ THEN REPLY #63916 /* ~Имоен...~ */ GOTO 1
  IF ~  Global("bd_sddd12_caelar","LOCALS",0)
~ THEN REPLY #63917 /* ~Каэлар Аргент...~ */ GOTO 2
  IF ~  Global("bd_sddd12_hood","LOCALS",0)
~ THEN REPLY #63918 /* ~Человек в капюшоне...~ */ GOTO 3
  IF ~~ THEN REPLY #63919 /* ~Нет, не могу. Я концентрируюсь и перестаю думать, пока вода в бассейне снова не становится неподвижной.~ */ EXIT
END

IF ~~ THEN BEGIN 1 // from: 0.0
  SAY #64498 /* ~Пока ты задумываешься о ней, вода бассейне становится спокойной. Нечёткое изображение появляется из глубины, быстро обретая ясность. Ты смотришь на разворачивающуюся сцену сверху, как мог бы видеть её бог.~ */
  IF ~~ THEN DO ~SetGlobal("BD_SDDD12_CLOUDY","MYAREA",1)
SetGlobal("bd_sddd12_imoen","LOCALS",1)
StartCutSceneMode()
StartCutSceneEx("bdscry01",FALSE)
~ EXIT
END

IF ~~ THEN BEGIN 2 // from: 0.1
  SAY #64498 /* ~Пока ты задумываешься о ней, вода бассейне становится спокойной. Нечёткое изображение появляется из глубины, быстро обретая ясность. Ты смотришь на разворачивающуюся сцену сверху, как мог бы видеть её бог.~ */
  IF ~~ THEN DO ~SetGlobal("BD_SDDD12_CLOUDY","MYAREA",1)
SetGlobal("bd_sddd12_caelar","LOCALS",1)
StartCutSceneMode()
StartCutSceneEx("bdscry03",FALSE)
~ EXIT
END

IF ~~ THEN BEGIN 3 // from: 0.2
  SAY #64499 /* ~Пока ты задумываешься о нём, вода бассейне становится спокойной. Нечёткое изображение появляется из глубины, быстро обретая ясность. Ты смотришь на разворачивающуюся сцену сверху, как мог бы видеть её бог.~ */
  IF ~~ THEN DO ~SetGlobal("BD_SDDD12_CLOUDY","MYAREA",1)
SetGlobal("bd_sddd12_hood","LOCALS",1)
StartCutSceneMode()
StartCutSceneEx("bdscry05",FALSE)
~ EXIT
END
