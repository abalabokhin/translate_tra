// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : DREAM3.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~DREAM3~

IF ~True()~ THEN BEGIN 0 // from:
  SAY #54055 /* ~You came too late. Didn't I say you would come too late? You will learn to trust me.~ [DREAM301] */
  IF ~~ THEN GOTO 1
END

IF ~~ THEN BEGIN 1 // from: 0.0
  SAY #54059 /* ~Don't be afraid. You are safe here... if you behave. I will show you what fills the void. What is now free.~ [DREAM302] */
  IF ~~ THEN REPLY #54065 /* ~You are not Imoen. She said she has not had any dreams like these.~ */ GOTO 2
END

IF ~~ THEN BEGIN 2 // from: 1.0
  SAY #54067 /* ~I lurk behind your soul, in the very fiber of your being. I am the only thing left when mind and reason are stripped away. ~ [DREAM303] */
  IF ~~ THEN GOTO 3
END

IF ~~ THEN BEGIN 3 // from: 2.0
  SAY #54071 /* ~I will show you what you can be, what you can do... if you simply let yourself become what you are.~ [DREAM304] */
  IF ~~ THEN GOTO 4
END

IF ~~ THEN BEGIN 4 // from: 3.0
  SAY #54074 /* ~I can show you all of this because I am within. I... am what fills the void. I am you.~ [DREAM305] */
  IF ~~ THEN DO ~StartCutSceneMode()
StartCutScene("Cut49b")~ EXIT
END
