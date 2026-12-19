// creator  : /tmp/.mount_NearInhFdnjM/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Icewind Dale Enhanced Edition
// resource : DFGG.DLG
// source   : data/DLGFILE.bif
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~DFGG~

IF ~  NumberOfTimesTalkedTo(0)
~ THEN BEGIN 0 // from:
  SAY #10386 /* ~Stop right there. What business do you have here?~ */
  IF ~  Global("Know_Ilmadia","GLOBAL",1)
~ THEN REPLY #10389 /* ~I'm here to see Maiden Ilmadia.~ */ GOTO 1
  IF ~~ THEN REPLY #10391 /* ~Killing is my business. You're my next customer, big guy.~ */ GOTO 2
  IF ~~ THEN REPLY #10392 /* ~My business is none of your concern.~ */ GOTO 3
  IF ~~ THEN REPLY #10393 /* ~Nothing. I'm just lost. I'll find my own way out, thanks.~ */ DO ~SetGlobal("Ilmadia_Attack","GLOBAL",1)
~ GOTO 4
END

IF ~~ THEN BEGIN 1 // from: 0.0
  SAY #10395 /* ~Hrmph. Fine. Go east from here until you reach her house at the edge of the lake.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 2 // from: 0.1
  SAY #10396 /* ~Oh, is that so? You're going to have to do business with my brothers too, then. All of them.~ */
  IF ~~ THEN REPLY #10397 /* ~Heh. I was just joking. Sorry. I'll go now.~ */ GOTO 4
  IF ~~ THEN REPLY #10398 /* ~Sounds good. I'll take care of your mom and dad too if you keep this attitude up.~ */ GOTO 5
END

IF ~~ THEN BEGIN 3 // from: 0.2
  SAY #10399 /* ~Right now, your business is my only concern. If you don't give me a good reason for you being here, I'm gonna pound your little head in.~ */
  IF ~~ THEN REPLY #10400 /* ~Get out of my way. You're all talk and no action. I don't have time for loudmouths and idiots.~ */ GOTO 6
  IF ~~ THEN REPLY #10416 /* ~I'd like to see you try.~ */ DO ~SetGlobal("Ilmadia_Attack","GLOBAL",2)
~ GOTO 5
  IF ~  Class(LastTalkedToBy,PALADIN_ALL)
!Kit(LastTalkedToBy,Blackguard)
~ THEN REPLY #10417 /* ~When one has faith, one needs no further reason. As an agent of a just god, I command you to step aside.~ */ GOTO 7
  IF ~  Class(LastTalkedToBy,CLERIC_ALL)
Alignment(LastTalkedToBy,MASK_GOOD)
~ THEN REPLY #10417 /* ~When one has faith, one needs no further reason. As an agent of a just god, I command you to step aside.~ */ GOTO 7
  IF ~  Class(LastTalkedToBy,CLERIC_ALL)
Alignment(LastTalkedToBy,MASK_EVIL)
~ THEN REPLY #10425 /* ~Silence, infidel! Out of my way before I leave the markings of my black faith on your wart-covered hide!~ */ GOTO 8
  IF ~~ THEN REPLY #10426 /* ~Okay, okay, I got it. I'm leaving.~ */ DO ~SetGlobal("Ilmadia_Attack","GLOBAL",1)
~ GOTO 4
END

IF ~~ THEN BEGIN 4 // from: 0.3 2.0 3.5
  SAY #10427 /* ~Yeah, get out of here... before I get angry. Scuttle around the palace with the rest of Marketh's puny gang. Heh.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 5 // from: 2.1 3.1
  SAY #10428 /* ~That's it. I'm already tired of your big mouth. Get ready to be crushed, pipsqueak.~ */
  IF ~~ THEN DO ~Enemy()
Attack(LastTalkedToBy)
~ EXIT
END

IF ~~ THEN BEGIN 6 // from: 3.0
  SAY #10429 /* ~Heh. Fine, tough guy. If you're looking for Ilmadia, you can find her to the east. Follow the edge of the lake to her house.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 7 // from: 3.2 3.3
  SAY #10430 /* ~Fine, paladin. Have it your way. Maiden Ilmadia is to the east. Follow the edge of the lake to her house. By the way, if you start getting any funny ideas in your head, we'll break your bones one by one, holy warrior.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 8 // from: 3.4
  SAY #10431 /* ~I think you're probably looking for Brother Perdiem, but if you really want to talk to her, Maiden Ilmadia is to the east. Follow the edge of the lake to her house. Don't get any funny ideas in your head, black vicar.~ */
  IF ~~ THEN EXIT
END
