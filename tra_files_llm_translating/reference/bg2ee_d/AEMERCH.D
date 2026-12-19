// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : AEMERCH.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~AEMERCH~

IF ~NumTimesTalkedTo(0)
~ THEN BEGIN 0 // from:
  SAY #42969 /* ~Get away, you! I won't pay!~ */
  IF ~~ THEN EXTERN ~AEEXTORT~ 0
END

IF ~~ THEN BEGIN 1 // from:
  SAY #42971 /* ~Bully all you want, but I don't have time for it. Leave... leave me be.~ */
  IF ~~ THEN EXTERN ~AEEXTORT~ 1
END

IF ~~ THEN BEGIN 2 // from:
  SAY #42973 /* ~The guards won't care. They'll still lock you up. These people here might even kill you for it.~ */
  IF ~~ THEN EXTERN ~AEEXTORT~ 4
END

IF ~~ THEN BEGIN 3 // from:
  SAY #42983 /* ~Get lost, you gullywart.~ */
  IF ~~ THEN DO ~ActionOverride("Aeextort",EscapeArea())
~ EXIT
END

IF ~~ THEN BEGIN 4 // from:
  SAY #42985 /* ~That's it? You're not going to help? What kind of people are you?!~ */
  IF ~~ THEN EXTERN ~AEEXTORT~ 6
END

IF ~~ THEN BEGIN 5 // from:
  SAY #42987 /* ~All right, all right! Here's your damned gold. I hope you choke on it. Now leave me be.~ */
  IF ~~ THEN EXTERN ~AEEXTORT~ 7
END

IF ~~ THEN BEGIN 6 // from:
  SAY #42991 /* ~So you're all bluff and no bite, eh? Get outta here before I tie your toes in a knot!~ */
  IF ~~ THEN EXTERN ~AEEXTORT~ 9
END

IF ~Global("AemerchLeave","GLOBAL",0)
~ THEN BEGIN 7 // from:
  SAY #42993 /* ~I knew that fool was all bluster and no muster, but thanks for your help all the same. ~ */
  IF ~~ THEN GOTO 8
END

IF ~~ THEN BEGIN 8 // from: 7.0
  SAY #42994 /* ~Here, maybe I can offer you something cheaper than my normal fees. I don't do this for just anyone, mind you.~ */
  IF ~~ THEN DO ~StartStore("cdaemerc",LastTalkedToBy(Myself))
EscapeArea()~ EXIT
END
