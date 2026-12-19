// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : TRCUT05.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~TRCUT05~

IF ~~ THEN BEGIN 0 // from:
  SAY #43690 /* ~Oh yes, most excellent work, hero!~ [TRCUT301] */
  IF ~~ THEN EXTERN ~TRCUT06~ 0
END

IF ~NumTimesTalkedTo(0)
~ THEN BEGIN 1 // from:
  SAY #43695 /* ~Greetings to you. I am Lady Lilith Lurraxol, the head of the noble family that founded this town long, long ago. I am pleased to make your acquaintance.~ [TRCUT302] */
  IF ~~ THEN GOTO 2
END

IF ~~ THEN BEGIN 2 // from: 1.0
  SAY #43696 /* ~It is pleasing to know that there are heroes of real mettle here in Trademeet, ones with both courage and ability. As it so happens, I have need of such people.~ [TRCUT303] */
  IF ~~ THEN GOTO 3
END

IF ~~ THEN BEGIN 3 // from: 2.0
  SAY #43697 /* ~Please, if you are interested in the reward for performing such a task, do come and speak to me at my mansion. I look forward to seeing you there.~ [TRCUT304] */
  IF ~~ THEN DO ~StartCutSceneMode()
StartCutScene("Cut37c")
~ EXIT
END
