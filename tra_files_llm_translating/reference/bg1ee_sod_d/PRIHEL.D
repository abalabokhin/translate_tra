// creator  : /tmp/.mount_NearInHPgIKG/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate - Enhanced Edition
// resource : PRIHEL.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : lang/en_US/dialogf.tlk

BEGIN ~PRIHEL~

IF ~  True()
~ THEN BEGIN 0 // from:
  SAY #15397 /* ~Добро пожаловать в Бдительный Щит. Наша преданность Недремлющему Оку непоколебима. Пожалуйста, позволь нам защищать и оборонять тебя под неотступным взором Хелма.~ */
  IF ~~ THEN REPLY #15400 /* ~Прошу прощения, но меня очень смущает мысль о том, что на меня постоянно будет направлен какой-то неотступный взор. Пожалуй, я пойду отсюда.~ */ EXIT
  IF ~~ THEN REPLY #15399 /* ~Мне бы хотелось взглянуть, какие услуги здесь предоставляются.~ */ DO ~StartStore("tem0002",LastTalkedToBy(Myself))
~ EXIT
END
