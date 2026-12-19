// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : PIRCOM02.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~PIRCOM02~

IF ~RandomNum(5,1)~ THEN BEGIN 0 // from:
  SAY #54084 /* ~I pray to Umberlee every night that the Bitch Queen of the Sea will come and sink all of these foul pirates in their ships. Pfah!~ */
  IF ~~ THEN EXIT
END

IF ~RandomNum(5,2)~ THEN BEGIN 1 // from:
  SAY #54085 /* ~The mages up in Spellhold should come down and *do* something about all these foul pirates. But they don't care. They care about nothing that happens down here.~ */
  IF ~~ THEN EXIT
END

IF ~RandomNum(5,3)~ THEN BEGIN 2 // from:
  SAY #54086 /* ~Best watch yourself. In the day, most of the pirates are drunk or asleep, but at night, Brynnlaw is a terror to walk through. My family stay inside as much as we can.~ */
  IF ~~ THEN EXIT
END

IF ~RandomNum(5,4)~ THEN BEGIN 3 // from:
  SAY #54087 /* ~One day the Amnians will come and clear the Nelanther of all this scum, just you wait. We'll have a proper lord to rule over us and everything.~ */
  IF ~~ THEN EXIT
END

IF ~RandomNum(5,5)~ THEN BEGIN 4 // from:
  SAY #54088 /* ~Best watch your belongings carefully here. There are thieves almost everywhere you look and pirates who will try to kill you for your boots. The town's almost been burnt down twice, I swear.~ */
  IF ~~ THEN EXIT
END
