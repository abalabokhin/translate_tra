// creator  : /tmp/.mount_NearInhFdnjM/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Icewind Dale Enhanced Edition
// resource : DCOOK.DLG
// source   : data/DLGFILE.bif
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~DCOOK~

IF ~  NumberOfTimesTalkedTo(0)
~ THEN BEGIN 0 // from:
  SAY #9794 /* ~Oy! What are you doin' in my kitchen?~ */
  IF ~~ THEN REPLY #9795 /* ~None of your business, fatty.~ */ GOTO 1
  IF ~~ THEN REPLY #9796 /* ~I'm looking for Marketh.~ */ GOTO 2
  IF ~~ THEN REPLY #9797 /* ~Oops. Sorry. Wrong room.~ */ DO ~SetGlobal("Fleezum_Call","GLOBAL",1)
~ GOTO 3
  IF ~~ THEN REPLY #9798 /* ~Oh, nothing. Farewell.~ */ DO ~SetGlobal("Fleezum_Call","GLOBAL",1)
~ GOTO 3
END

IF ~~ THEN BEGIN 1 // from: 0.0
  SAY #9799 /* ~There's no reason to be hostile, mate. I don' care what you're up to. Just leave me out of it.~ */
  IF ~~ THEN REPLY #9803 /* ~Hey, how about I give you an extra fat lip?~ */ GOTO 4
  IF ~~ THEN REPLY #9805 /* ~Sorry. I'll be leaving now.~ */ DO ~SetGlobal("Fleezum_Call","GLOBAL",1)
~ GOTO 3
END

IF ~~ THEN BEGIN 2 // from: 0.1
  SAY #9807 /* ~Hey now! Last I knew, Marketh was upstairs. I'm just 'is cook. I don't matter for nothin'! Don't hurt me, mate, please!~ */
  IF ~~ THEN REPLY #9808 /* ~Sorry, "mate." I can't let you go crying for help.~ */ DO ~EscapeArea()
~ GOTO 4
  IF ~~ THEN REPLY #9809 /* ~Fine. Just stay out of trouble.~ */ DO ~SetGlobal("Fleezum_Call","GLOBAL",1)
~ GOTO 5
  IF ~~ THEN REPLY #9810 /* ~Okay. Farewell.~ */ DO ~SetGlobal("Fleezum_Call","GLOBAL",1)
~ GOTO 3
END

IF ~~ THEN BEGIN 3 // from: 0.2 0.3 1.1 2.2
  SAY #9811 /* ~Watch out for Fleezum and Flozem, mate. They'll kill you if you try to start somethin' wit' Marketh.~ */
  IF ~~ THEN EXIT
END

IF ~  NumTimesTalkedToGT(0)
~ THEN BEGIN 4 // from: 1.0 2.0
  SAY #9812 /* ~Oy, now, mate. Don't be hurtin' me. I won't squawk. Just leave me be!~ */
  IF ~~ THEN REPLY #9813 /* ~Farewell.~ */ EXIT
END

IF ~~ THEN BEGIN 5 // from: 2.1
  SAY #9814 /* ~Okay, mate. Think I'll do just that.~ */
  IF ~~ THEN EXIT
END
