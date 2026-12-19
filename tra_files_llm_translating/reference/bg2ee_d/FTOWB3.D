// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : FTOWB3.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~FTOWB3~

IF ~NumTimesTalkedTo(0)
~ THEN BEGIN 0 // from:
  SAY #8375 /* ~Calm yourself, Anomen. It is not such a bad thing.~ */
  IF ~~ THEN EXIT
END

IF ~NumTimesTalkedTo(1)
~ THEN BEGIN 1 // from:
  SAY #8376 /* ~You bastard! This is your fault! You led us down the evil path, and for that I have been refused. I will kill you!~ */
  IF ~~ THEN EXIT
END

IF ~NumTimesTalkedTo(2)
~ THEN BEGIN 2 // from:
  SAY #8377 /* ~I don't jump for paladins, so move aside. We'll not disturb your precious quest.~ */
  IF ~~ THEN EXIT
END

IF ~True()
~ THEN BEGIN 3 // from:
  SAY #8378 /* ~Perhaps. Or perhaps I should slaughter the whole lot of them.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 4 // from:
  SAY #8379 /* ~The creature vanishes as if it were not even there.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 5 // from:
  SAY #8993 /* ~I am the child's father, and I make claim that you murdered the mother! Galia died in your care, and the guards of this city will...~ */
  IF ~~ THEN EXIT
END
