// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : FIRORC01.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~FIRORC01~

IF ~NumTimesTalkedTo(0)
~ THEN BEGIN 0 // from:
  SAY #37357 /* ~Garh! You early! Troop need kick in arse to get ready! Firkraag be warned, though I think he not care!~ */
  IF ~~ THEN DO ~MoveToPointNoInterrupt([1930.1801])
MoveBetweenAreas("AR1202",[2216.710],2)
~ UNSOLVED_JOURNAL #16549 /* ~Rescue Garren's child from Firkraag

I encountered an orc in this strange place who mentioned Firkraag... obviously I am in the right place. If Firkraag is here, it is likely that so is Garren's child.~ */ EXIT
END

IF ~NumTimesTalkedTo(1)
~ THEN BEGIN 1 // from:
  SAY #37359 /* ~Now we make stand! Make Firkraag proud he served by Stuck-in-Craw Clan!~ */
  IF ~~ THEN EXIT
END
