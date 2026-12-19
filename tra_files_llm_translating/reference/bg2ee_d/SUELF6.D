// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : SUELF6.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~SUELF6~

IF ~!See([ENEMY])
Global("Spoke","LOCALS",0)
~ THEN BEGIN 0 // from:
  SAY #54504 /* ~Blast these golems! May the Protector spear the Exile's soul for what he has done here today!~ */
  IF ~~ THEN DO ~SetGlobal("Spoke","LOCALS",1)
~ GOTO 1
END

IF ~~ THEN BEGIN 1 // from: 0.0
  SAY #54505 /* ~And blast us too for sending so much to fight the drow and leaving golden Suldanessellar unprotected. *sigh* A question of you, stranger. I thought the Exile had hidden us... how do you come to be here?~ */
  IF ~~ THEN REPLY #54509 /* ~Does it matter? I am here to help.~ */ GOTO 2
  IF ~~ THEN REPLY #54510 /* ~I am here to fight Irenicus... your Exile. It does not matter how I got here.~ */ GOTO 2
  IF ~~ THEN REPLY #54511 /* ~I came with Elhan, who is at the gates evacuating the city.~ */ GOTO 4
END

IF ~~ THEN BEGIN 2 // from: 1.0 1.1
  SAY #54512 /* ~If that is the case, then I suppose it does not matter indeed. We have seen much death today... children, women... I can barely speak of it. And there will be more before the day is over, I am sure of it.~ */
  IF ~~ THEN GOTO 3
END

IF ~~ THEN BEGIN 3 // from: 2.0 4.0
  SAY #54513 /* ~If you do anything here today, I pray you find the Exile and give the corrupted fool what he truly deserves: death and an eternity in the Abyss.~ */
  IF ~~ THEN DO ~ActionOverride("Suelf8",EscapeArea())
ActionOverride("Suelf7",EscapeArea())
EscapeArea()~ EXIT
END

IF ~~ THEN BEGIN 4 // from: 1.2
  SAY #54514 /* ~Elhan is at the gates? Then that is where we must go. Thank you, stranger... I pray that you are here to help our city in its darkest hour. Would that I could end the Exile's life myself.~ */
  IF ~~ THEN GOTO 3
END
