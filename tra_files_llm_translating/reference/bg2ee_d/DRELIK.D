// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : DRELIK.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~DRELIK~

IF ~True()
~ THEN BEGIN 0 // from:
  SAY #18796 /* ~*cough* *cough* You've... you've killed me... destroyed Kalah with your misplaced morals and beastly greed for adventure...~ [KALAH13] */
  IF ~~ THEN REPLY #18798 /* ~I fear the actions of my fellow Harpers may have colored your view of me. I assure you I wish to be in no other place than by your side. ~ [JAHEIRF3] */ GOTO 1
  IF ~~ THEN REPLY #18800 /* ~I am not sure, but if the Cowled Wizards are after him, it is likely that he is in great danger. Are you sure you have no idea where he has gone?~ */ GOTO 2
  IF ~~ THEN REPLY #18802 /* ~Then I will answer none of your questions! This whole thing is just terrible! I thought nothing ill of the wizards until they did this to the poor master!~ */ GOTO 3
END

IF ~~ THEN BEGIN 1 // from: 0.0
  SAY #18803 /* ~What do you mean? What did they do to him?~ */
  IF ~~ THEN DO ~Enemy()
~ EXIT
END

IF ~~ THEN BEGIN 2 // from: 0.1
  SAY #18805 /* ~It is none of your concern. If you answer my questions, no harm will come to you.~ */
  IF ~~ THEN DO ~Enemy()
~ EXIT
END

IF ~~ THEN BEGIN 3 // from: 0.2
  SAY #18808 /* ~Very well. I suppose I shall leave, then.~ */
  IF ~~ THEN DO ~Enemy()
~ EXIT
END
