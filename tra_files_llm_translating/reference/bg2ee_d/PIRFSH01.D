// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : PIRFSH01.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~PIRFSH01~

IF ~RandomNum(6,1)~ THEN BEGIN 0 // from:
  SAY #48094 /* ~Mighty fine weather we've been having. Only been raining for eight hours per day or so. Good fer fishing, I says.~ */
  IF ~~ THEN EXIT
END

IF ~RandomNum(6,2)~ THEN BEGIN 1 // from:
  SAY #48095 /* ~ 'Twas a nice town before the filthy pirates moved in. Scoundrels! A man's children aren't safe around that sea filth.~ */
  IF ~~ THEN EXIT
END

IF ~RandomNum(6,3)~ THEN BEGIN 2 // from:
  SAY #48096 /* ~I hope Desharik's men move out soon. They're tearing up the town in an orgy of drunkenness. ~ */
  IF ~~ THEN EXIT
END

IF ~RandomNum(6,4)~ THEN BEGIN 3 // from:
  SAY #48097 /* ~You don't seem the type to be visiting here for the fine sea air. I'd suggest finding a way off this island and quick!~ */
  IF ~~ THEN EXIT
END

IF ~RandomNum(6,5)~ THEN BEGIN 4 // from:
  SAY #48098 /* ~Cursed nets! If I spent as much time fishing as I spend mending nets, I'd be a wealthy man. Aye, that I would.~ */
  IF ~~ THEN EXIT
END

IF ~RandomNum(6,6)~ THEN BEGIN 5 // from:
  SAY #48099 /* ~Welcome to Brynnlaw, friend. I'd offer you our hospitality, if the pirates hadn't already stolen it.~ */
  IF ~~ THEN EXIT
END
