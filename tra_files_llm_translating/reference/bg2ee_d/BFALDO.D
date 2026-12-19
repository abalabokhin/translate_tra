// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : BFALDO.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~BFALDO~

IF ~InteractingWith("Jaheira")
RandomNum(3,1)
~ THEN BEGIN 0 // from:
  SAY #14435 /* ~The Copper Coronet isn't such a bad place, really. I knows several girls that works there.~ */
  IF ~~ THEN EXIT
END

IF ~InteractingWith("Jaheira")
RandomNum(3,2)
~ THEN BEGIN 1 // from:
  SAY #14436 /* ~We are comrades in travel and battle, and I have no cause to judge harshly. Speak.~ */
  IF ~~ THEN DO ~~ EXIT
END

IF ~InteractingWith("Jaheira")
RandomNum(3,3)
~ THEN BEGIN 2 // from:
  SAY #14437 /* ~Something's happened at the circus, I hears. It's sorcery, I bet. They should burn the bleedin' place down.~ */
  IF ~~ THEN DO ~~ EXIT
END

IF ~InteractingWith("Jaheira")
~ THEN BEGIN 3 // from:
  SAY #14438 /* ~I am sure I will withstand the truth just fine. Speak and I will give you your due.~ */
  IF ~~ THEN DO ~~ EXIT
END

IF ~~ THEN BEGIN 4 // from:
  SAY #14439 /* ~I had everythin' but me bloomers robbed from me last week. I'd get out of this city if I could.~ */
  IF ~~ THEN DO ~~ EXIT
END
