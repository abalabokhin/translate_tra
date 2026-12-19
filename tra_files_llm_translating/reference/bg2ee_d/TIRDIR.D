// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : TIRDIR.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~TIRDIR~

IF ~NumTimesTalkedTo(0)~ THEN BEGIN 0 // from:
  SAY #26403 /* ~*cough* Oh... bless you, my <LADYLORD>, bless you! *cough* I did not know how much longer I would survive buried in there as I was!~ */
  IF ~~ THEN REPLY #26404 /* ~Who are you? And how did you end up being buried alive?~ */ DO ~SetGlobal("TirdirGravekeeper","GLOBAL",1)
~ GOTO 1
END

IF ~~ THEN BEGIN 1 // from: 0.0
  SAY #26405 /* ~I... I was buried by the men who kidnapped me! *cough* They held me for ransom from my family, and after my family had paid, they knocked me out.~ */
  IF ~~ THEN GOTO 2
END

IF ~~ THEN BEGIN 2 // from: 1.0
  SAY #26406 /* ~I... I remember being carried here and thrown into that grave next to another body! And then they buried me alive! *cough*~ */
  IF ~!IsValidForPartyDialog("Aerie")
!IsValidForPartyDialog("Nalia")~ THEN GOTO 3
  IF ~IsValidForPartyDialog("Aerie")~ THEN EXTERN ~AERIEJ~ 94
  IF ~!IsValidForPartyDialog("Aerie")
IsValidForPartyDialog("Nalia")~ THEN EXTERN ~NALIAJ~ 256
END

IF ~~ THEN BEGIN 3 // from: 2.0
  SAY #26407 /* ~I am sure... I am sure I would have died if you had not arrived so soon! *shudder* What a horrid death these evil men had in store for me! Ohhh...~ */
  IF ~~ THEN REPLY #26408 /* ~These men must be stopped! What can you tell me about them?~ */ GOTO 4
  IF ~~ THEN REPLY #26409 /* ~You should report this to the garrison at once!~ */ GOTO 6
  IF ~~ THEN REPLY #26410 /* ~Well, I am pleased to have saved your life, at least. On your way, then.~ */ GOTO 9
END

IF ~~ THEN BEGIN 4 // from: 3.0 8.0
  SAY #26411 /* ~I... don't know their names. There were three of them. The youngest carried me here. He dressed all in red... strange and bright as you please.~ */
  IF ~~ THEN UNSOLVED_JOURNAL #34301 /* ~Find the kidnappers who buried Tirdir

Tirdir mentioned that three people kidnapped him and buried him alive, but he doesn't know their names. The one that brought him here was dressed all in bright red. Tirdir tore a scrap off his cloak. Perhaps it will assist me in identifying the culprit.~ */ GOTO 5
END

IF ~~ THEN BEGIN 5 // from: 4.0
  SAY #26412 /* ~I woke up with this in my hand... I think I must have torn it off his shirt when he threw me in the grave. Here... perhaps it will help you find him.~ */
  IF ~~ THEN REPLY #26413 /* ~Is there anything else you can think of?~ */ DO ~GiveItem("MISC5N",[PC])
~ UNSOLVED_JOURNAL #34302 /* ~Find the kidnappers who buried Tirdir

Tirdir also said there was a second man present when he was buried. He thought that it might be the gravekeeper, but he wasn't sure. The gravekeeper must surely know something, regardless.~ */ GOTO 10
  IF ~~ THEN REPLY #26414 /* ~Perhaps you should report this to the garrison as well.~ */ DO ~GiveItem("MISC5N",[PC])
~ GOTO 6
  IF ~~ THEN REPLY #26415 /* ~Thank you... I shall do my best to locate these men.~ */ DO ~GiveItem("MISC5N",[PC])
~ GOTO 11
END

IF ~~ THEN BEGIN 6 // from: 3.1 5.1
  SAY #26416 /* ~Oh no, I couldn't! These men are still out there... and they will surely come after me and my family if they knew I said anything!~ */
  IF ~~ THEN GOTO 7
END

IF ~~ THEN BEGIN 7 // from: 6.0 9.0
  SAY #26417 /* ~They said they had done this before! Kidnapped people and buried them here for money! They will surely exact revenge if I go to the garrison!~ */
  IF ~~ THEN GOTO 8
END

IF ~~ THEN BEGIN 8 // from: 7.0
  SAY #26418 /* ~Please... you must... you must stop them! I beg of you!~ */
  IF ~~ THEN REPLY #26419 /* ~Perhaps you are right. What can you tell me about these men?~ */ GOTO 4
  IF ~~ THEN REPLY #26420 /* ~Sorry... I have no time to help you. You will have to go to the garrison.~ */ GOTO 12
END

IF ~~ THEN BEGIN 9 // from: 3.2
  SAY #26421 /* ~I... I thank you for saving my life. But I am still in danger! *cough* You... look capable with your weapons... please find these men and stop them!~ */
  IF ~~ THEN GOTO 7
END

IF ~~ THEN BEGIN 10 // from: 5.0
  SAY #26422 /* ~Only that... there was someone who spoke to this man. Perhaps the gravekeeper. You should talk to him at least... he must have seen something!~ */
  IF ~~ THEN REPLY #26423 /* ~Thank you... I shall do my best to locate these men and bring them to justice.~ */ GOTO 11
  IF ~~ THEN REPLY #26424 /* ~On second thought, I think there is little I can do. You have your life now... go to the garrison or not, it is your choice.~ */ GOTO 12
END

IF ~~ THEN BEGIN 11 // from: 5.2 10.0
  SAY #26425 /* ~Bless you, my <LADYLORD>! I wish you well. I must return to my family now and let them know I am still alive! Th-thank you, Helm, for watching over me!~ */
  IF ~!IsValidForPartyDialog("Edwin")
!IsValidForPartyDialog("Minsc")
!IsValidForPartyDialog("Anomen")~ THEN DO ~AddexperienceParty(6500)
EscapeArea()~ EXIT
  IF ~IsValidForPartyDialog("Edwin")~ THEN DO ~AddexperienceParty(6500)
EscapeArea()~ EXTERN ~EDWINJ~ 79
  IF ~!IsValidForPartyDialog("Edwin")
IsValidForPartyDialog("Minsc")~ THEN DO ~AddexperienceParty(6500)
EscapeArea()~ EXTERN ~MINSCJ~ 133
  IF ~!IsValidForPartyDialog("Edwin")
!IsValidForPartyDialog("Minsc")
IsValidForPartyDialog("Anomen")~ THEN DO ~AddexperienceParty(6500)
EscapeArea()~ EXTERN ~ANOMENJ~ 224
END

IF ~~ THEN BEGIN 12 // from: 8.1 10.1
  SAY #26426 /* ~Oooh, no, I cannot go to the garrison... but thank you for saving me. I must return to my family. I pray these men don't take another victim. Farewell!~ */
  IF ~!IsValidForPartyDialog("Keldorn")
!IsValidForPartyDialog("Jan")
!IsValidForPartyDialog("Valygar")~ THEN DO ~AddexperienceParty(6500)
EscapeArea()~ EXIT
  IF ~IsValidForPartyDialog("Keldorn")~ THEN DO ~AddexperienceParty(6500)
EscapeArea()~ EXTERN ~KELDORJ~ 158
  IF ~!IsValidForPartyDialog("Keldorn")
IsValidForPartyDialog("Jan")~ THEN DO ~AddexperienceParty(6500)
EscapeArea()~ EXTERN ~JANJ~ 120
  IF ~!IsValidForPartyDialog("Keldorn")
!IsValidForPartyDialog("Jan")
IsValidForPartyDialog("Valygar")~ THEN DO ~AddexperienceParty(6500)
EscapeArea()~ EXTERN ~VALYGARJ~ 63
END
