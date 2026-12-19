// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : AHAMMED.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~AHAMMED~

IF ~GlobalTimerExpired("AnomenSaerkTimer","GLOBAL")
Global("AnomenSaerk","GLOBAL",3)~ THEN BEGIN 0 // from:
  SAY #36455 /* ~I am sorry, my <PRO_LADYLORD>... there is no one available at the house. A former knight of the Order of the Radiant Heart broke into the house recently and murdered the merchant Saerk.~ */
  IF ~~ THEN GOTO 1
END

IF ~~ THEN BEGIN 1 // from: 0.0
  SAY #36457 /* ~It was all quite terrible, especially since Lord Saerk was about to be released from charges against him. We were all so hopeful.~ */
  IF ~~ THEN GOTO 2
END

IF ~~ THEN BEGIN 2 // from: 1.0
  SAY #36458 /* ~I understand that knight has gone into deep seclusion within the Order. They should arrest him, is what they should. A pity, truly.~ */
  IF ~~ THEN EXIT
END
