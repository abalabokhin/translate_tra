// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : NEIRA.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~NEIRA~

IF ~True()
~ THEN BEGIN 0 // from:
  SAY #17913 /* ~The wizards mentioned nothing of this. You did kill two of their number, did you not?~ */
  IF ~~ THEN REPLY #17914 /* ~Talk all you want, but they have hired me to perform a job and I shall do it.~ */ GOTO 1
  IF ~~ THEN REPLY #17915 /* ~You do not serve the wizards? Then I have hidden myself so desperately only to be set upon by chance? Ah, this is misfortune indeed.~ */ GOTO 2
  IF ~~ THEN REPLY #17916 /* ~You might still be able to help me. A planar sphere appeared suddenly in the slums of Athkatla several weeks ago, which you may have seen.~ */ GOTO 3
  IF ~~ THEN REPLY #17917 /* ~I have no desire to meet my ancestor, and even less desire to help the Cowled Wizards, who believe my body is the only key to enter the sphere... alive or no.~ */ GOTO 4
END

IF ~~ THEN BEGIN 1 // from: 0.0
  SAY #17918 /* ~They tried to force my cooperation, and I was forced to defend myself and flee. I had hidden away here. Successfully, I thought, until you came.~ */
  IF ~~ THEN DO ~Enemy()
~ EXIT
END

IF ~~ THEN BEGIN 2 // from: 0.1
  SAY #17919 /* ~I was hired to apprehend you, but I think I should reconsider. What now?~ */
  IF ~~ THEN DO ~Enemy()
~ EXIT
END

IF ~~ THEN BEGIN 3 // from: 0.2
  SAY #17920 /* ~Who are you that I should believe you? How do I know you are not lying to me?~ */
  IF ~~ THEN DO ~Enemy()
~ EXIT
END

IF ~~ THEN BEGIN 4 // from: 0.3
  SAY #17922 /* ~Unfortunate. I was hired by the wizards, and I shall honor my commitment.~ */
  IF ~~ THEN DO ~Enemy()
~ EXIT
END
