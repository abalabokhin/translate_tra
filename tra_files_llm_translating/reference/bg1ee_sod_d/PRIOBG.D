// creator  : /tmp/.mount_NearInHPgIKG/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate - Enhanced Edition
// resource : PRIOBG.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : lang/en_US/dialogf.tlk

BEGIN ~PRIOBG~

IF ~  False()
~ THEN BEGIN 0 // from:
  SAY #15401 /* ~Да проведет тебя Огма по извилистым путям познания, путн<MANWOMAN>. Очевидно, переполняющая тебя мудрость и привела тебя сюда, в Развернутый Свиток. Чем я могу помочь тебе?~ */
  IF ~~ THEN REPLY #15402 /* ~Для начала, может, просветишь меня, чем вы тут на самом деле занимаетесь...~ */ EXIT
  IF ~~ THEN REPLY #15403 /* ~Кто мудр, тот знает, когда может позволить себе подобные излишества. Возможно, в другой раз.~ */ EXIT
END
