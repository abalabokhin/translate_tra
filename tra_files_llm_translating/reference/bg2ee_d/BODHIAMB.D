// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : BODHIAMB.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~BODHIAMB~
//////////////////////////////////////////////////
// WARNING: this file contains non-trivial WEIGHTs
//////////////////////////////////////////////////

IF WEIGHT #4 /* Triggers after states #: 23 29 27 37 even though they appear after this state */
~  True()
~ THEN BEGIN 0 // from:
  SAY #56479 /* ~You are becoming an impressive pest, one that I am finding difficult to ignore!~ [BODHIX33] */
  IF ~~ THEN GOTO 1
END

IF ~~ THEN BEGIN 1 // from: 0.0
  SAY #56480 /* ~Honestly, <CHARNAME>, I simply do not know what to do with you. I grow tired of seeing you in my shadow.~ */
  IF ~~ THEN REPLY #56521 /* ~I am not the one that fled our last encounter, Bodhi. Sorry if I... scared you.~ */ GOTO 2
  IF ~~ THEN REPLY #56522 /* ~You are all shadow, Bodhi. I am the light that will mark the new day.~ */ GOTO 3
  IF ~~ THEN REPLY #56523 /* ~And I grow tired of you. I will have your head on a pike before we are through here!~ */ GOTO 4
END

IF ~~ THEN BEGIN 2 // from: 1.0
  SAY #56524 /* ~Hardly. It was simply more important that I report of your condition to Irenicus. He has decided that it is of no importance, interesting though it is.~ */
  IF ~~ THEN GOTO 5
END

IF ~~ THEN BEGIN 3 // from: 1.1
  SAY #56525 /* ~What in blazes are you blathering on about? You speak as though someone is scribing your words for some pompous book of history.~ */
  IF ~~ THEN GOTO 5
END

IF ~~ THEN BEGIN 4 // from: 1.2
  SAY #56526 /* ~Oooh, you are no less the fighter for having been through the drow, are you? A pity you are not of more use.~ */
  IF ~~ THEN GOTO 5
END

IF ~~ THEN BEGIN 5 // from: 2.0 3.0 4.0
  SAY #56532 /* ~Regardless, I have not the time to stand here discussing what you will or will not do. I have more important duties to take care of.~ */
  IF ~  OR(2)
!InParty("Neera")
!Global("NeeraRomanceActive","GLOBAL",2)
OR(2)
!InParty("Hexxat")
!Global("HexxatRomanceActive","GLOBAL",2)
OR(2)
!InParty("Dorn")
!Global("DornRomanceActive","GLOBAL",2)
OR(2)
!InParty("Rasaad")
!Global("RasaadRomanceActive","GLOBAL",2)
OR(2)
!InParty("Aerie")
!Global("AerieRomanceActive","GLOBAL",2)
OR(2)
!InParty("Anomen")
!Global("AnomenRomanceActive","GLOBAL",2)
OR(2)
!InParty("Jaheira")
!Global("JaheiraRomanceActive","GLOBAL",2)
OR(2)
!InParty("Viconia")
!Global("ViconiaRomanceActive","GLOBAL",2)
~ THEN GOTO 6
  IF ~  Global("JaheiraRomanceActive","GLOBAL",2)
InParty("jaheira")
~ THEN GOTO 8
  IF ~  Global("ViconiaRomanceActive","GLOBAL",2)
InParty("viconia")
~ THEN GOTO 9
  IF ~  Global("AerieRomanceActive","GLOBAL",2)
InParty("aerie")
~ THEN GOTO 10
  IF ~  Global("AnomenRomanceActive","GLOBAL",2)
InParty("anomen")
~ THEN GOTO 11
  IF ~  Global("RasaadRomanceActive","GLOBAL",2)
InParty("rasaad")
~ THEN GOTO 20
  IF ~  Global("DornRomanceActive","GLOBAL",2)
InParty("Dorn")
~ THEN GOTO 24
  IF ~  Global("HexxatRomanceActive","GLOBAL",2)
InParty("Hexxat")
~ THEN GOTO 30
  IF ~  Global("NeeraRomanceActive","GLOBAL",2)
InParty("Neera")
~ THEN GOTO 34
END

IF ~~ THEN BEGIN 6 // from: 5.0 8.0 9.0 10.0 11.0 20.0 24.0 30.0 34.0
  SAY #56533 /* ~A simple warning, one that you would do well to heed. Follow Irenicus no more, <CHARNAME>, or your end will be dire indeed.~ */
  IF ~~ THEN GOTO 7
END

IF ~~ THEN BEGIN 7 // from: 6.0
  SAY #56535 /* ~I will speak no more to you. Fight, and if you survive, be thankful and go home.~ */
  IF ~~ THEN DO ~DialogueInterrupt(FALSE)
CreateCreatureObject("VAMPIM01",Myself,0,0,0)
CreateCreatureObject("VAMPIM01",Myself,0,0,0)
CreateCreatureObject("VAMPIM01",Myself,0,0,0)
CreateCreatureObject("VAMPIM01",Myself,0,0,0)
ForceSpell(Myself,DRYAD_TELEPORT)
Wait(1)
SetGlobal("Deactivate0801","AR0800",3)
DestroySelf()
~ UNSOLVED_JOURNAL #16351 /* ~The final battle with Bodhi

Bodhi has revealed herself to me, letting me know that she is aware of my pursuit... and in an attempt to dissuade me from entering her lair unleashed yet more of her undead creations upon me. She swears I will lose much more than my life if I continue to pursue her... although, in truth, I have little choice.~ */ EXIT
END

IF ~~ THEN BEGIN 8 // from: 5.1
  SAY #56536 /* ~You follow in the hopes of retrieving something dear to you. I say that the longer you keep this up, the more you will lose.~ */
  IF ~  OR(2)
!InPartyAllowDead("Jaheira")
Dead("Jaheira")
~ THEN GOTO 6
  IF ~  InPartyAllowDead("Jaheira")
!Dead("Jaheira")
~ THEN GOTO 12
END

IF ~~ THEN BEGIN 9 // from: 5.2
  SAY #56539 /* ~You follow in the hopes of retrieving something dear to you. I say that the longer you keep this up, the more you will lose.~ */
  IF ~  OR(2)
!InPartyAllowDead("Viconia")
Dead("Viconia")
~ THEN GOTO 6
  IF ~  InPartyAllowDead("Viconia")
!Dead("Viconia")
~ THEN GOTO 14
END

IF ~~ THEN BEGIN 10 // from: 5.3
  SAY #56540 /* ~You follow in the hopes of retrieving something dear to you. I say that the longer you keep this up, the more you will lose.~ */
  IF ~  OR(2)
!InPartyAllowDead("Aerie")
Dead("Aerie")
~ THEN GOTO 6
  IF ~  InPartyAllowDead("Aerie")
!Dead("Aerie")
~ THEN GOTO 16
END

IF ~~ THEN BEGIN 11 // from: 5.4
  SAY #56544 /* ~You follow in the hopes of retrieving something dear to you. I say that the longer you keep this up, the more you will lose.~ */
  IF ~  OR(2)
!InPartyAllowDead("Anomen")
Dead("Anomen")
~ THEN GOTO 6
  IF ~  InPartyAllowDead("Anomen")
!Dead("Anomen")
~ THEN GOTO 18
END

IF ~~ THEN BEGIN 12 // from: 8.1
  SAY #56546 /* ~Take poor Jaheira there. I understand you have developed a relationship of sorts. It's so hard on couples when something happens to one of them, don't you agree? ~ */
  IF ~~ THEN EXTERN ~JAHEIRAJ~ 505
END

IF ~~ THEN BEGIN 13 // from:
  SAY #56547 /* ~Ahh, but I do not speak for him, Jaheira. I speak of you. This is a lesson, <CHARNAME>. Follow me and you will lose more than you could imagine. Starting now!~ */
  IF ~~ THEN DO ~ClearAllActions()
StartCutSceneMode()
StartCutSceneEx("Cut53c",FALSE)
~ UNSOLVED_JOURNAL #7002 /* ~The final battle with Bodhi

Bodhi appeared in an ambush shortly before I reached her haven, warning me that she was aware of my pursuit and stealing from me the one person that is dearest to my heart: Jaheira. Before she vanished and unleashed more of her undead creations upon me, Bodhi warned me that if I continue, I will lose even more than I thought possible. I cannot give up on the Rhynn Lanthorn... but now the life and immortal soul of the one I love is at stake as well!~ */ EXIT
END

IF ~~ THEN BEGIN 14 // from: 9.1
  SAY #56548 /* ~Consider the brutish Viconia here. How difficult is it to lose someone when you have only just discovered such feelings?~ */
  IF ~~ THEN EXTERN ~VICONIJ~ 170
END

IF ~~ THEN BEGIN 15 // from:
  SAY #56549 /* ~But does he fear your loss? Let's find out. Follow me further, <CHARNAME>, and you will lose more than you can fathom. Starting now!~ */
  IF ~~ THEN DO ~ClearAllActions()
StartCutSceneMode()
StartCutSceneEx("Cut53d",FALSE)
~ UNSOLVED_JOURNAL #3716 /* ~The final battle with Bodhi

Bodhi appeared in an ambush shortly before I reached her haven, warning me that she was aware of my pursuit and stealing from me the one person that is dearest to my heart: Viconia. Before she vanished and unleashed more of her undead creations upon me, Bodhi warned me that if I continue, I will lose even more than I thought possible. I cannot give up on the Rhynn Lanthorn... but now the life and immortal soul of the one I love is at stake as well!~ */ EXIT
END

IF ~~ THEN BEGIN 16 // from: 10.1
  SAY #56552 /* ~Consider the needs of young Aerie here. It is so rough on your couples when something happens to one of them.~ */
  IF ~~ THEN EXTERN ~AERIEJ~ 178
END

IF ~~ THEN BEGIN 17 // from:
  SAY #56555 /* ~I do not speak of your losing him, child. <CHARNAME>, follow me further and you will lose more than you can imagine. Beginning now!~ */
  IF ~~ THEN DO ~ClearAllActions()
StartCutSceneMode()
StartCutSceneEx("Cut53a",FALSE)
~ UNSOLVED_JOURNAL #5814 /* ~The final battle with Bodhi

Bodhi appeared in an ambush shortly before I reached her haven, warning me that she was aware of my pursuit and stealing from me the one person that is dearest to my heart: Aerie. Before she vanished and unleashed more of her undead creations upon me, Bodhi warned me that if I continue, I will lose even more than I thought possible. I cannot give up on the Rhynn Lanthorn... but now the life and immortal soul of the one I love is at stake as well!~ */ EXIT
END

IF ~~ THEN BEGIN 18 // from: 11.1
  SAY #56556 /* ~Consider the heroic Anomen. It is so scarring when a couple suffers a loss.~ */
  IF ~~ THEN EXTERN ~ANOMENJ~ 291
END

IF ~~ THEN BEGIN 19 // from:
  SAY #56557 /* ~I was not referring to you. Follow me further, <CHARNAME>, and you will lose more than you can imagine. Starting now!~ */
  IF ~~ THEN DO ~ClearAllActions()
StartCutSceneMode()
StartCutSceneEx("Cut53b",FALSE)
~ UNSOLVED_JOURNAL #16331 /* ~The final battle with Bodhi

Bodhi appeared in an ambush shortly before I reached her haven, warning me that she was aware of my pursuit and stealing from me the one person that is dearest to my heart: Anomen. Before she vanished and unleashed more of her undead creations upon me, Bodhi warned me that if I continue, I will lose even more than I thought possible. I cannot give up on the Rhynn Lanthorn... but now the life and immortal soul of the one I love is at stake as well!~ */ EXIT
END

IF ~~ THEN BEGIN 20 // from: 5.5
  SAY #56540 /* ~You follow in the hopes of retrieving something dear to you. I say that the longer you keep this up, the more you will lose.~ */
  IF ~  OR(2)
!IsValidForPartyDialogue("Rasaad")
Dead("Rasaad")
~ THEN GOTO 6
  IF ~  IsValidForPartyDialogue("Rasaad")
!Dead("Rasaad")
~ THEN GOTO 21
END

IF ~~ THEN BEGIN 21 // from: 20.1
  SAY #97300 /* ~Take the monk, for instance. A follower of the Sun Soul, he is commanded to seek the light—but I sense much darkness within him. What has he lost, I wonder, to find himself in such a state?~ */
  IF ~~ THEN EXTERN ~RASAADJ~ 333
END

IF ~~ THEN BEGIN 22 // from:
  SAY #97302 /* ~Such a limited worldview... Your imagination, or lack of one, saddens me. You have much more to lose. I will show you.~ */
  IF ~~ THEN EXTERN ~RASAADJ~ 334
END

IF WEIGHT #3 /* Triggers after states #: 29 27 37 even though they appear after this state */
~  Global("OHR_bodhiamb","AR0800",1)
~ THEN BEGIN 23 // from:
  SAY #97305 /* ~You will pay for that, monk. You will SUFFER. Seize them!~ */
  IF ~~ THEN DO ~SetGlobal("OHR_bodhiamb","AR0800",2)
DialogueInterrupt(FALSE)
CreateCreatureObject("VAMPIM01",Myself,0,0,0)
CreateCreatureObject("VAMPIM01",Myself,0,0,0)
CreateCreatureObject("VAMPIM01",Myself,0,0,0)
CreateCreatureObject("VAMPIM01",Myself,0,0,0)
ForceSpell(Myself,DRYAD_TELEPORT)
Wait(1)
SetGlobal("Deactivate0801","AR0800",3)
DestroySelf()
~ EXIT
END

IF ~~ THEN BEGIN 24 // from: 5.6
  SAY #56540 /* ~You follow in the hopes of retrieving something dear to you. I say that the longer you keep this up, the more you will lose.~ */
  IF ~  OR(2)
!IsValidForPartyDialogue("Dorn")
Dead("Dorn")
~ THEN GOTO 6
  IF ~  IsValidForPartyDialogue("Dorn")
!Dead("Dorn")
~ THEN GOTO 25
END

IF ~~ THEN BEGIN 25 // from: 24.1
  SAY #95197 /* ~Take the half-orc, for instance. His lust for power dwarfs all other concerns in his mind. He would sacrifice anything to increase his might—even you. What say you, Dorn? I can give you more than this <PRO_RACE> ever could.~ */
  IF ~~ THEN EXTERN ~DORNJ~ 847
  IF ~  Global("OHD_urgothoz_patron","GLOBAL",0)
Global("OHD_azothet_patron","GLOBAL",0)
~ THEN EXTERN ~DORNJ~ 41
END

IF ~~ THEN BEGIN 26 // from:
  SAY #95199 /* ~You will submit to me, Dorn—one way or another.~ */
  IF ~~ THEN DO ~ClearAllActions()
StartCutSceneMode()
StartCutSceneEx("OHDBODH1",FALSE)
~ EXIT
END

IF WEIGHT #1 /* Triggers after states #: 37 even though they appear after this state */
~  Global("OHD_bodhiamb_1","AR0800",1)
~ THEN BEGIN 27 // from:
  SAY #95205 /* ~Ahh! You are stronger than I thought, half-orc—I would be a fool to make you stronger.~ */
  IF ~~ THEN EXTERN ~DORNJ~ 42
END

IF ~~ THEN BEGIN 28 // from:
  SAY #95199 /* ~You will submit to me, Dorn—one way or another.~ */
  IF ~~ THEN DO ~ClearAllActions()
StartCutSceneMode()
StartCutSceneEx("OHDBODHI",FALSE)
~ EXIT
END

IF WEIGHT #2 /* Triggers after states #: 37 even though they appear after this state */
~  Global("OHD_bodhiamb","AR0800",1)
~ THEN BEGIN 29 // from:
  SAY #95200 /* ~Ahh! You are right, half-orc. Your patron will not part with you—not willingly, at any rate.~ */
  IF ~~ THEN EXTERN ~DORNJ~ 44
END

IF ~~ THEN BEGIN 30 // from: 5.7
  SAY #56540 /* ~You follow in the hopes of retrieving something dear to you. I say that the longer you keep this up, the more you will lose.~ */
  IF ~  OR(2)
!IsValidForPartyDialogue("hexxat")
Dead("hexxat")
~ THEN GOTO 6
  IF ~  IsValidForPartyDialogue("hexxat")
!Dead("hexxat")
~ THEN GOTO 31
END

IF ~~ THEN BEGIN 31 // from: 30.1
  SAY #98315 /* ~Take your vampire friend, for instance. What was she before she was turned? What brought her to the cold embrace of undeath?~ */
  IF ~~ THEN EXTERN ~HEXXATJ~ 293
END

IF ~~ THEN BEGIN 32 // from:
  SAY #98317 /* ~Even cold and dead, there is a... spark within you, Hexxat. Were you mortal, I would embrace you myself.~ */
  IF ~~ THEN EXTERN ~HEXXATJ~ 294
END

IF ~~ THEN BEGIN 33 // from:
  SAY #98319 /* ~It is. Destroy them.~ */
  IF ~~ THEN DO ~SetGlobal("OHR_bodhiamb","AR0800",2)
DialogueInterrupt(FALSE)
CreateCreatureObject("VAMPIM01",Myself,0,0,0)
CreateCreatureObject("VAMPIM01",Myself,0,0,0)
CreateCreatureObject("VAMPIM01",Myself,0,0,0)
CreateCreatureObject("VAMPIM01",Myself,0,0,0)
ForceSpell(Myself,DRYAD_TELEPORT)
Wait(1)
SetGlobal("Deactivate0801","AR0800",3)
DestroySelf()
~ EXIT
END

IF ~~ THEN BEGIN 34 // from: 5.8
  SAY #56540 /* ~You follow in the hopes of retrieving something dear to you. I say that the longer you keep this up, the more you will lose.~ */
  IF ~  OR(2)
!IsValidForPartyDialogue("Neera")
Dead("Neera")
~ THEN GOTO 6
  IF ~  IsValidForPartyDialogue("Neera")
!Dead("Neera")
~ THEN GOTO 35
END

IF ~~ THEN BEGIN 35 // from: 34.1
  SAY #96098 /* ~Take the half-elven wild mage there. I understand you've developed a relationship of sorts. It's so hard when something terrible befalls one's beloved, don't you agree?~ */
  IF ~~ THEN EXTERN ~NEERAJ~ 491
END

IF ~~ THEN BEGIN 36 // from:
  SAY #96100 /* ~Regardless, half-elf, you're coming with me.~ */
  IF ~~ THEN EXTERN ~NEERAJ~ 492
END

IF WEIGHT #0 ~  Global("OHN_bodhiamb","AR0800",1)
~ THEN BEGIN 37 // from:
  SAY #96102 /* ~What?~ */
  IF ~~ THEN REPLY #99880 /* ~Give her back, Bodhi!~ */ GOTO 38
  IF ~~ THEN REPLY #99881 /* ~Neera! Where'd you take her?~ */ GOTO 38
  IF ~~ THEN REPLY #99882 /* ~You've made a grave mistake, vampire. It will be your last.~ */ GOTO 38
END

IF ~~ THEN BEGIN 38 // from: 37.0 37.1 37.2
  SAY #96103 /* ~Cursed wild mages... Kill them!~ */
  IF ~~ THEN DO ~SetGlobal("OHN_bodhiamb","AR0800",2)
DialogueInterrupt(FALSE)
CreateCreatureObject("VAMPIM01","bodhiamb",0,0,0)
CreateCreatureObject("VAMPIM01","bodhiamb",0,0,0)
CreateCreatureObject("VAMPIM01","bodhiamb",0,0,0)
CreateCreatureObject("VAMPIM01","bodhiamb",0,0,0)
ActionOverride("bodhiamb",ForceSpell(Myself,DRYAD_TELEPORT))
Wait(1)
SetGlobal("Deactivate0801","AR0800",3)
ActionOverride("bodhiamb",DestroySelf())
~ EXIT
END
