// creator  : /tmp/.mount_NearInHPgIKG/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate - Enhanced Edition
// resource : PHANDA.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : lang/en_US/dialogf.tlk

BEGIN ~PHANDA~

IF ~  NumberOfTimesTalkedTo(0)
InParty([0.0.0.0.0.0.MASK_EVIL])
See([PC.0.0.0.0.0.MASK_EVIL])
~ THEN BEGIN 0 // from:
  SAY #15209 /* ~Я чувствую в тебе какое-то зло, <GIRLBOY>. Я не могу позволить тебе и этому злу угрожать мирным жителям Врат Балдура.~ */
  IF ~~ THEN DO ~Enemy()
Attack([0.0.0.0.0.0.MASK_EVIL])
~ JOURNAL #27359 /* ~Фандалин
На меня напал Фандалин, сверхбдительный паладин, праздно шатавшийся в одной из убогих таверн, которых так много во Вратах Балдура. Заметка на будущее: держаться подальше от чрезмерно мускулистых паладинов, особенно если рядом есть хоть кто-нибудь злой.~ */ EXIT
END

IF ~  NumberOfTimesTalkedTo(0)
~ THEN BEGIN 1 // from:
  SAY #15210 /* ~На тебе нет пятен зла. Иди с миром.~ */
  IF ~~ THEN DO ~EscapeArea()
~ EXIT
END

IF ~  False()
~ THEN BEGIN 2 // from:
  SAY #15212 /* ~Смерть всем, кто покрывает посланников тьмы!~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 3 // from:
  SAY #15214 /* ~Надеюсь, твое пребывание в городе не принесло осложнений.~ */
  IF ~~ THEN EXIT
END
