// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : AMCST04.DLG
// source   : data/25Dialog.bif
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~AMCST04~

IF ~RandomNum(2,1)
!Class(LastTalkedToBy,MAGE_ALL)
!Class(LastTalkedToBy,SORCERER)~ THEN BEGIN 0 // from:
  SAY #67143 /* ~Bah! Unless you are a mage, I have nothing to say to you!~ */
  IF ~~ THEN EXIT
END

IF ~RandomNum(2,2)
!Class(LastTalkedToBy,MAGE_ALL)
!Class(LastTalkedToBy,SORCERER)~ THEN BEGIN 1 // from:
  SAY #67144 /* ~Begone, fool. I care not for your worries.~ */
  IF ~OR(2)
!See("amcst03")
Dead("amcst03")~ THEN EXIT
  IF ~See("amcst03")
!Dead("amcst03")~ THEN EXTERN ~AMCST03~ 8
END

IF ~RandomNum(4,1)
OR(2)
Class(LastTalkedToBy,MAGE_ALL)
Class(LastTalkedToBy,SORCERER)~ THEN BEGIN 2 // from:
  SAY #67146 /* ~You seem a learned type. Are you part of the Twisted Rune hired by Balthazar? I don't recognize you...~ */
  IF ~~ THEN EXIT
END

IF ~RandomNum(4,2)
OR(2)
Class(LastTalkedToBy,MAGE_ALL)
Class(LastTalkedToBy,SORCERER)~ THEN BEGIN 3 // from:
  SAY #67147 /* ~The Rune is getting impatient. Balthazar claims we will be fighting an army of dragons soon, but refuses to send us out or tell us when the battle will begin. And he seems to despise working with us... why he would even bother is beyond me.~ */
  IF ~~ THEN EXIT
END

IF ~RandomNum(4,3)
OR(2)
Class(LastTalkedToBy,MAGE_ALL)
Class(LastTalkedToBy,SORCERER)~ THEN BEGIN 4 // from:
  SAY #67148 /* ~They say Balthazar is a Bhaal child with great powers. Perhaps he plans conquest? It does not appear so... although appearances can be deceiving.~ */
  IF ~~ THEN EXIT
END

IF ~RandomNum(4,4)
OR(2)
Class(LastTalkedToBy,MAGE_ALL)
Class(LastTalkedToBy,SORCERER)~ THEN BEGIN 5 // from:
  SAY #67149 /* ~I have heard that there are numerous prisoners being kept in the fortress. Bhaalspawn, even. They say that Balthazar is hunting his own kin and imprisoning them. Interesting, no?~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 6 // from:
  SAY #73786 /* ~Hmph. I suppose you may be right. My apologies, good <MANWOMAN>... I meant no offense.~ */
  IF ~~ THEN EXIT
END
