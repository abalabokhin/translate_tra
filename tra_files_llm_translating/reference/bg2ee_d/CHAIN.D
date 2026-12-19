// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : CHAIN.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~CHAIN~

IF ~True()~ THEN BEGIN 0 // from:
  SAY #62139 /* ~You must be Haer'Dalis.~ */
  IF ~True()~ THEN GOTO 4
  IF ~See(Player1)~ THEN GOTO 3
  IF ~InParty("Viconia")~ THEN GOTO 2
  IF ~InParty("Edwin")~ THEN GOTO 1
END

IF ~~ THEN BEGIN 1 // from: 0.3
  SAY #62140 /* ~You must be Edwin.~ */
  IF ~True()~ THEN GOTO 4
  IF ~See(Player1)~ THEN GOTO 3
  IF ~InParty("Viconia")~ THEN GOTO 2
END

IF ~~ THEN BEGIN 2 // from: 0.2 1.2
  SAY #62141 /* ~You must be Viconia.~ */
  IF ~True()~ THEN GOTO 4
  IF ~See(Player1)~ THEN GOTO 3
END

IF ~~ THEN BEGIN 3 // from: 0.1 1.1 2.1
  SAY #62142 /* ~You must be the player! Yay!~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 4 // from: 0.0 1.0 2.0
  SAY #62143 /* ~You're somebody else.~ */
  IF ~~ THEN EXIT
END
