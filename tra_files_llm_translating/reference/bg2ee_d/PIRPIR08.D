// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : PIRPIR08.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~PIRPIR08~

IF ~True()~ THEN BEGIN 0 // from:
  SAY #48059 /* ~Ahoy there, mate! Pull ye up a chair an' let us carouse together! We all here be sailors of the Bleedin' Mary, testin' our land livers while on shore leave.~ */
  IF ~~ THEN REPLY #48060 /* ~The Bleeding Mary?~ */ GOTO 1
  IF ~~ THEN REPLY #48061 /* ~From where do you hail, sailor?~ */ GOTO 3
END

IF ~~ THEN BEGIN 1 // from: 0.0
  SAY #48062 /* ~Aye, she's a fine ship who moves at a fast clip; there's ne'er been better, you have my word. We'd 'ave outsailed Balduran 'imself were 'e still 'ere to meet th' challenge!~ */
  IF ~~ THEN GOTO 2
END

IF ~~ THEN BEGIN 2 // from: 1.0
  SAY #48063 /* ~She us'd t' be called the Yawnin' Mary, but she din't exactly strike fear into th' 'earts o' our victims. ~ */
  IF ~~ THEN GOTO 4
END

IF ~~ THEN BEGIN 3 // from: 0.1
  SAY #48064 /* ~What's dat? Aye, I be a salt-encrusted citizen of the High Seas, I be, an' a ten-time survivor of the scurvy wastin'.~ */
  IF ~~ THEN REPLY #48065 /* ~Of course.~ */ GOTO 5
  IF ~~ THEN REPLY #48066 /* ~Fascinating, but I really must be going.~ */ GOTO 4
END

IF ~~ THEN BEGIN 4 // from: 2.0 3.1
  SAY #48067 /* ~I'll be seein' ye in th' drunk tank!~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 5 // from: 3.0
  SAY #48068 /* ~Argh, I won't lie t' ye. We come fro' Baldur's Gate. Sailors we wuz, but pirates we'll be! Unfortunate business with our employer, ye understand.~ */
  IF ~~ THEN GOTO 6
END

IF ~~ THEN BEGIN 6 // from: 5.0
  SAY #48069 /* ~A nasty bugger by th' name o' Sarevok. Killed poor Zack, 'e did! We 'ad t' skip town right quick when a <PRO_MANWOMAN> called <CHARNAME> up and killed 'im. Now we be pirates!~ */
  IF ~~ THEN EXIT
END
