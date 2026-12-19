// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : C6SAFA.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~C6SAFA~

IF ~~ THEN BEGIN 0 // from:
  SAY #53601 /* ~No, no! This is the one I told you about, Lanfear! This is <CHARNAME>! Kill <PRO_HIMHER> and the wizard will reward you and your pack with riches beyond your dreams!~ */
  IF ~!Dead("C6coran")~ THEN EXTERN ~C6LANF~ 1
  IF ~Dead("C6coran")~ THEN EXTERN ~C6LANF~ 2
END

IF ~~ THEN BEGIN 1 // from:
  SAY #53615 /* ~Don't be a fool, Coran. Why do you think I insisted we come down here? It was to find <CHARNAME>! Do you have any idea of the bounty that is on <PRO_HISHER> head?!~ */
  IF ~~ THEN EXTERN ~C6CORAN~ 16
END

IF ~~ THEN BEGIN 2 // from:
  SAY #53619 /* ~Just get out of the way, moron! Lanfear... kill <CHARNAME>, as per our agreement!~ */
  IF ~~ THEN EXTERN ~C6LANF~ 3
END

IF ~~ THEN BEGIN 3 // from:
  SAY #53622 /* ~No! Kill <PRO_HIMHER> now! I demand it!~ */
  IF ~~ THEN EXTERN ~C6LANF~ 4
END

IF ~~ THEN BEGIN 4 // from:
  SAY #53646 /* ~Well, *that's* a relief, at least. I was getting so tired of him; you have no idea.~ */
  IF ~~ THEN EXTERN ~C6LANF~ 10
END
