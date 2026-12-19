// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : KESHEE.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~KESHEE~

IF ~True()
~ THEN BEGIN 0 // from:
  SAY #19688 /* ~Free Jan Jansen from prison

Well, the jailkeep has been paid the fine to get Jan Jansen out of prison... and he's more than eager to see the garrulous gnome go. Only thing to do now is tell Jan he's free.~ */
  IF ~~ THEN REPLY #19689 /* ~Ah... I...~ [JAHEIRD8] */ GOTO 1
  IF ~~ THEN REPLY #19690 /* ~Tell me true, Jaheira.~ */ GOTO 2
  IF ~~ THEN REPLY #19699 /* ~I... I don't know.~ */ GOTO 3
END

IF ~~ THEN BEGIN 1 // from: 0.0
  SAY #19711 /* ~Fare thee well. Ye shall need my good thoughts.~ */
  IF ~~ THEN DO ~EscapeArea()
~ EXIT
END

IF ~~ THEN BEGIN 2 // from: 0.1
  SAY #19734 /* ~Then that is the measure from which the incident shall be judged. Think no more of it.~ */
  IF ~~ THEN REPLY #19736 /* ~I... I believe I have placed a proper name to your manner, now that I have experienced it up close. I should have thought you fond of anagrams, "Terminsel."~ */ GOTO 4
  IF ~~ THEN REPLY #19737 /* ~Yes, well, one must keep amused in one's old age. Good luck, Jaheira, and do not think thyself abandoned for the actions of a few. We simply do not work like that.~ */ GOTO 5
  IF ~~ THEN REPLY #19738 /* ~I hears ya, boss.~ */ GOTO 3
END

IF ~~ THEN BEGIN 3 // from: 0.2 2.2
  SAY #19735 /* ~Oh, and before I forget, this little item was meant for ye. I believe it was forgotten in all the excitement. Wear it with pride, will ye? And get back to work.~ */
  IF ~~ THEN DO ~EscapeArea()
~ EXIT
END

IF ~~ THEN BEGIN 4 // from: 2.0
  SAY #19739 /* ~For the love of Helm! Somebody help me! Please!~ */
  IF ~~ THEN DO ~EscapeArea()
~ EXIT
END

IF ~~ THEN BEGIN 5 // from: 2.1
  SAY #19740 /* ~Th-thank you, kindly, <SIRMAAM>. Thank you for your assistance!~ */
  IF ~~ THEN DO ~EscapeArea()
~ EXIT
END
