// creator  : /tmp/.mount_NearInHPgIKG/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate - Enhanced Edition
// resource : BART13.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : lang/en_US/dialogf.tlk

BEGIN ~BART13~

IF ~  True()
~ THEN BEGIN 0 // from:
  SAY #15359 /* ~Давненько я уже не видел приезжих. Надеюсь, в городе отнеслись к тебе доброжелательно.~ */
  IF ~~ THEN REPLY #15360 /* ~Какие услуги ты предлагаешь тем, кто устал с дороги?~ */ DO ~StartStore("inn3307",LastTalkedToBy(Myself))
~ EXIT
  IF ~~ THEN REPLY #15361 /* ~Спасибо на добром слове. Прощай.~ */ EXIT
END
