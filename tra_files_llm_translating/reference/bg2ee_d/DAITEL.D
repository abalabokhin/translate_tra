// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : DAITEL.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~DAITEL~

IF ~True()
~ THEN BEGIN 0 // from:
  SAY #23011 /* ~What manner of creatures are you?~ */
  IF ~~ THEN REPLY #23012 /* ~What's so dangerous about the second floor?~ */ GOTO 1
  IF ~~ THEN REPLY #23013 /* ~Thanks, I'll be on my way.~ */ GOTO 2
  IF ~~ THEN REPLY #23014 /* ~There was a thief captured here not long ago. What happened to him?~ */ GOTO 3
END

IF ~~ THEN BEGIN 1 // from: 0.0
  SAY #23018 /* ~Necklace of Talos~ */
  IF ~~ THEN REPLY #23027 /* ~Thanks, I'll be going now.~ */ GOTO 4
  IF ~~ THEN REPLY #23028 /* ~As you wish. I've got things to attend to anyway.~ */ GOTO 5
  IF ~~ THEN REPLY #23029 /* ~What is there here that someone would want to steal?~ */ GOTO 6
END

IF ~~ THEN BEGIN 2 // from: 0.1
  SAY #23020 /* ~You should stay away from there, my friend. The guardians will not recognize you as a Harper, and there would be no way we could protect you from them.~ */
  IF ~~ THEN DO ~Enemy()
~ EXIT
END

IF ~~ THEN BEGIN 3 // from: 0.2
  SAY #23023 /* ~Necklace of Talos~ */
  IF ~~ THEN REPLY #23024 /* ~The guardians? What are they?~ */ GOTO 4
  IF ~~ THEN REPLY #23025 /* ~I notice you're all wearing the same necklace here. Is there a purpose to that?~ */ GOTO 5
  IF ~~ THEN REPLY #23026 /* ~Is... is someone there? Sassar?~ */ GOTO 6
END

IF ~~ THEN BEGIN 4 // from: 1.0 3.0
  SAY #23030 /* ~I've no interest in talking about the guardians. You are not a Harper... and you are therefore not privy to our secrets, no matter what favors you might do us.~ */
  IF ~~ THEN DO ~Enemy()
~ EXIT
END

IF ~~ THEN BEGIN 5 // from: 1.1 3.1
  SAY #23031 /* ~How does someone become a Harper?~ */
  IF ~~ THEN DO ~Enemy()
~ EXIT
END

IF ~~ THEN BEGIN 6 // from: 1.2 3.2
  SAY #23032 /* ~Nothing. I will leave you alone.~ */
  IF ~~ THEN DO ~Enemy()
~ EXIT
END
