// creator  : /tmp/.mount_NearInHPgIKG/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate - Enhanced Edition
// resource : MERCH6.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : lang/en_US/dialogf.tlk

BEGIN ~MERCH6~

IF ~  True()
~ THEN BEGIN 0 // from:
  SAY #15769 /* ~Надеюсь, тебе нравится ярмарка? Здесь чудесно, несмотря на недавние проблемы с шахтами, а также с этими назойливыми бандитами. Чем могу быть полезен?~ */
  IF ~~ THEN REPLY #15770 /* ~Это и правда весьма приятное отвлечение. Какие товары у тебя есть в наличии?~ */ DO ~StartStore("sto4909",LastTalkedToBy(Myself))
~ EXIT
  IF ~~ THEN REPLY #15771 /* ~Прошу прощения, но сейчас у меня нет необходимости в чём-либо. Может быть, в другой раз.~ */ EXIT
END
