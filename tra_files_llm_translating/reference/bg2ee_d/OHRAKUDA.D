// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : OHRAKUDA.DLG
// source   : data/Rasaad.bif
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~OHRAKUDA~

IF ~  Range([PC],30)
Global("OHR_FINALE","GLOBAL",0)
~ THEN BEGIN 0 // from:
  SAY #83029 /* ~Faster, you dogs! Move your lazy hides!~ [OH83029] */
  IF ~~ THEN EXTERN ~OHRDWS01~ 0
END

IF ~~ THEN BEGIN 1 // from:
  SAY #83031 /* ~Step it up, you wretches! Do you want to feed the shadows?~ [OH83031] */
  IF ~~ THEN GOTO 2
END

IF ~~ THEN BEGIN 2 // from: 1.0
  SAY #83032 /* ~Is that all your hands can give Shar? I'll feed you your fingers, see if I don't! Apparently, that's all they're good for!~ [OH83032] */
  IF ~~ THEN DO ~SetGlobal("OHR_FINALE","GLOBAL",1)
~ EXIT
END

IF ~  Global("OHR_FINALE","GLOBAL",1)
~ THEN BEGIN 3 // from:
  SAY #83033 /* ~You there, I don't know you. Who are you? What's your business down here?~ [OH83033] */
  IF ~~ THEN REPLY #83034 /* ~I've come for Alorgoth. Where is he?~ */ GOTO 5
  IF ~~ THEN REPLY #83035 /* ~I represent the Athkatlan mining authority. I'm here investigating complaints about Deepstone's woeful safety record this past few weeks. What's your name?~ */ GOTO 4
  IF ~~ THEN REPLY #83036 /* ~Bloody.~ */ GOTO 4
END

IF ~~ THEN BEGIN 4 // from: 3.1 3.2
  SAY #83037 /* ~We have an intruder! Kill them!~ [OH83037] */
  IF ~~ THEN DO ~SetGlobal("OHR_FINALE","GLOBAL",2)
~ EXIT
  IF ~  IfValidForPartyDialogue("RASAAD")
~ THEN EXTERN ~RASAA25J~ 113
END

IF ~~ THEN BEGIN 5 // from: 3.0
  SAY #83039 /* ~You'll die before you lay eyes on the master!~ [OH83039] */
  IF ~~ THEN DO ~SetGlobal("OHR_FINALE","GLOBAL",2)
~ EXIT
  IF ~  IfValidForPartyDialogue("RASAAD")
~ THEN EXTERN ~RASAA25J~ 114
END
