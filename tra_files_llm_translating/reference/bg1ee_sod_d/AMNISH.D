// creator  : /tmp/.mount_NearInHPgIKG/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate - Enhanced Edition
// resource : AMNISH.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : lang/en_US/dialogf.tlk

BEGIN ~AMNISH~

IF ~  True()
~ THEN BEGIN 0 // from:
  SAY #10142 /* ~Что за..? Это ты? Хочешь сказать, что вот так просто прогулявшись по нашим шахтам, тебе удалось решить все проблемы? Похвально, <GIRLBOY>. Твой геройский поступок никогда не забудут в Нашкеле!~ */
  IF ~~ THEN EXIT
END
