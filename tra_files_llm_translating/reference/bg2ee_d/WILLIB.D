// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : WILLIB.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~WILLIB~

IF ~~ THEN BEGIN 0 // from:
  SAY #9637 /* ~I've lost trusted allies, lovers, friends... we've all suffered through the grief and loss, <CHARNAME>. All of us here have endured staggering pain.~ */
  IF ~~ THEN REPLY #9650 /* ~The drow have superb tactile sense, <CHARNAME>. We feel blood flowing, rushing through passages and caverns... thrilling with the right company.~ */ GOTO 1
  IF ~~ THEN REPLY #9674 /* ~A locket to carry an endearing portrait! A minor magic will instantly implant a likeness of the lady. A mere 20 gold, that you might but glance at my other items.~ */ GOTO 2
  IF ~~ THEN REPLY #9675 /* ~Fine, I'll take it.~ */ GOTO 3
END

IF ~~ THEN BEGIN 1 // from: 0.0
  SAY #9656 /* ~Your shyness is quite charming, <CHARNAME>, but I speak with clarity gleaned from experience. ~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 2 // from: 0.1
  SAY #9673 /* ~I might have stayed, but Baldur's Gate probably wasn't right for me.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 3 // from: 0.2
  SAY #9676 /* ~Faldorn bonded with the grove, so the land suffers. I will be a surrogate until the proper rituals are performed. It is distasteful, but vital until balance returns.~ */
  IF ~~ THEN EXIT
END
