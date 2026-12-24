// creator  : /tmp/.mount_NearInHPgIKG/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate - Enhanced Edition
// resource : SHOP08.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : lang/en_US/dialogf.tlk

BEGIN ~SHOP08~

IF ~  True()
~ THEN BEGIN 0 // from:
  SAY #15392 /* ~Привет, я Уравновешенный Эл, и у меня разумные цены. Раньше меня звали «Безумный Эл», но после сеансов терапии, я понял, что продавая латный доспех за 3 золотых и маленькую утку, состояния не сделаешь.~ */
  IF ~~ THEN REPLY #15393 /* ~Ла-а-адно. Просто покажи, что у тебя есть, и я пойду.~ */ DO ~StartStore("sto1302",LastTalkedToBy(Myself))
~ EXIT
  IF ~~ THEN REPLY #15394 /* ~Спасибо, но мне ничего не надо. И не хватай меня за руку. Я уже ухожу. До свидания.~ */ EXIT
END
