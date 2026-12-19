// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : FARM5.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~FARM5~

IF ~NumTimesTalkedTo(0)
~ THEN BEGIN 0 // from:
  SAY #3991 /* ~Elven Archer~ */
  IF ~~ THEN REPLY #3993 /* ~Elven Battle Mage~ */ GOTO 1
  IF ~~ THEN REPLY #3994 /* ~Elven Battle Mage~ */ GOTO 2
  IF ~~ THEN REPLY #3995 /* ~This book has been drenched in blood, ruining most of the pages within. The original ink, faded to begin with, is now thoroughly illegible. A more recent script handwritten in the margins has left an impression revealing a few words here and there, just enough to decipher the nature of the tome. This text apparently dealt with the process that one would go through to become a vampire, though the little you can see gives no indication why someone would want to do such a thing. There is a stamp on the back of the book suggesting that this tome was once archived and recorded by the followers of Oghma.

STATISTICS:

Weight: 2~ */ GOTO 3
END

IF ~~ THEN BEGIN 1 // from: 0.0
  SAY #3992 /* ~Elven Archer~ */
  IF ~~ THEN DO ~EscapeArea()
~ JOURNAL #6601 /* ~Return to Valen's mistress with 15,000 gp

I encountered the mistress that Valen spoke of, but she refused to deal with me as I do not have 15,000 gp... her price for dealing with me. She left, telling me to return to the Graveyard District to meet with her when I have 15,000 gp.~ */ EXIT
END

IF ~~ THEN BEGIN 2 // from: 0.1
  SAY #4000 /* ~Dea Vampir Becomos~ */
  IF ~~ THEN DO ~EscapeArea()
~ JOURNAL #6601 /* ~Return to Valen's mistress with 15,000 gp

I encountered the mistress that Valen spoke of, but she refused to deal with me as I do not have 15,000 gp... her price for dealing with me. She left, telling me to return to the Graveyard District to meet with her when I have 15,000 gp.~ */ EXIT
END

IF ~~ THEN BEGIN 3 // from: 0.2
  SAY #4004 /* ~Conjur Ota Servanta ~ */
  IF ~~ THEN DO ~EscapeArea()
~ EXIT
END

IF ~~ THEN BEGIN 4 // from:
  SAY #6144 /* ~Sylvan Chain +2~ */
  IF ~~ THEN EXIT
END

IF ~StateCheck(Myself,STATE_CHARMED)
~ THEN BEGIN 5 // from:
  SAY #6145 /* ~Elven Chain +1~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 6 // from:
  SAY #8987 /* ~No, you do not, do you? No one has told you, and you have not been here. What claim have you?~ */
  IF ~~ THEN EXIT
END
