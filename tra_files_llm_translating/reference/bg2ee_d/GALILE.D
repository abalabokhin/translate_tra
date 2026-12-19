// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : GALILE.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~GALILE~

IF ~True()
~ THEN BEGIN 0 // from:
  SAY #18274 /* ~No, actually. Excuse me.~ */
  IF ~~ THEN REPLY #18277 /* ~~ */ GOTO 1
  IF ~~ THEN REPLY #18278 /* ~On ramparts across the Faerûn are heads on pikes of the radiant who've been eulogized to the myth and allure of your vaunted brotherhood. ~ [EDWIN56] */ GOTO 2
  IF ~~ THEN REPLY #18279 /* ~Perhaps Madeen has let slip a little of what this is about? No? Hmm. Well, yes, I do have something I would like you very much to do, if you'd care to hear it.~ */ GOTO 3
END

IF ~~ THEN BEGIN 1 // from: 0.0
  SAY #18280 /* ~I'm here now, so you may as well tell me what you would have me do.~ */
  IF ~~ THEN DO ~EscapeArea()
~ EXIT
END

IF ~~ THEN BEGIN 2 // from: 0.1
  SAY #18288 /* ~Imoen? Ah... the girl arrested along with the wizard. I do not have such inconsequential information on me, so put aside such demands.~ */
  IF ~~ THEN DO ~EscapeArea()
~ EXIT
END

IF ~~ THEN BEGIN 3 // from: 0.2
  SAY #18293 /* ~Very well. I agree to perform your task, then. Tell me what it is.~ */
  IF ~~ THEN DO ~EscapeArea()
~ EXIT
END
