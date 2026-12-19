// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : PRIILM.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~PRIILM~

IF ~True()
~ THEN BEGIN 0 // from:
  SAY #15407 /* ~Indeed. I am glad to be rid of his foul curse. Odd bit of magic that. Onward then. I am fit for travel.~ */
  IF ~~ THEN REPLY #15411 /* ~I can't wait for another fight to begin! I hope this one is particularly bloody!~ */ DO ~~ EXIT
  IF ~~ THEN REPLY #15412 /* ~Do you have any bets laid? I've heard that Hendak is particularly good.~ */ DO ~~ EXIT
END
