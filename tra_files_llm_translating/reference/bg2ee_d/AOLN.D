// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : AOLN.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~AOLN~

IF ~True()
~ THEN BEGIN 0 // from:
  SAY #18105 /* ~Most excellent! My family swore an oath long ago to kill Lavok should he ever reappear, and perhaps I shall be able to fulfill it. My heartfelt thanks at your offer of aid.~ */
  IF ~~ THEN REPLY #18106 /* ~I see. What do you propose we do?~ */ GOTO 1
  IF ~~ THEN REPLY #18107 /* ~I'm only interested in what I can take from you. Gold or blood, you choose.~ */ GOTO 2
  IF ~~ THEN REPLY #18111 /* ~The only answer you are capable of, apparently. I warn you; raise your weapons and there shall be more senseless death here today.~ */ GOTO 3
  IF ~~ THEN REPLY #18112 /* ~Vampire Bat~ */ GOTO 4
END

IF ~~ THEN BEGIN 1 // from: 0.0
  SAY #18108 /* ~I have no time for this. I am leaving.~ */
  IF ~~ THEN DO ~EscapeArea()
~ EXIT
END

IF ~~ THEN BEGIN 2 // from: 0.1
  SAY #18109 /* ~I would have you stop meddling in my life! I did not seek this confrontation; it was thrust upon me!~ */
  IF ~~ THEN DO ~EscapeArea()
~ EXIT
END

IF ~~ THEN BEGIN 3 // from: 0.2
  SAY #18110 /* ~I do not deny the act, but it was in my own defense that I acted. Is Jaheira the only one of you that can see this?~ */
  IF ~~ THEN DO ~EscapeArea()
~ EXIT
END

IF ~~ THEN BEGIN 4 // from: 0.3
  SAY #18238 /* ~What is the matter, Dermin? You would not have let me walk on by, would you? I know we did not always see eye to eye, but I assure you, the respect...~ */
  IF ~~ THEN DO ~EscapeArea()
~ EXIT
END
