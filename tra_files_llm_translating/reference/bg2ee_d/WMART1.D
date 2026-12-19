// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : WMART1.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~WMART1~

IF ~True()
~ THEN BEGIN 0 // from:
  SAY #61548 /* ~Greetings, I am Joluv. I have recently arrived from the Ten Towns of Icewind Dale. It was a long trek, but I wanted to get the most value I could from the items I had collected up north.~ */
  IF ~~ THEN GOTO 1
END

IF ~~ THEN BEGIN 1 // from: 0.0
  SAY #61549 /* ~Athkatla is known as the richest city in all of Faerûn, so I knew there would be adventurers about with the amount of coin I was looking for. Would you like to take a look at my wares?~ */
  IF ~~ THEN REPLY #61550 /* ~Yes.~ */ DO ~StartStore("wmart1",LastTalkedToBy)~ EXIT
  IF ~~ THEN REPLY #61551 /* ~No, thanks.~ */ EXIT
END
