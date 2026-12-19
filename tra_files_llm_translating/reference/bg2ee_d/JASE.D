// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : JASE.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~JASE~

IF ~True()
~ THEN BEGIN 0 // from:
  SAY #18066 /* ~The wizards will not rest until they get inside that sphere. And one cannot hope to stand up to the Cowled Wizards for long, at least not without steady hands at one's back.~ */
  IF ~~ THEN REPLY #18067 /* ~I heard Jaheira was present at the Harper Hold with you. You must have bullied her into submission or she would have ended your life then and there!~ */ GOTO 1
  IF ~~ THEN REPLY #18068 /* ~It seems unlikely that Lavok would be in the sphere. How could he be alive?~ */ GOTO 2
  IF ~~ THEN REPLY #18069 /* ~How is it that you can enter this sphere? This whole story sounds like fantasy.~ */ GOTO 3
END

IF ~~ THEN BEGIN 1 // from: 0.0
  SAY #18070 /* ~Why should I trust a murderer? You did kill two of the Cowled Wizards, did you not?~ */
  IF ~~ THEN DO ~EscapeArea()
~ EXIT
END

IF ~~ THEN BEGIN 2 // from: 0.1
  SAY #18071 /* ~And what is to stop me from using your body to enter the sphere myself?~ */
  IF ~~ THEN DO ~EscapeArea()
~ EXIT
END

IF ~~ THEN BEGIN 3 // from: 0.2
  SAY #18072 /* ~I refuse. I think I prefer the goodwill of the Cowled Wizards and their reward.~ */
  IF ~~ THEN DO ~EscapeArea()
~ EXIT
END
