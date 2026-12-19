// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : CULT2.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~CULT2~

IF ~NumTimesTalkedTo(0)
~ THEN BEGIN 0 // from:
  SAY #21927 /* ~We'll see about that, won't we? At 'em, lads!~ */
  IF ~~ THEN REPLY #21928 /* ~There may be no honor among thieves, but I cannot trust you to abandon your thief brethren on the strength of a cliché. I apologize for the distraction. You may go.~ */ GOTO 1
  IF ~~ THEN REPLY #21929 /* ~We are but blind men now, and can do nothing to stop you.~ */ GOTO 2
  IF ~~ THEN REPLY #21930 /* ~Turn myself in to spend the next few years in a dungeon? I'm not going to rot in prison over some worthless dregs, and you won't be the one to take me in if I do! At 'em, boys!~ */ GOTO 3
END

IF ~~ THEN BEGIN 1 // from: 0.0
  SAY #21931 /* ~I was to offer an opportunity for betrayal, but now that I have seen you for myself, I do not think I will be wishing your service after all.~ */
  IF ~~ THEN DO ~Enemy()
~ EXIT
END

IF ~~ THEN BEGIN 2 // from: 0.1 3.1
  SAY #21932 /* ~If this is true, then the cult must be destroyed. I shall not retrieve the rod.~ */
  IF ~~ THEN DO ~Enemy()
~ EXIT
END

IF ~~ THEN BEGIN 3 // from: 0.2
  SAY #21933 /* ~Perhaps it is fortunate I have already decided not to trust you; such insolence would grow tiresome. No, you are too much like them to be of use to me.~ */
  IF ~~ THEN REPLY #21936 /* ~Haegan's Key~ */ GOTO 4
  IF ~~ THEN REPLY #21937 /* ~Slaver's Key~ */ GOTO 2
END

IF ~~ THEN BEGIN 4 // from: 3.0
  SAY #21934 /* ~What have you done here if you can't stop the beholder from trying to get the rod?~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 5 // from:
  SAY #21935 /* ~Who in the Nine Hells are you? Why have you barged in here with drawn weapons and attacked my men? If you want to be buying some slaves from me, you're going about it the wrong way.~ */
  IF ~~ THEN DO ~Enemy()
~ EXIT
END

IF ~True()
~ THEN BEGIN 6 // from:
  SAY #22022 /* ~My attack will hardly cripple the guild. Why did you have me do this?~ */
  IF ~~ THEN DO ~Enemy()
~ EXIT
END
