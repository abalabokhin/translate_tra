// creator  : /tmp/.mount_NearInHPgIKG/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate - Enhanced Edition
// resource : SHOP09.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : lang/en_US/dialogf.tlk

BEGIN ~SHOP09~

IF ~  True()
~ THEN BEGIN 0 // from:
  SAY #15395 /* ~Всегда приятно видеть покупателей, готовых тратить деньги в эти трудные времена. Должно быть, ты искате<SONDAUGHTER> приключений? Кто еще может себе что-то позволить, когда торговля почти загибается?~ */
  IF ~~ THEN REPLY #15396 /* ~Источники моих доходов тебя не касаются. Просто покажи свои товары, и я пойду.~ */ DO ~StartStore("sto1115",LastTalkedToBy(Myself))
~ EXIT
  IF ~~ THEN REPLY #15398 /* ~На мой взгляд, ты слишком интересуешься моими личными делами. Пожалуй, я пойду за покупками в другой магазин.~ */ EXIT
END
