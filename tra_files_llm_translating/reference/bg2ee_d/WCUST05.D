// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : WCUST05.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~WCUST05~

IF ~True()
~ THEN BEGIN 0 // from:
  SAY #28958 /* ~Why must this inn always be crowded with brainless debutantes? Have you seen Alicia?~ */
  IF ~~ THEN REPLY #28962 /* ~Who is Alicia?~ */ GOTO 1
  IF ~~ THEN REPLY #28963 /* ~I have seen her, yes.~ */ GOTO 2
  IF ~~ THEN REPLY #28965 /* ~Please excuse me, I'm too busy to speak with you.~ */ GOTO 4
END

IF ~~ THEN BEGIN 1 // from: 0.0
  SAY #28967 /* ~Alicia is the daughter of Baroness Paalater. See how she fawns over Count Claylan?~ */
  IF ~~ THEN REPLY #28973 /* ~A bit annoying, is she?~ */ GOTO 2
  IF ~~ THEN REPLY #28975 /* ~I don't know what you're talking about.~ */ GOTO 4
  IF ~~ THEN REPLY #28977 /* ~Please excuse me, I'm too busy to speak with you.~ */ GOTO 4
END

IF ~~ THEN BEGIN 2 // from: 0.1 1.0
  SAY #28979 /* ~She's foolish to even be speaking with that shark, Claylan. He has a nose for idiot girls.~ */
  IF ~~ THEN GOTO 3
END

IF ~~ THEN BEGIN 3 // from: 2.0
  SAY #28981 /* ~He will tire of her company within a week and leave her heartbroken. He did the very same thing to me.~ */
  IF ~~ THEN GOTO 5
END

IF ~~ THEN BEGIN 4 // from: 0.2 1.1 1.2
  SAY #28987 /* ~Very well. Begone!~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 5 // from: 3.0
  SAY #28989 /* ~The man is a swine! Leave me now. I need to arrange to have his wine mixed with the slop water.~ */
  IF ~~ THEN EXIT
END
