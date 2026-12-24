// creator  : /tmp/.mount_NearInHPgIKG/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate - Enhanced Edition
// resource : MERC0706.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : lang/en_US/dialogf.tlk

BEGIN ~MERC0706~

IF ~  True()
~ THEN BEGIN 0 // from:
  SAY #15763 /* ~Приятного и ясного тебе дня! Возможно, тебя что-нибудь заинтересует из моих превосходных мелочей? Я стараюсь удерживать цены на разумном уровне даже в условиях кризиса, который наблюдается у нас в последнее время.~ */
  IF ~~ THEN REPLY #15764 /* ~Мне не нужны твои безделушки. Всего хорошего.~ */ EXIT
  IF ~~ THEN REPLY #15765 /* ~Давай посмотрим, что у тебя там есть.~ */ DO ~StartStore("sto0706",LastTalkedToBy(Myself))
~ EXIT
END
