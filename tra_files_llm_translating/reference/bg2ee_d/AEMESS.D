// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : AEMESS.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~AEMESS~

IF ~NumTimesTalkedTo(0)~ THEN BEGIN 0 // from:
  SAY #58945 /* ~Excuse me, miss... but you would be named Aerie, yes? The young elven lass that was Quayle's apprentice in the circus?~ */
  IF ~!Dead("Quayle")
!Dead("Quaylem")~ THEN EXTERN ~AERIEJ~ 194
  IF ~OR(2)
Dead("Quayle")
Dead("Quaylem")~ THEN EXTERN ~AERIEJ~ 193
END

IF ~~ THEN BEGIN 1 // from:
  SAY #58954 /* ~Oh, no, no. Nothing's happened to him, miss. He gave me a very good description of you, in fact, and asked me to track you down.~ */
  IF ~~ THEN GOTO 2
END

IF ~~ THEN BEGIN 2 // from: 1.0
  SAY #58957 /* ~He mentioned that you and your new companions may be able to help him out with something, and asks that you return to the circus to see him as soon as you can, miss.~ */
  IF ~~ THEN EXTERN ~AERIEJ~ 195
END

IF ~~ THEN BEGIN 3 // from:
  SAY #58963 /* ~Well, I've done as I were asked, miss, so I really should be going. A good day to you all.~ */
  IF ~~ THEN DO ~EscapeArea()~ EXIT
END

IF ~~ THEN BEGIN 4 // from:
  SAY #58966 /* ~Well... it is just that I were commissioned to deliver a letter to Quayle, and with him being... with him being dead and all, I was told you should receive it...~ */
  IF ~~ THEN EXTERN ~AERIEJ~ 196
END

IF ~~ THEN BEGIN 5 // from:
  SAY #58972 /* ~Yes, miss. I hereby deliver it into your hands. Now, I really must be on my way. Good day to you all.~ */
  IF ~~ THEN DO ~SetGlobal("AerieReadsLetter","GLOBAL",1)
EscapeArea()~ EXIT
END
