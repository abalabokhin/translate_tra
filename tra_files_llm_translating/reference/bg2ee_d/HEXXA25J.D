// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : HEXXA25J.DLG
// source   : data/25Dialog.bif
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~HEXXA25J~

IF ~~ THEN BEGIN 0 // from:
  SAY #83027 /* ~You've got to let the past go. It'll drag you into the Abyss if you let it.~ */
  IF ~~ THEN DO ~SetGlobal("OHR_CHASM","OH4220",2)
~ EXIT
END

IF ~  AreaCheck("OH4230")
Global("OHR_FINALE","GLOBAL",17)
~ THEN BEGIN 1 // from:
  SAY #83154 /* ~This isn't somewhere we want to be, <CHARNAME>.~ */
  IF ~~ THEN DO ~SetGlobal("OHR_FINALE","GLOBAL",18)
SetGlobalTimer("OHR_TIMER_ALORFIGHT","OH4230",15)
~ EXIT
  IF ~  IfValidForPartyDialogue("HAERDALIS")
~ THEN EXTERN ~HAERD25J~ 16
  IF ~  IfValidForPartyDialogue("KORGAN")
~ THEN EXTERN ~KORGA25J~ 17
  IF ~  IfValidForPartyDialogue("AERIE")
~ THEN EXTERN ~AERIE25J~ 36
  IF ~  IfValidForPartyDialogue("JAN")
~ THEN EXTERN ~JAN25J~ 20
  IF ~  IfValidForPartyDialogue("VALYGAR")
~ THEN EXTERN ~VALYG25J~ 24
  IF ~  IfValidForPartyDialogue("JAHEIRA")
~ THEN EXTERN ~JAHEI25J~ 47
  IF ~  IfValidForPartyDialogue("NEERA")
~ THEN EXTERN ~NEERA25J~ 1
  IF ~  IfValidForPartyDialogue("DORN")
~ THEN EXTERN ~DORN25J~ 0
  IF ~  IfValidForPartyDialogue("MINSC")
~ THEN EXTERN ~MINSC25J~ 14
END

IF ~  AreaCheck("OH4230")
Global("OHR_FINALE","GLOBAL",18)
~ THEN BEGIN 2 // from:
  SAY #83242 /* ~I've been trapped in a cold, dark place before, <CHARNAME>. It's not an experience I care to repeat. We must leave, now.~ */
  IF ~~ THEN DO ~SetGlobal("OHR_FINALE","GLOBAL",19)
~ EXIT
  IF ~  IfValidForPartyDialogue("RASAAD")
~ THEN EXTERN ~RASAA25J~ 137
END

IF ~~ THEN BEGIN 3 // from:
  SAY #84731 /* ~Seriously, <CHARNAME>? Have you no shame?~ */
  IF ~~ THEN EXTERN ~OHRTALLU~ 15
END

IF ~~ THEN BEGIN 4 // from:
  SAY #82095 /* ~You truly are amazing, <CHARNAME>. Wherever you go, you find new friends.~ */
  IF ~~ THEN EXIT
  IF ~  IfValidForPartyDialogue("KORGAN")
~ THEN EXTERN ~KORGA25J~ 18
  IF ~  IfValidForPartyDialogue("VICONIA")
~ THEN EXTERN ~VICON25J~ 47
END

IF ~~ THEN BEGIN 5 // from:
  SAY #82719 /* ~For the love of all the gods, can we just kill them now?~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 6 // from:
  SAY #82994 /* ~I don't believe that worked.~ */
  IF ~~ THEN EXIT
  IF ~  IfValidForPartyDialogue("RASAAD")
~ THEN EXTERN ~RASAA25J~ 210
END

IF ~~ THEN BEGIN 7 // from:
  SAY #82376 /* ~How <PRO_HESHE> speaks the truth. You have no idea.~ */
  IF ~~ THEN EXTERN ~OHRMEEMS~ 52
  IF ~  IfValidForPartyDialogue("neera")
~ THEN EXTERN ~NEERA25J~ 5
END

IF ~~ THEN BEGIN 8 // from:
  SAY #82434 /* ~I've always found the desperate make the best clients.~ */
  IF ~~ THEN EXTERN ~OHRMEEMS~ 63
END

IF ~~ THEN BEGIN 9 // from:
  SAY #82595 /* ~Ignore <PRO_HIMHER>; <PRO_HESHE> thinks <PRO_HESHE>'s being funny.~ */
  IF ~~ THEN EXTERN ~OHRCUDDY~ 18
END

IF ~~ THEN BEGIN 10 // from:
  SAY #82601 /* ~I find Sharran blood tastes basically the same as anyone else's.~ */
  IF ~~ THEN EXTERN ~OHRCUDDY~ 19
END

IF ~  Global("OHD_constelterject","OH5500",1)
~ THEN BEGIN 11 // from:
  SAY #89869 /* ~This isn't getting us any closer to the Scroll, <CHARNAME>. And I don't know how much longer I can take this.~ [OHBLANK] */
  IF ~~ THEN DO ~SetGlobal("OHD_constelterject","OH5500",2)
~ EXIT
END

IF ~  Global("OHD_dorninitial","OH5500",2)
~ THEN BEGIN 12 // from:
  SAY #89666 /* ~This is no place for my kind, <CHARNAME>. Let's get this done quickly before my flesh burns off my bones.~ */
  IF ~~ THEN DO ~SetGlobal("OHD_dorninitial","OH5500",3)
ApplyDamagePercent(Myself,10,FIRE)
~ EXIT
  IF ~  OR(3)
PartyHasItem("ohdsw2hb")
PartyHasItem("ohdsw2hc")
PartyHasItem("ohdsw2hd")
~ THEN DO ~ApplyDamagePercent(Myself,10,FIRE)
~ EXTERN ~OHDSWORD~ 1
END

IF ~  Global("OHD_homeagain","OH5400",1)
~ THEN BEGIN 13 // from:
  SAY #92225 /* ~It's good to be back. Especially as something other than a pile of ash.~ */
  IF ~~ THEN DO ~SetGlobal("OHD_homeagain","OH5400",2)
~ EXIT
  IF ~  IfValidForPartyDialogue("jan")
~ THEN EXTERN ~JAN25J~ 22
  IF ~  IfValidForPartyDialogue("valygar")
~ THEN EXTERN ~VALYG25J~ 27
  IF ~  IfValidForPartyDialogue("nalia")
~ THEN EXTERN ~NALIA25J~ 14
  IF ~  IfValidForPartyDialogue("mazzy")
~ THEN EXTERN ~MAZZY25J~ 13
  IF ~  IfValidForPartyDialogue("korgan")
~ THEN EXTERN ~KORGA25J~ 26
  IF ~  IfValidForPartyDialogue("minsc")
~ THEN EXTERN ~MINSC25J~ 18
  IF ~  IfValidForPartyDialogue("jaheira")
~ THEN EXTERN ~JAHEI25J~ 49
  IF ~  IfValidForPartyDialogue("edwin")
~ THEN EXTERN ~EDWIN25J~ 14
  IF ~  IfValidForPartyDialogue("cernd")
~ THEN EXTERN ~CERND25J~ 9
  IF ~  IfValidForPartyDialogue("aerie")
~ THEN EXTERN ~AERIE25J~ 37
  IF ~  IfValidForPartyDialogue("imoen2")
~ THEN EXTERN ~IMOEN25J~ 37
  IF ~  IfValidForPartyDialogue("rasaad")
~ THEN EXTERN ~RASAA25J~ 244
END

IF ~~ THEN BEGIN 14 // from:
  SAY #92111 /* ~That's the way the game is played.~ */
  IF ~~ THEN EXTERN ~OHDDIXTH~ 6
  IF ~  IfValidForPartyDialogue("neera")
~ THEN EXTERN ~NEERA25J~ 10
  IF ~  IfValidForPartyDialogue("viconia")
~ THEN EXTERN ~VICON25J~ 50
  IF ~  IfValidForPartyDialogue("minsc")
~ THEN EXTERN ~MINSC25J~ 19
  IF ~  IfValidForPartyDialogue("haerdalis")
~ THEN EXTERN ~HAERD25J~ 19
  IF ~  IfValidForPartyDialogue("edwin")
~ THEN EXTERN ~EDWIN25J~ 16
END

IF ~  Global("OHD_finished_comments","OH5500",1)
~ THEN BEGIN 15 // from:
  SAY #92098 /* ~Let's get out of here. I'm burning from the inside.~ */
  IF ~~ THEN DO ~SetGlobal("OHD_finished_comments","OH5500",2)
~ EXIT
  IF ~  IfValidForPartyDialogue("dorn")
~ THEN EXTERN ~DORN25J~ 160
END

IF ~~ THEN BEGIN 16 // from:
  SAY #91377 /* ~Finally. Let's get your name off the Scroll of Retribution and get out of here before I burst into flames.~ */
  IF ~~ THEN EXTERN ~OHDRDEF~ 1
END

IF ~~ THEN BEGIN 17 // from:
  SAY #90114 /* ~We're not here for food, <CHARNAME>. I don't know how much longer I can be here at all.~ */
  IF ~~ THEN EXTERN ~OHDRIKKO~ 0
END

IF ~~ THEN BEGIN 18 // from:
  SAY #85489 /* ~Don't make this harder than it has to be, Phreya.~ [OH85489] */
  IF ~~ THEN EXTERN ~OHHPHREY~ 30
END

IF ~~ THEN BEGIN 19 // from:
  SAY #85490 /* ~You knew the risks when you took the job, Phreya.~ [OH85490] */
  IF ~~ THEN EXTERN ~OHHPHREY~ 31
END

IF ~~ THEN BEGIN 20 // from:
  SAY #98236 /* ~A happy ending to satisfy your readers. I hope the truth matches the tale.~ */
  IF ~~ THEN EXTERN ~SARVOLO~ 9
END

IF ~~ THEN BEGIN 21 // from:
  SAY #98238 /* ~I can think of worse fates. Though I think you overstate the danger I shall face—at least, I hope you do.~ */
  IF ~~ THEN EXTERN ~SARVOLO~ 9
END

IF ~~ THEN BEGIN 22 // from:
  SAY #98320 /* ~So this is what it comes down to. All the dangers you faced, all the sacrifices you made, all for this.~ [OH98320] */
  IF ~~ THEN GOTO 23
END

IF ~~ THEN BEGIN 23 // from: 22.0
  SAY #98321 /* ~I can think of worse gods than you, <CHARNAME>. But I ask you—are you truly comfortable with the idea of becoming <PRO_LADYLORD> of Murder?~ [OH98321] */
  IF ~~ THEN GOTO 25
  IF ~  OR(4)
ReputationLT(Player1,8)
Alignment(Player1,CHAOTIC_EVIL)
Alignment(Player1,NEUTRAL_EVIL)
Alignment(Player1,LAWFUL_EVIL)
~ THEN GOTO 24
END

IF ~~ THEN BEGIN 24 // from: 23.1
  SAY #98322 /* ~Your disposition makes you well suited to be the god of murder, if that is what you truly desire.~ [OH98322] */
  IF ~~ THEN GOTO 25
END

IF ~~ THEN BEGIN 25 // from: 23.0 24.0
  SAY #98323 /* ~I am no longer mortal. I did not seek to become what I am. I had no choice in the matter. You do.~ [OH98323] */
  IF ~~ THEN GOTO 26
END

IF ~~ THEN BEGIN 26 // from: 25.0
  SAY #98324 /* ~Before you make it, ask yourself, "Is this truly what I want to be?" The blood of Bhaal runs through your veins, but your destiny is your own. There will be no turning back from the choice you make now, so choose wisely.~ [OH98324] */
  IF ~True()~ THEN EXTERN ~FINSOL01~ 28
  IF ~IsValidForPartyDialog("Valygar")
Global("ValygarRomanceActive","GLOBAL",2)~ THEN EXTERN ~VALYG25J~ 3
  IF ~IsValidForPartyDialog("Anomen")
Global("AnomenRomanceActive","GLOBAL",2)~ THEN EXTERN ~ANOME25J~ 11
  IF ~IsValidForPartyDialog("Viconia")
Global("ViconiaRomanceActive","GLOBAL",2)~ THEN EXTERN ~VICON25J~ 8
  IF ~IsValidForPartyDialog("Aerie")
Global("AerieRomanceActive","GLOBAL",2)~ THEN EXTERN ~AERIE25J~ 9
  IF ~IsValidForPartyDialog("Jaheira")
Global("JaheiraRomanceActive","GLOBAL",2)~ THEN EXTERN ~JAHEI25J~ 9
  IF ~IsValidForPartyDialog("Valygar")
!Global("ValygarRomanceActive","GLOBAL",2)~ THEN EXTERN ~VALYG25J~ 2
  IF ~IsValidForPartyDialog("Anomen")
!Global("AnomenRomanceActive","GLOBAL",2)~ THEN EXTERN ~ANOME25J~ 10
  IF ~IsValidForPartyDialog("Viconia")
!Global("ViconiaRomanceActive","GLOBAL",2)~ THEN EXTERN ~VICON25J~ 6
  IF ~IsValidForPartyDialog("Aerie")
!Global("AerieRomanceActive","GLOBAL",2)~ THEN EXTERN ~AERIE25J~ 7
  IF ~IsValidForPartyDialog("Jaheira")
!Global("JaheiraRomanceActive","GLOBAL",2)~ THEN EXTERN ~JAHEI25J~ 7
  IF ~IsValidForPartyDialog("Imoen2")~ THEN EXTERN ~IMOEN25J~ 15
  IF ~IsValidForPartyDialog("Sarevok")
!Alignment("Sarevok",MASK_EVIL)~ THEN EXTERN ~SAREV25J~ 2
  IF ~IsValidForPartyDialog("Sarevok")
Alignment("Sarevok",MASK_EVIL)~ THEN EXTERN ~SAREV25J~ 3
  IF ~IsValidForPartyDialog("Minsc")~ THEN EXTERN ~MINSC25J~ 0
  IF ~IsValidForPartyDialog("Nalia")~ THEN EXTERN ~NALIA25J~ 1
  IF ~IsValidForPartyDialog("HaerDalis")~ THEN EXTERN ~HAERD25J~ 1
  IF ~IsValidForPartyDialog("Jan")~ THEN EXTERN ~JAN25J~ 3
  IF ~IsValidForPartyDialog("Cernd")~ THEN EXTERN ~CERND25J~ 0
  IF ~IsValidForPartyDialog("Mazzy")~ THEN EXTERN ~MAZZY25J~ 0
  IF ~IsValidForPartyDialog("Edwin")~ THEN EXTERN ~EDWIN25J~ 0
  IF ~IsValidForPartyDialog("Korgan")~ THEN EXTERN ~KORGA25J~ 2
  IF ~IsValidForPartyDialog("Keldorn")~ THEN EXTERN ~KELDO25J~ 0
  IF ~  IfValidForPartyDialogue("rasaad")
!Global("RasaadRomanceActive","GLOBAL",2)
Global("OHR_FinSol","GLOBAL",0)
~ THEN DO ~SetGlobal("OHR_FinSol","GLOBAL",1)
~ EXTERN ~RASAA25J~ 76
  IF ~  IfValidForPartyDialogue("rasaad")
Global("RasaadRomanceActive","GLOBAL",2)
Global("OHR_FinSol","GLOBAL",0)
~ THEN DO ~SetGlobal("OHR_FinSol","GLOBAL",1)
~ EXTERN ~RASAA25J~ 81
  IF ~  IfValidForPartyDialogue("Dorn")
!Global("DornRomanceActive","GLOBAL",2)
Global("OHD_FinSol","GLOBAL",0)
~ THEN DO ~SetGlobal("OHD_FinSol","GLOBAL",1)
~ EXTERN ~DORN25J~ 57
  IF ~  IfValidForPartyDialogue("Dorn")
Global("DornRomanceActive","GLOBAL",2)
Global("OHD_FinSol","GLOBAL",0)
~ THEN DO ~SetGlobal("OHD_FinSol","GLOBAL",1)
~ EXTERN ~DORN25J~ 58
END

IF ~~ THEN BEGIN 27 // from:
  SAY #98325 /* ~So this is what it comes down to. All the dangers you faced, all the sacrifices you made, all for this.~ [OH98325] */
  IF ~~ THEN GOTO 28
END

IF ~~ THEN BEGIN 28 // from: 27.0
  SAY #98326 /* ~I've enjoyed our time together, <CHARNAME>. More than that—I cherished it. In your arms, I felt I could endure all that I had lost.~ [OH98326] */
  IF ~~ THEN GOTO 29
END

IF ~~ THEN BEGIN 29 // from: 28.0
  SAY #98327 /* ~I am selfish, I admit it. But I'm not so selfish that I would take from you that which I fought so hard to attain—a choice. Cast aside mortality and seize your destiny, if that is your wish. If it is, I hope the new Lady of Murder will not forget what we once had, and look favorably upon me.~ [OH98327] */
  IF ~~ THEN GOTO 30
END

IF ~~ THEN BEGIN 30 // from: 29.0
  SAY #98328 /* ~But know also that if you choose to continue to walk the Prime, you will have me at your side until the very end. Loyalty and love—these were nothing but abstractions to me... until I met you.~ [OH98328] */
  IF ~~ THEN GOTO 31
END

IF ~~ THEN BEGIN 31 // from: 30.0
  SAY #98329 /* ~Now, choose.~ [OH98329] */
  IF ~True()~ THEN EXTERN ~FINSOL01~ 28
  IF ~IsValidForPartyDialog("Valygar")
Global("ValygarRomanceActive","GLOBAL",2)~ THEN EXTERN ~VALYG25J~ 3
  IF ~IsValidForPartyDialog("Anomen")
Global("AnomenRomanceActive","GLOBAL",2)~ THEN EXTERN ~ANOME25J~ 11
  IF ~IsValidForPartyDialog("Viconia")
Global("ViconiaRomanceActive","GLOBAL",2)~ THEN EXTERN ~VICON25J~ 8
  IF ~IsValidForPartyDialog("Aerie")
Global("AerieRomanceActive","GLOBAL",2)~ THEN EXTERN ~AERIE25J~ 9
  IF ~IsValidForPartyDialog("Jaheira")
Global("JaheiraRomanceActive","GLOBAL",2)~ THEN EXTERN ~JAHEI25J~ 9
  IF ~IsValidForPartyDialog("Valygar")
!Global("ValygarRomanceActive","GLOBAL",2)~ THEN EXTERN ~VALYG25J~ 2
  IF ~IsValidForPartyDialog("Anomen")
!Global("AnomenRomanceActive","GLOBAL",2)~ THEN EXTERN ~ANOME25J~ 10
  IF ~IsValidForPartyDialog("Viconia")
!Global("ViconiaRomanceActive","GLOBAL",2)~ THEN EXTERN ~VICON25J~ 6
  IF ~IsValidForPartyDialog("Aerie")
!Global("AerieRomanceActive","GLOBAL",2)~ THEN EXTERN ~AERIE25J~ 7
  IF ~IsValidForPartyDialog("Jaheira")
!Global("JaheiraRomanceActive","GLOBAL",2)~ THEN EXTERN ~JAHEI25J~ 7
  IF ~IsValidForPartyDialog("Imoen2")~ THEN EXTERN ~IMOEN25J~ 15
  IF ~IsValidForPartyDialog("Sarevok")
!Alignment("Sarevok",MASK_EVIL)~ THEN EXTERN ~SAREV25J~ 2
  IF ~IsValidForPartyDialog("Sarevok")
Alignment("Sarevok",MASK_EVIL)~ THEN EXTERN ~SAREV25J~ 3
  IF ~IsValidForPartyDialog("Minsc")~ THEN EXTERN ~MINSC25J~ 0
  IF ~IsValidForPartyDialog("Nalia")~ THEN EXTERN ~NALIA25J~ 1
  IF ~IsValidForPartyDialog("HaerDalis")~ THEN EXTERN ~HAERD25J~ 1
  IF ~IsValidForPartyDialog("Jan")~ THEN EXTERN ~JAN25J~ 3
  IF ~IsValidForPartyDialog("Cernd")~ THEN EXTERN ~CERND25J~ 0
  IF ~IsValidForPartyDialog("Mazzy")~ THEN EXTERN ~MAZZY25J~ 0
  IF ~IsValidForPartyDialog("Edwin")~ THEN EXTERN ~EDWIN25J~ 0
  IF ~IsValidForPartyDialog("Korgan")~ THEN EXTERN ~KORGA25J~ 2
  IF ~IsValidForPartyDialog("Keldorn")~ THEN EXTERN ~KELDO25J~ 0
  IF ~  IfValidForPartyDialogue("rasaad")
!Global("RasaadRomanceActive","GLOBAL",2)
Global("OHR_FinSol","GLOBAL",0)
~ THEN DO ~SetGlobal("OHR_FinSol","GLOBAL",1)
~ EXTERN ~RASAA25J~ 76
  IF ~  IfValidForPartyDialogue("rasaad")
Global("RasaadRomanceActive","GLOBAL",2)
Global("OHR_FinSol","GLOBAL",0)
~ THEN DO ~SetGlobal("OHR_FinSol","GLOBAL",1)
~ EXTERN ~RASAA25J~ 81
  IF ~  IfValidForPartyDialogue("Dorn")
!Global("DornRomanceActive","GLOBAL",2)
Global("OHD_FinSol","GLOBAL",0)
~ THEN DO ~SetGlobal("OHD_FinSol","GLOBAL",1)
~ EXTERN ~DORN25J~ 57
  IF ~  IfValidForPartyDialogue("Dorn")
Global("DornRomanceActive","GLOBAL",2)
Global("OHD_FinSol","GLOBAL",0)
~ THEN DO ~SetGlobal("OHD_FinSol","GLOBAL",1)
~ EXTERN ~DORN25J~ 58
END

IF ~~ THEN BEGIN 32 // from:
  SAY #100190 /* ~You have made your decision, <CHARNAME>. I hope you don't come to regret it. Undeath nearly destroyed me; godhood, I suspect, is a heavier burden still.~ */
  IF ~True()~ THEN EXTERN ~FINSOL01~ 33
  IF ~IsValidForPartyDialog("Valygar")
Global("ValygarRomanceActive","GLOBAL",2)~ THEN EXTERN ~VALYG25J~ 11
  IF ~IsValidForPartyDialog("Anomen")
Global("AnomenRomanceActive","GLOBAL",2)~ THEN EXTERN ~ANOME25J~ 20
  IF ~IsValidForPartyDialog("Viconia")
Global("ViconiaRomanceActive","GLOBAL",2)~ THEN EXTERN ~VICON25J~ 18
  IF ~IsValidForPartyDialog("Aerie")
Global("AerieRomanceActive","GLOBAL",2)~ THEN EXTERN ~AERIE25J~ 20
  IF ~IsValidForPartyDialog("Jaheira")
Global("JaheiraRomanceActive","GLOBAL",2)~ THEN EXTERN ~JAHEI25J~ 18
  IF ~IsValidForPartyDialog("Imoen2")~ THEN EXTERN ~IMOEN25J~ 18
  IF ~IsValidForPartyDialog("Sarevok")
Alignment("Sarevok",MASK_EVIL)~ THEN EXTERN ~SAREV25J~ 4
  IF ~IsValidForPartyDialog("Sarevok")
!Alignment("Sarevok",MASK_EVIL)~ THEN EXTERN ~SAREV25J~ 6
  IF ~  IfValidForPartyDialogue("Rasaad")
Global("OHR_PCGod","GLOBAL",0)
Global("RasaadRomanceActive","GLOBAL",2)
~ THEN DO ~SetGlobal("OHR_PCGod","GLOBAL",1)
~ EXTERN ~RASAA25J~ 84
  IF ~  IfValidForPartyDialogue("Dorn")
Global("OHD_PCGod","GLOBAL",0)
Global("DornRomanceActive","GLOBAL",2)
~ THEN DO ~SetGlobal("OHD_PCGod","GLOBAL",1)
~ EXTERN ~DORN25J~ 59
END

IF ~~ THEN BEGIN 33 // from:
  SAY #100191 /* ~You've made a difficult decision, <CHARNAME>, but it is the right one. Undeath is a burden that nearly destroyed me—who knows what changes godhood would entail? Who in their right mind would WANT to know?~ */
  IF ~True()~ THEN EXTERN ~FINSOL01~ 33
  IF ~IsValidForPartyDialog("Valygar")
Global("ValygarRomanceActive","GLOBAL",2)~ THEN EXTERN ~VALYG25J~ 12
  IF ~IsValidForPartyDialog("Anomen")
Global("AnomenRomanceActive","GLOBAL",2)~ THEN EXTERN ~ANOME25J~ 21
  IF ~IsValidForPartyDialog("Viconia")
Global("ViconiaRomanceActive","GLOBAL",2)~ THEN EXTERN ~VICON25J~ 19
  IF ~IsValidForPartyDialog("Aerie")
Global("AerieRomanceActive","GLOBAL",2)~ THEN EXTERN ~AERIE25J~ 21
  IF ~IsValidForPartyDialog("Jaheira")
Global("JaheiraRomanceActive","GLOBAL",2)~ THEN EXTERN ~JAHEI25J~ 19
  IF ~IsValidForPartyDialog("Imoen2")~ THEN EXTERN ~IMOEN25J~ 19
  IF ~IsValidForPartyDialog("Sarevok")
Alignment("Sarevok",MASK_EVIL)~ THEN EXTERN ~SAREV25J~ 5
  IF ~IsValidForPartyDialog("Sarevok")
!Alignment("Sarevok",MASK_EVIL)~ THEN EXTERN ~SAREV25J~ 7
  IF ~  IfValidForPartyDialogue("Rasaad")
Global("OHR_PCNotGod","GLOBAL",0)
Global("RasaadRomanceActive","GLOBAL",2)
~ THEN DO ~SetGlobal("OHR_PCNotGod","GLOBAL",1)
~ EXTERN ~RASAA25J~ 85
  IF ~  IfValidForPartyDialogue("Dorn")
Global("OHD_PCNotGod","GLOBAL",0)
Global("DornRomanceActive","GLOBAL",2)
~ THEN DO ~SetGlobal("OHD_PCNotGod","GLOBAL",1)
~ EXTERN ~DORN25J~ 60
END

IF ~~ THEN BEGIN 34 // from:
  SAY #99006 /* ~I have known pain, wraith. There is little you can do to hurt me.~ */
  IF ~~ THEN EXTERN ~HGWRA01~ 24
END

IF ~  Global("OHH_wraith","GLOBAL",1)
~ THEN BEGIN 35 // from:
  SAY #99007 /* ~Aunt Daxxii. It's been a while.~ */
  IF ~~ THEN EXTERN ~OHHAUNT~ 0
END

IF ~~ THEN BEGIN 36 // from:
  SAY #99008 /* ~Why are you here? You died many, many years ago. ~ */
  IF ~~ THEN EXTERN ~OHHAUNT~ 1
END

IF ~~ THEN BEGIN 37 // from:
  SAY #99009 /* ~Mother was a Mazewalker. She left to serve Ubtao. You know this.~ */
  IF ~~ THEN EXTERN ~OHHAUNT~ 4
END

IF ~~ THEN BEGIN 38 // from:
  SAY #99010 /* ~I don't believe you.~ */
  IF ~~ THEN EXTERN ~OHHAUNT~ 7
END

IF ~~ THEN BEGIN 39 // from:
  SAY #99011 /* ~You all did. It was centuries ago.~ */
  IF ~~ THEN EXTERN ~OHHAUNT~ 8
END

IF ~  Global("HexxatToBLovetalks","GLOBAL",2)
~ THEN BEGIN 40 // from:
  SAY #97048 /* ~This is ridiculous. What can this Melissan possibly hope to achieve?~ */
  IF ~~ THEN REPLY #97243 /* ~I have no idea.~ */ DO ~IncrementGlobal("HexxatToBLovetalks","GLOBAL",1)
RealSetGlobalTimer("HexxatToBLovetalksTimer","GLOBAL",5400)
~ GOTO 41
  IF ~~ THEN REPLY #97244 /* ~She's trying to save the Bhaalspawn. A noble goal, I'd say.~ */ DO ~IncrementGlobal("HexxatToBLovetalks","GLOBAL",1)
RealSetGlobalTimer("HexxatToBLovetalksTimer","GLOBAL",5400)
~ GOTO 41
  IF ~~ THEN REPLY #97245 /* ~I don't know. Nor do I care to.~ */ DO ~IncrementGlobal("HexxatToBLovetalks","GLOBAL",1)
RealSetGlobalTimer("HexxatToBLovetalksTimer","GLOBAL",5400)
~ GOTO 41
END

IF ~~ THEN BEGIN 41 // from: 40.0 40.1 40.2
  SAY #97049 /* ~Were the situation different, most of these people would happily bathe in her blood. No offense intended, <CHARNAME>.~ */
  IF ~~ THEN REPLY #97246 /* ~None taken.~ */ GOTO 43
  IF ~~ THEN REPLY #97247 /* ~I've seen you bathe in the blood of others, Hexxat. Who are you to judge the Bhaalspawn?~ */ GOTO 42
  IF ~~ THEN REPLY #97248 /* ~I'd bathe in her blood myself, if the opportunity were presented.~ */ GOTO 44
END

IF ~~ THEN BEGIN 42 // from: 41.1
  SAY #97050 /* ~One who knows what it's like to be held against my will.~ */
  IF ~~ THEN GOTO 45
END

IF ~~ THEN BEGIN 43 // from: 41.0
  SAY #97051 /* ~You're an exception to the rule. ~ */
  IF ~~ THEN GOTO 45
END

IF ~~ THEN BEGIN 44 // from: 41.2
  SAY #97052 /* ~My point exactly.~ */
  IF ~~ THEN GOTO 45
END

IF ~~ THEN BEGIN 45 // from: 42.0 43.0 44.0
  SAY #97053 /* ~Enclosing so many volatile creatures in such a small space can lead to nothing good.~ */
  IF ~~ THEN REPLY #97249 /* ~She's just trying to help.~ */ GOTO 48
  IF ~~ THEN REPLY #97250 /* ~Perhaps they'll realize the danger they're in and band together.~ */ GOTO 47
  IF ~~ THEN REPLY #97251 /* ~A few more weeks and things here are going to get... entertaining.~ */ GOTO 46
END

IF ~~ THEN BEGIN 46 // from: 45.2
  SAY #97054 /* ~That's one word for it.~ */
  IF ~~ THEN GOTO 48
END

IF ~~ THEN BEGIN 47 // from: 45.1
  SAY #97055 /* ~You can't possibly be that naïve.~ */
  IF ~~ THEN GOTO 48
END

IF ~~ THEN BEGIN 48 // from: 45.0 46.0 47.0
  SAY #97056 /* ~Melissan is a fool if she thinks this will change anything.~ */
  IF ~~ THEN REPLY #97252 /* ~Must you always be so cynical?~ */ GOTO 49
  IF ~~ THEN REPLY #97253 /* ~Perhaps, perhaps not. Only time will tell.~ */ GOTO 50
  IF ~~ THEN REPLY #97254 /* ~Agreed. This isn't going to end well.~ */ GOTO 51
END

IF ~~ THEN BEGIN 49 // from: 48.0
  SAY #97057 /* ~It's the safest way to be—a lesson I learned the hard way.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 50 // from: 48.1
  SAY #97058 /* ~And I don't think there is much time left.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 51 // from: 48.2
  SAY #97059 /* ~No. It won't.~ */
  IF ~~ THEN EXIT
END

IF ~  Global("HexxatToBLovetalks","GLOBAL",4)
~ THEN BEGIN 52 // from:
  SAY #97060 /* ~Still collecting the broken, bedraggled, and insane to your cause, I see.~ */
  IF ~~ THEN DO ~IncrementGlobal("HexxatToBLovetalks","GLOBAL",1)
RealSetGlobalTimer("HexxatToBLovetalksTimer","GLOBAL",5400)
~ GOTO 53
END

IF ~~ THEN BEGIN 53 // from: 52.0
  SAY #97061 /* ~It used to mystify me, but seeing your little plane—you're really rather broken yourself, aren't you, darling Bhaalspawn?~ */
  IF ~~ THEN REPLY #97255 /* ~Isn't everyone?~ */ GOTO 54
  IF ~~ THEN REPLY #97256 /* ~You just noticed that now?~ */ GOTO 55
  IF ~~ THEN REPLY #97257 /* ~Excuse me?~ */ GOTO 56
END

IF ~~ THEN BEGIN 54 // from: 53.0
  SAY #97062 /* ~No.~ */
  IF ~~ THEN GOTO 57
END

IF ~~ THEN BEGIN 55 // from: 53.1
  SAY #97063 /* ~I wouldn't say I'm just noticing it now, but it's definitely been confirmed. Just look around you.~ */
  IF ~~ THEN GOTO 57
END

IF ~~ THEN BEGIN 56 // from: 53.2
  SAY #97064 /* ~Don't play coy. ~ */
  IF ~~ THEN GOTO 57
END

IF ~~ THEN BEGIN 57 // from: 54.0 55.0 56.0
  SAY #97065 /* ~This motley collection—that place—are reflections of you. The true you, hidden from the world.~ */
  IF ~~ THEN GOTO 58
END

IF ~~ THEN BEGIN 58 // from: 57.0
  SAY #97066 /* ~And you choose to let me see it. I'm touched.~ */
  IF ~~ THEN REPLY #97258 /* ~Touched in the head. Tell me you don't actually believe the nonsense you're spouting.~ */ GOTO 59
  IF ~~ THEN REPLY #98350 /* ~I'd be happy to show you more later today...~ */ GOTO 62
  IF ~~ THEN REPLY #97259 /* ~Is everything a joke to you?~ */ GOTO 60
  IF ~~ THEN REPLY #97260 /* ~This place is nothing like me. Nothing. ~ */ GOTO 61
END

IF ~~ THEN BEGIN 59 // from: 58.0
  SAY #97067 /* ~Nonsense, is it? If it makes you feel better, I'll take your word for it.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 60 // from: 58.2
  SAY #97068 /* ~You think I'm joking? I'm sorry to hear it.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 61 // from: 58.3
  SAY #97069 /* ~If you insist.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 62 // from: 58.1
  SAY #98351 /* ~Mmm... I'll take that as a promise.~ */
  IF ~~ THEN EXIT
END

IF ~  Global("HexxatToBLovetalks","GLOBAL",6)
~ THEN BEGIN 63 // from:
  SAY #97070 /* ~You know, <CHARNAME>, I don't think I've ever met anyone quite so intent on getting themselves killed.~ */
  IF ~~ THEN REPLY #97261 /* ~Is that what you think I'm doing?~ */ DO ~IncrementGlobal("HexxatToBLovetalks","GLOBAL",1)
RealSetGlobalTimer("HexxatToBLovetalksTimer","GLOBAL",5400)
~ GOTO 64
  IF ~~ THEN REPLY #97262 /* ~That's less my intent than an unfortunate byproduct of what I do intend.~ */ DO ~IncrementGlobal("HexxatToBLovetalks","GLOBAL",1)
RealSetGlobalTimer("HexxatToBLovetalksTimer","GLOBAL",5400)
~ GOTO 64
  IF ~~ THEN REPLY #97263 /* ~You're a woman of the world, Hexxat. I'm sure you've met women far more suicidal than I. Probably even drove a few to it.~ */ DO ~IncrementGlobal("HexxatToBLovetalks","GLOBAL",1)
RealSetGlobalTimer("HexxatToBLovetalksTimer","GLOBAL",5400)
~ GOTO 64
END

IF ~~ THEN BEGIN 64 // from: 63.0 63.1 63.2
  SAY #97071 /* ~Normal adventurers save a few villages, slay a few dragons, explore foreign lands... They're brave, of course, terribly brave. But there comes a time when they must stop. The lucky ones choose to do so—they retire and live on, fat and happy.~ */
  IF ~~ THEN GOTO 65
END

IF ~~ THEN BEGIN 65 // from: 64.0
  SAY #97072 /* ~You aren't one of the lucky ones. You're facing the children of a dead god. Our adventures before were dangerous, but nothing to compare to this.~ */
  IF ~~ THEN REPLY #97264 /* ~No more dangerous than I am. I am a child of Bhaal, after all.~ */ GOTO 66
  IF ~~ THEN REPLY #97265 /* ~Bhaalspawn fall just as hard as everyone else. Trust me, I know what I'm talking about.~ */ GOTO 67
  IF ~~ THEN REPLY #97266 /* ~You think I want to do this?~ */ GOTO 68
END

IF ~~ THEN BEGIN 66 // from: 65.0
  SAY #97073 /* ~One Bhaalspawn standing against many.~ */
  IF ~~ THEN GOTO 68
END

IF ~~ THEN BEGIN 67 // from: 65.1
  SAY #97074 /* ~Technically, they disintegrate, but I see your point.~ */
  IF ~~ THEN GOTO 68
END

IF ~~ THEN BEGIN 68 // from: 65.2 66.0 67.0
  SAY #97075 /* ~You could stop. You don't have to throw your life away.~ */
  IF ~~ THEN REPLY #97267 /* ~I can't stop now. Even if I could, I wouldn't.~ */ GOTO 69
  IF ~~ THEN REPLY #97268 /* ~Even if I do run, they'll find me eventually. There's only one way to end this. ~ */ GOTO 69
  IF ~~ THEN REPLY #97269 /* ~I'm caught in a prophecy, Hexxat. I don't have a choice. I'd think you of all people could understand what that's like.~ */ GOTO 70
END

IF ~~ THEN BEGIN 69 // from: 68.0 68.1 70.0
  SAY #97076 /* ~Just be careful. Life is precious. I don't want to see you waste it.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 70 // from: 68.2
  SAY #97077 /* ~I know the feeling better than most.~ */
  IF ~~ THEN GOTO 69
END

IF ~  Global("HexxatToBLovetalks","GLOBAL",8)
~ THEN BEGIN 71 // from:
  SAY #87298 /* ~There's something I need to tell you, <CHARNAME>.~ [OH87298] */
  IF ~~ THEN REPLY #87341 /* ~I'm all yours, Hexxat. What's up?~ */ DO ~IncrementGlobal("HexxatToBLovetalks","GLOBAL",1)
~ GOTO 74
  IF ~~ THEN REPLY #87342 /* ~That sounds dire.~ */ DO ~IncrementGlobal("HexxatToBLovetalks","GLOBAL",1)
~ GOTO 73
  IF ~~ THEN REPLY #87343 /* ~Can it wait?~ */ DO ~IncrementGlobal("HexxatToBLovetalks","GLOBAL",1)
~ GOTO 72
END

IF ~~ THEN BEGIN 72 // from: 71.2
  SAY #87299 /* ~If it could wait, I wouldn't bring it up in the first place.~ [OH87299] */
  IF ~~ THEN GOTO 74
END

IF ~~ THEN BEGIN 73 // from: 71.1
  SAY #87300 /* ~It could be.~ [OH87300] */
  IF ~~ THEN GOTO 74
END

IF ~~ THEN BEGIN 74 // from: 71.0 72.0 73.0
  SAY #87301 /* ~I find myself... feeling things. Things I'd rather not feel.~ [OH87301] */
  IF ~~ THEN REPLY #87344 /* ~Better to feel something than nothing at all.~ */ GOTO 75
  IF ~~ THEN REPLY #87345 /* ~You want a healing potion?~ */ GOTO 75
  IF ~~ THEN REPLY #87346 /* ~You want to discuss feelings? I thought you were better than that. Begone.~ */ GOTO 89
END

IF ~~ THEN BEGIN 75 // from: 74.0 74.1
  SAY #87302 /* ~These sorts of feelings can be dangerous. I spent a lifetime avoiding exactly the sort of entanglement I now find myself considering.~ [OH87302] */
  IF ~~ THEN REPLY #87347 /* ~Change can be a good thing.~ */ GOTO 82
  IF ~~ THEN REPLY #87348 /* ~And who would you be entangled with?~ */ GOTO 76
  IF ~~ THEN REPLY #87349 /* ~We'll not be getting entangled, I can assure you of that.~ */ GOTO 89
END

IF ~~ THEN BEGIN 76 // from: 75.1
  SAY #87303 /* ~Forget I said anything.~ [OH87303] */
  IF ~~ THEN REPLY #87350 /* ~No, no. Please. Go on.~ */ GOTO 82
  IF ~~ THEN REPLY #87351 /* ~Wait, wait. I was just joking.~ */ GOTO 77
  IF ~~ THEN REPLY #87352 /* ~As you wish.~ */ DO ~SetGlobal("HexxatRomanceActive","GLOBAL",3)
~ EXIT
END

IF ~~ THEN BEGIN 77 // from: 76.1
  SAY #87304 /* ~You mock my feelings. I would do the same were I in your place.~ [OH87304] */
  IF ~~ THEN REPLY #87353 /* ~I would never mock you, Hexxat.~ */ GOTO 79
  IF ~~ THEN REPLY #87354 /* ~We share a sense of humor.~ */ GOTO 102
  IF ~~ THEN REPLY #87355 /* ~Mock your feelings? Impossible. You have no feelings.~ */ GOTO 78
END

IF ~~ THEN BEGIN 78 // from: 77.2
  SAY #87305 /* ~You truly believe that?~ [OH87305] */
  IF ~~ THEN GOTO 89
END

IF ~~ THEN BEGIN 79 // from: 77.0
  SAY #87306 /* ~I deserve no better, letting myself fall in—letting this happen.~ [OH87306] */
  IF ~~ THEN REPLY #87356 /* ~You say that like it's a bad thing.~ */ GOTO 80
  IF ~~ THEN REPLY #87357 /* ~Letting what happen?~ */ GOTO 83
  IF ~~ THEN REPLY #87358 /* ~Whatever you've fallen in, I'm sure you'll climb out again, in time. I've long admired your climbing skills.~ */ GOTO 89
END

IF ~~ THEN BEGIN 80 // from: 79.0
  SAY #87307 /* ~I was careless. When I get careless, people die. I would not see that happen to you.~ [OH87307] */
  IF ~~ THEN REPLY #87359 /* ~That makes two of us.~ */ GOTO 81
  IF ~~ THEN REPLY #87360 /* ~You can't control everything in your world, Hexxat. I know that won't stop you from trying, but it's still the truth.~ */ GOTO 82
  IF ~~ THEN REPLY #87361 /* ~Dying isn't in my plans.~ */ GOTO 81
END

IF ~~ THEN BEGIN 81 // from: 80.0 80.2
  SAY #87308 /* ~Good. Then we'll say no more about it.~ [OH87308] */
  IF ~~ THEN REPLY #87362 /* ~I'm afraid the cat's out of the sack now. We have to discuss this.~ */ GOTO 82
  IF ~~ THEN REPLY #87363 /* ~All right, though I'm not entirely sure what we're saying no more about.~ */ GOTO 104
  IF ~~ THEN REPLY #87364 /* ~Agreed.~ */ DO ~SetGlobal("HexxatRomanceActive","GLOBAL",3)
~ EXIT
END

IF ~~ THEN BEGIN 82 // from: 75.0 76.0 80.1 81.0 102.0 103.0
  SAY #87309 /* ~I think you know where I stand. How do you feel about it?~ [OH87309] */
  IF ~~ THEN REPLY #87365 /* ~Are my feelings not obvious?~ */ GOTO 100
  IF ~~ THEN REPLY #87366 /* ~You think I know where you stand? Think again.~ */ GOTO 83
  IF ~~ THEN REPLY #87367 /* ~I have no feelings one way or the other.~ */ GOTO 86
END

IF ~~ THEN BEGIN 83 // from: 79.1 82.1 103.1
  SAY #87310 /* ~You would make me say it?~ [OH87310] */
  IF ~~ THEN REPLY #87368 /* ~I'm afraid so.~ */ GOTO 105
  IF ~~ THEN REPLY #87369 /* ~You need say nothing more. I understand.~ */ GOTO 84
  IF ~~ THEN REPLY #87370 /* ~Some things are better left unsaid. I believe this is one of them.~ */ GOTO 89
END

IF ~~ THEN BEGIN 84 // from: 83.1
  SAY #87311 /* ~What are you going to do about it?~ [OH87311] */
  IF ~~ THEN REPLY #87371 /* ~I think the question is what are WE going to do about it.~ */ GOTO 94
  IF ~~ THEN REPLY #87372 /* ~Whatever you'll let me.~ */ GOTO 85
  IF ~~ THEN REPLY #87373 /* ~Nothing. Nor should you.~ */ GOTO 89
END

IF ~~ THEN BEGIN 85 // from: 84.1
  SAY #87312 /* ~And when that's done? What then?~ [OH87312] */
  IF ~~ THEN REPLY #87374 /* ~I don't know, Hexxat. What then?~ */ GOTO 92
  IF ~~ THEN REPLY #87375 /* ~We'll burn that bridge when we cross it.~ */ GOTO 86
  IF ~~ THEN REPLY #87376 /* ~Then we'll do it again.~ */ GOTO 88
END

IF ~~ THEN BEGIN 86 // from: 82.2 85.1
  SAY #87313 /* ~That is not the answer I was looking for, <CHARNAME>. But it is the one I needed. This discussion is over—in fact, it never happened.~ [OH87313] */
  IF ~~ THEN REPLY #87377 /* ~What?~ */ GOTO 87
  IF ~~ THEN REPLY #87378 /* ~Come on, Hexxat. There's no reason to be like that.~ */ GOTO 87
  IF ~~ THEN REPLY #87379 /* ~Is this going to affect our friendship?~ */ GOTO 90
END

IF ~~ THEN BEGIN 87 // from: 86.0 86.1 89.0 99.0 99.1
  SAY #87314 /* ~It NEVER happened. I trust we understand each other.~ [OH87314] */
  IF ~~ THEN DO ~SetGlobal("HexxatRomanceActive","GLOBAL",3)
~ EXIT
END

IF ~~ THEN BEGIN 88 // from: 85.2
  SAY #87315 /* ~You can only avoid this for so long, <CHARNAME>.~ [OH87315] */
  IF ~  CheckStatLT(Player1,14,CHR)
~ THEN REPLY #87380 /* ~All right then, here it is: I love you. I have loved you for a long time now. It is my heart's deepest desire that I spend all the rest of my days by your side.~ */ GOTO 98
  IF ~  CheckStatGT(Player1,13,CHR)
~ THEN REPLY #87380 /* ~All right then, here it is: I love you. I have loved you for a long time now. It is my heart's deepest desire that I spend all the rest of my days by your side.~ */ GOTO 97
  IF ~~ THEN REPLY #87381 /* ~I'm sure you're right. But you can believe I'm going to find out exactly how long that is.~ */ GOTO 89
  IF ~~ THEN REPLY #87382 /* ~That remains to be seen.~ */ GOTO 89
END

IF ~~ THEN BEGIN 89 // from: 74.2 75.2 78.0 79.2 83.2 84.2 88.2 88.3 93.0 96.0 102.1 103.2 105.2 106.2 108.2
  SAY #87316 /* ~That is not what I wanted to hear. It is, however, what I needed to hear, and I'm thankful for that. This discussion is over. In fact, it never happened.~ [OH87316] */
  IF ~~ THEN REPLY #87377 /* ~What?~ */ GOTO 87
  IF ~~ THEN REPLY #87383 /* ~Don't be that way, Hexxat. We can still be friends.~ */ GOTO 90
  IF ~~ THEN REPLY #87384 /* ~There's no need for this to affect our working relationship.~ */ GOTO 91
END

IF ~~ THEN BEGIN 90 // from: 86.2 89.1 99.2
  SAY #87317 /* ~We aren't friends, <CHARNAME>. We are professional colleagues. Nothing more. I trust we understand each other. ~ [OH87317] */
  IF ~~ THEN DO ~SetGlobal("HexxatRomanceActive","GLOBAL",3)
~ EXIT
END

IF ~~ THEN BEGIN 91 // from: 89.2 109.0 112.0
  SAY #87318 /* ~We're both professionals. I trust we'll both do what we need to do to see the job done.~ [OH87318] */
  IF ~~ THEN DO ~SetGlobal("HexxatRomanceActive","GLOBAL",3)
~ EXIT
END

IF ~~ THEN BEGIN 92 // from: 85.0
  SAY #87319 /* ~Then you will have a decision to make.~ [OH87319] */
  IF ~~ THEN REPLY #87385 /* ~Then WE will have a decision to make.~ */ GOTO 94
  IF ~~ THEN REPLY #87386 /* ~I've made my decision, Hexxat. I made it quite some time ago.~ */ GOTO 95
  IF ~~ THEN REPLY #87387 /* ~When the time comes, I will make it.~ */ GOTO 93
END

IF ~~ THEN BEGIN 93 // from: 92.2
  SAY #87320 /* ~The time has come and gone, <CHARNAME>.~ [OH87320] */
  IF ~~ THEN GOTO 89
END

IF ~~ THEN BEGIN 94 // from: 84.0 92.0
  SAY #87321 /* ~My decision is made. We would not be talking about this otherwise.~ [OH87321] */
  IF ~~ THEN REPLY #87388 /* ~I made my decision a long time ago.~ */ GOTO 95
  IF ~~ THEN REPLY #87389 /* ~So you love me. That's what you're saying.~ */ GOTO 107
  IF ~~ THEN REPLY #87392 /* ~I make the decisions here, Hexxat. Not you.~ */ GOTO 109
END

IF ~~ THEN BEGIN 95 // from: 92.1 94.0
  SAY #87322 /* ~And?~ [OH87322] */
  IF ~  CheckStatLT(Player1,14,CHR)
~ THEN REPLY #87394 /* ~If you truly need to ask: I am deeply in love with you. Have been for a long time now. It is my heart's deepest desire that I spend all the rest of my days by your side.~ */ GOTO 98
  IF ~  CheckStatGT(Player1,13,CHR)
~ THEN REPLY #87394 /* ~If you truly need to ask: I am deeply in love with you. Have been for a long time now. It is my heart's deepest desire that I spend all the rest of my days by your side.~ */ GOTO 97
  IF ~~ THEN REPLY #87395 /* ~Isn't it obvious?~ */ GOTO 100
  IF ~~ THEN REPLY #87398 /* ~There is nothing between us. I'm sorry.~ */ GOTO 96
END

IF ~~ THEN BEGIN 96 // from: 95.3
  SAY #87323 /* ~No, don't be sorry.~ [OH87323] */
  IF ~~ THEN GOTO 89
END

IF ~~ THEN BEGIN 97 // from: 88.1 95.1 100.1
  SAY #87324 /* ~You're mad.~ [OH87324] */
  IF ~~ THEN REPLY #87405 /* ~I'm in love. It amounts to much the same thing.~ */ GOTO 110
  IF ~~ THEN REPLY #87406 /* ~Am I? So be it.~ */ GOTO 110
  IF ~~ THEN REPLY #87407 /* ~Wrong answer, Hexxat.~ */ GOTO 111
END

IF ~~ THEN BEGIN 98 // from: 88.0 95.0 100.0
  SAY #87325 /* ~You are joking.~ [OH87325] */
  IF ~~ THEN REPLY #87408 /* ~No. It would be easier if I was.~ */ GOTO 111
  IF ~~ THEN REPLY #87409 /* ~Yes! But I had you going, didn't I? Admit it, you almost believed me.~ */ GOTO 99
  IF ~~ THEN REPLY #87410 /* ~I open my heart to you and this is what I get?~ */ GOTO 111
END

IF ~~ THEN BEGIN 99 // from: 98.1
  SAY #87326 /* ~I almost did. This discussion is over. In fact, it never happened.~ [OH87326] */
  IF ~~ THEN REPLY #87377 /* ~What?~ */ GOTO 87
  IF ~~ THEN REPLY #87411 /* ~It was only a joke. Don't be like that.~ */ GOTO 87
  IF ~~ THEN REPLY #87412 /* ~This shouldn't affect our friendship.~ */ GOTO 90
END

IF ~~ THEN BEGIN 100 // from: 82.0 95.2
  SAY #87327 /* ~Feelings are never obvious. Not for people like us.~ [OH87327] */
  IF ~  CheckStatLT(Player1,14,CHR)
~ THEN REPLY #87413 /* ~If you truly need to know: I am deeply in love with you. Have been for a long time now. It is my heart's deepest desire that I spend all the rest of my days by your side.~ */ GOTO 98
  IF ~  CheckStatGT(Player1,13,CHR)
~ THEN REPLY #87413 /* ~If you truly need to know: I am deeply in love with you. Have been for a long time now. It is my heart's deepest desire that I spend all the rest of my days by your side.~ */ GOTO 97
  IF ~~ THEN REPLY #87414 /* ~You started this, Hexxat. You must be the one to finish it.~ */ GOTO 105
  IF ~~ THEN REPLY #87415 /* ~Some things are better left unsaid. It's safer that way.~ */ GOTO 101
END

IF ~~ THEN BEGIN 101 // from: 100.3
  SAY #87328 /* ~Agreed.~ [OH87328] */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 102 // from: 77.1
  SAY #87329 /* ~Is that all we share?~ [OH87329] */
  IF ~~ THEN REPLY #87416 /* ~No. Of course not.~ */ GOTO 82
  IF ~~ THEN REPLY #87417 /* ~Isn't that enough?~ */ GOTO 89
  IF ~~ THEN REPLY #87418 /* ~You know what we share.~ */ GOTO 103
END

IF ~~ THEN BEGIN 103 // from: 102.2
  SAY #87330 /* ~That may not be enough anymore.~ [OH87330] */
  IF ~~ THEN REPLY #87419 /* ~What exactly are you trying to say, Hexxat?~ */ GOTO 82
  IF ~~ THEN REPLY #87420 /* ~I know it's not your nature to be direct, Hexxat. But in this instance, if no other, please—try to overcome your natural tendencies.~ */ GOTO 83
  IF ~~ THEN REPLY #87421 /* ~It will have to be.~ */ GOTO 89
END

IF ~~ THEN BEGIN 104 // from: 81.1
  SAY #87331 /* ~Good. I'm glad we got that sorted out.~ [OH87331] */
  IF ~~ THEN DO ~SetGlobal("HexxatRomanceActive","GLOBAL",3)
~ EXIT
END

IF ~~ THEN BEGIN 105 // from: 83.0 100.2
  SAY #87332 /* ~Here it is, then. During our time together, I've come to have certain feelings for you. Feelings which I am unaccustomed to.~ [OH87332] */
  IF ~~ THEN REPLY #87422 /* ~You love me.~ */ GOTO 106
  IF ~~ THEN REPLY #87423 /* ~Say no more, Hexxat. I love you too.~ */ GOTO 107
  IF ~~ THEN REPLY #87424 /* ~I'm sorry, Hexxat. I just don't feel that way about you.~ */ GOTO 89
END

IF ~~ THEN BEGIN 106 // from: 105.0 107.0
  SAY #87333 /* ~I think I might. As I said, this is not something I am used to.~ [OH87333] */
  IF ~~ THEN REPLY #87425 /* ~You'd better start.~ */ GOTO 108
  IF ~~ THEN REPLY #87426 /* ~I understand it gets easier, in time.~ */ GOTO 111
  IF ~~ THEN REPLY #87427 /* ~Nor should you. I don't know what sort of fantasy world you've been living in, but ours is a professional relationship. And that is all it will ever be.~ */ GOTO 89
END

IF ~~ THEN BEGIN 107 // from: 94.1 105.1
  SAY #87334 /* ~Love you? No, I—I mean... Damn it.~ [OH87334] */
  IF ~~ THEN GOTO 106
END

IF ~~ THEN BEGIN 108 // from: 106.0
  SAY #87335 /* ~You feel the same?~ [OH87335] */
  IF ~~ THEN REPLY #87428 /* ~Isn't it obvious?~ */ GOTO 111
  IF ~~ THEN REPLY #87429 /* ~I do. I have for a long time now.~ */ GOTO 111
  IF ~~ THEN REPLY #87430 /* ~No, of course not. You're a vampire. I could never love a creature like you.~ */ GOTO 89
END

IF ~~ THEN BEGIN 109 // from: 94.2
  SAY #87336 /* ~I do as I will, <CHARNAME>. With your leave or without it, I care not.~ [OH87336] */
  IF ~~ THEN GOTO 91
END

IF ~~ THEN BEGIN 110 // from: 97.0 97.1
  SAY #87337 /* ~It's a madness we share, then. The first of many things we'll share, I suspect.~ [OH87337] */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 111 // from: 97.2 98.0 98.2 106.1 108.0 108.1
  SAY #87338 /* ~I... We... We can't be in love. It doesn't work like that for us.~ [OH87338] */
  IF ~~ THEN REPLY #87431 /* ~I say we can. If we choose to make it work.~ */ GOTO 113
  IF ~~ THEN REPLY #87432 /* ~Says who?~ */ GOTO 113
  IF ~~ THEN REPLY #87433 /* ~As you wish. We'll say no more about it.~ */ GOTO 112
END

IF ~~ THEN BEGIN 112 // from: 111.2
  SAY #87339 /* ~I respect you, <CHARNAME>. Respect you deeply.~ [OH87339] */
  IF ~~ THEN GOTO 91
END

IF ~~ THEN BEGIN 113 // from: 111.0 111.1
  SAY #87340 /* ~All right, <CHARNAME>. If you would take the risk, I will do no less. Let us see what the future holds.~ [OH87340] */
  IF ~~ THEN EXIT
END

IF ~  Global("OHH_saradushtalk","GLOBAL",1)
~ THEN BEGIN 114 // from:
  SAY #97078 /* ~You know Melissan's plan was doomed from the beginning, don't you? All it did was make it easier for Yaga-Shura to destroy the Bhaalspawn.~ */
  IF ~~ THEN DO ~SetGlobal("OHH_saradushtalk","GLOBAL",2)
RealSetGlobalTimer("HexxatToBLovetalksTimer","GLOBAL",5400)
~ GOTO 115
END

IF ~~ THEN BEGIN 115 // from: 114.0
  SAY #97079 /* ~It's a tragedy, there's no denying that. But it may work to our advantage.~ */
  IF ~~ THEN REPLY #97270 /* ~Are you insane? How could this possibly work in our favor?~ */ GOTO 116
  IF ~~ THEN REPLY #97271 /* ~Hundreds of people are dead, perhaps thousands, and all you can see is how it might benefit us?~ */ GOTO 119
  IF ~~ THEN REPLY #97272 /* ~How do you mean?~ */ GOTO 116
END

IF ~~ THEN BEGIN 116 // from: 115.0 115.2 119.0
  SAY #97080 /* ~With the fall of Saradush and Yaga-Shura's death, only a few Bhaalspawn remain.~ */
  IF ~~ THEN GOTO 117
END

IF ~~ THEN BEGIN 117 // from: 116.0
  SAY #97081 /* ~If we move quickly, it should be relatively easy to eliminate the last of Bhaal's children.~ */
  IF ~~ THEN GOTO 118
END

IF ~~ THEN BEGIN 118 // from: 117.0
  SAY #97082 /* ~Saradush's destruction has put godhood within your grasp.~ */
  IF ~~ THEN REPLY #97273 /* ~What is wrong with you? They may have been Bhaalspawn, but they were still people.~ */ GOTO 120
  IF ~~ THEN REPLY #97274 /* ~You're right. This will be over sooner without rogue agents nipping at my heels.~ */ GOTO 121
  IF ~~ THEN REPLY #97275 /* ~They would have fallen before me eventually, but this does make things more convenient.~ */ GOTO 120
END

IF ~~ THEN BEGIN 119 // from: 115.1
  SAY #97083 /* ~That's not ALL I see. But I do see it.~ */
  IF ~~ THEN GOTO 116
END

IF ~~ THEN BEGIN 120 // from: 118.0 118.2
  SAY #97084 /* ~They had to die—them or you. The prophecy makes that abundantly clear.~ */
  IF ~~ THEN REPLY #97276 /* ~There must have been another way. I would have figured something out.~ */ GOTO 122
  IF ~~ THEN REPLY #97277 /* ~You may be right. That doesn't mean I have to like it.~ */ GOTO 123
  IF ~~ THEN REPLY #97278 /* ~The prophecy will be fulfilled. I will take the power that is my birthright.~ */ GOTO 124
END

IF ~~ THEN BEGIN 121 // from: 118.1
  SAY #97085 /* ~This is beginning to seem almost feasible.~ */
  IF ~~ THEN REPLY #97279 /* ~You had doubts?~ */ GOTO 125
  IF ~~ THEN REPLY #97280 /* ~When this is done, I WILL be the last Bhaalspawn standing.~ */ GOTO 124
  IF ~~ THEN REPLY #97281 /* ~Feasible? Try inevitable.~ */ GOTO 126
END

IF ~~ THEN BEGIN 122 // from: 120.0
  SAY #97086 /* ~It's too late now. There's only one way we're going to get through this.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 123 // from: 120.1
  SAY #97087 /* ~No. Just so long as you can live with it.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 124 // from: 120.2 121.1
  SAY #97088 /* ~I believe you.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 125 // from: 121.0
  SAY #97089 /* ~If I did once, none remain now.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 126 // from: 121.2
  SAY #97090 /* ~We'll see.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 127 // from:
  SAY #85200 /* ~I didn't think you were here for the pleasure of my company.~ [OH85200] */
  IF ~~ THEN EXTERN ~OHHCAB25~ 3
END

IF ~~ THEN BEGIN 128 // from:
  SAY #85210 /* ~Sheathe your claws, Cabrina. What does L have to say for himself?~ [OH85210] */
  IF ~~ THEN EXTERN ~OHHCAB25~ 10
END

IF ~~ THEN BEGIN 129 // from:
  SAY #85212 /* ~But I do. What does L have to say for himself?~ [OH85212] */
  IF ~~ THEN EXTERN ~OHHCAB25~ 10
END

IF ~~ THEN BEGIN 130 // from:
  SAY #85214 /* ~You said you brought word from L.~ [OH85214] */
  IF ~~ THEN EXTERN ~OHHCAB25~ 4
END

IF ~~ THEN BEGIN 131 // from:
  SAY #85215 /* ~I must hear what Cabrina has to say, <CHARNAME>.~ [OH85215] */
  IF ~~ THEN REPLY #85216 /* ~You don't, Hexxat. Whatever debt you owed L was paid when you died in Dragomir's Tomb. And if it didn't, it was surely paid in full in Shou Lung and the Tomb of The Unproved.~ */ GOTO 134
  IF ~~ THEN REPLY #85217 /* ~Fine. If you must.~ */ EXTERN ~OHHCAB25~ 13
  IF ~~ THEN REPLY #85218 /* ~I don't.~ */ GOTO 132
END

IF ~~ THEN BEGIN 132 // from: 131.2 134.0
  SAY #85219 /* ~Don't make me choose between you and L.~ [OH85219] */
  IF ~~ THEN REPLY #85220 /* ~Someday, you'll have to make that choice, Hexxat.~ */ GOTO 135
  IF ~~ THEN REPLY #85221 /* ~I won't, but only because I fear I know the choice you'd make. Cabrina, what would L have us do now?~ */ EXTERN ~OHHCAB25~ 13
  IF ~~ THEN REPLY #85222 /* ~I'll choose for you. Farewell.~ */ GOTO 133
END

IF ~~ THEN BEGIN 133 // from: 132.2
  SAY #85223 /* ~Perhaps we'll meet again, <CHARNAME>.~ [OH85223] */
  IF ~~ THEN DO ~LeaveParty()
EscapeArea()
~ EXIT
END

IF ~~ THEN BEGIN 134 // from: 131.0
  SAY #85224 /* ~There's more going on here than you know.~ [OH85224] */
  IF ~~ THEN GOTO 132
END

IF ~~ THEN BEGIN 135 // from: 132.0
  SAY #85225 /* ~I'll burn that bridge another time. Cabrina—did L agree to my terms?~ [OH85225] */
  IF ~~ THEN EXTERN ~OHHCAB25~ 12
END

IF ~~ THEN BEGIN 136 // from:
  SAY #85231 /* ~If you're smart, you'll care about mine. What does L want now?~ [OH85231] */
  IF ~~ THEN EXTERN ~OHHCAB25~ 10
END

IF ~~ THEN BEGIN 137 // from:
  SAY #85238 /* ~Did L agree to my terms?~ [OH85238] */
  IF ~~ THEN EXTERN ~OHHCAB25~ 12
END

IF ~~ THEN BEGIN 138 // from:
  SAY #85240 /* ~What does he want stolen now?~ [OH85240] */
  IF ~~ THEN EXTERN ~OHHCAB25~ 13
END

IF ~~ THEN BEGIN 139 // from:
  SAY #85246 /* ~The Casque of Dragomir, the Shroud of the Unproved, the Claw of the Black Leopard, combined.~ [OH85246] */
  IF ~~ THEN EXTERN ~OHHCAB25~ 15
END

IF ~~ THEN BEGIN 140 // from:
  SAY #85252 /* ~Where does the item need to go?~ [OH85252] */
  IF ~~ THEN EXTERN ~OHHCAB25~ 17
END

IF ~~ THEN BEGIN 141 // from:
  SAY #85258 /* ~Liches.~ [OH85258] */
  IF ~~ THEN EXTERN ~OHHCAB25~ 20
END

IF ~~ THEN BEGIN 142 // from:
  SAY #85264 /* ~And in exchange, he'll give me what I want?~ [OH85264] */
  IF ~~ THEN EXTERN ~OHHCAB25~ 22
END

IF ~~ THEN BEGIN 143 // from:
  SAY #85269 /* ~Some messages are best delivered directly. Give me the Casque.~ [OH85269] */
  IF ~~ THEN EXTERN ~OHHCAB25~ 24
END

IF ~~ THEN BEGIN 144 // from:
  SAY #85275 /* ~I'll handle L my own way, <CHARNAME>. Cabrina, tell me about this new job.~ [OH85275] */
  IF ~~ THEN EXTERN ~OHHCAB25~ 26
END

IF ~~ THEN BEGIN 145 // from:
  SAY #85278 /* ~Has L agreed to the price?~ [OH85278] */
  IF ~~ THEN EXTERN ~OHHCAB25~ 28
END

IF ~~ THEN BEGIN 146 // from:
  SAY #85280 /* ~And in exchange, he wants... what?~ [OH85280] */
  IF ~~ THEN EXTERN ~OHHCAB25~ 13
END

IF ~~ THEN BEGIN 147 // from:
  SAY #85282 /* ~So where are we to take this item?~ [OH85282] */
  IF ~~ THEN EXTERN ~OHHCAB25~ 19
END

IF ~~ THEN BEGIN 148 // from:
  SAY #85284 /* ~Give me the item. I've work to do.~ [OH85284] */
  IF ~~ THEN EXTERN ~OHHCAB25~ 24
END

IF ~  Dead("OHHCABRINA")
~ THEN BEGIN 149 // from:
  SAY #85287 /* ~You have no idea what you cost me, <CHARNAME>. It's cost you a valuable friend and ally.~ [OH85287] */
  IF ~~ THEN DO ~LeaveParty()
EscapeArea()
~ EXIT
  IF ~  Global("HexxatRomanceActive","GLOBAL",2)
~ THEN GOTO 150
END

IF ~~ THEN BEGIN 150 // from: 149.1
  SAY #85288 /* ~It's cost you more than you could imagine.~ [OH85288] */
  IF ~~ THEN DO ~LeaveParty()
EscapeArea()
~ EXIT
END

IF ~  Global("OHH_cabrina25","GLOBAL",1)
InParty(Myself)
HasItem("OHHPRISN",Myself)
~ THEN BEGIN 151 // from:
  SAY #85300 /* ~You should know that this new version of Dragomir's Casque is much improved over the previous one, <CHARNAME>.~ [OH85300] */
  IF ~~ THEN REPLY #85301 /* ~How so?~ */ GOTO 156
  IF ~~ THEN REPLY #85302 /* ~Can you wear it without being paralyzed for decades?~ */ GOTO 152
  IF ~~ THEN REPLY #85303 /* ~You are anxious to use it?~ */ GOTO 157
END

IF ~~ THEN BEGIN 152 // from: 151.1
  SAY #85313 /* ~No. I can, however, tombwalk to L's rebellious lich's tomb at any time. We no longer need visit a graveyard.~ [OH85313] */
  IF ~~ THEN REPLY #85304 /* ~It's not a huge improvement, is it?~ */ GOTO 155
  IF ~~ THEN REPLY #85305 /* ~Can we use it to escape the tomb?~ */ GOTO 153
  IF ~~ THEN REPLY #85306 /* ~Understood.~ */ GOTO 158
END

IF ~~ THEN BEGIN 153 // from: 152.1 156.1
  SAY #85314 /* ~Not until the lich has been subdued.~ [OH85314] */
  IF ~~ THEN REPLY #85307 /* ~This improvement would seem to serve your employer's purposes more than ours.~ */ GOTO 158
  IF ~~ THEN REPLY #85308 /* ~I see. You understand why I'm less than thrilled by these so-called improvements, right?~ */ GOTO 155
  IF ~~ THEN REPLY #85309 /* ~You call that an improvement?~ */ GOTO 154
END

IF ~~ THEN BEGIN 154 // from: 153.2
  SAY #85315 /* ~I'll take what I can get.~ [OH85315] */
  IF ~~ THEN GOTO 155
END

IF ~~ THEN BEGIN 155 // from: 152.0 153.1 154.0 156.0
  SAY #85316 /* ~It'll save us some time, and time is precious, <CHARNAME>. Believe me.~ [OH85316] */
  IF ~~ THEN DO ~SetGlobal("OHH_cabrina25","GLOBAL",2)
~ EXIT
END

IF ~~ THEN BEGIN 156 // from: 151.0 157.0
  SAY #85317 /* ~I can open a necrotic portal to L's rebellious lich's tomb at any time. We no longer need visit a graveyard.~ [OH85317] */
  IF ~~ THEN REPLY #85310 /* ~That is handy.~ */ GOTO 155
  IF ~~ THEN REPLY #85311 /* ~Can we use it within the tomb? If things get ugly, use it to retreat back to the surface?~ */ GOTO 153
  IF ~~ THEN REPLY #85312 /* ~Let's not waste any time, then.~ */ GOTO 162
END

IF ~~ THEN BEGIN 157 // from: 151.2
  SAY #85318 /* ~I would complete this final assignment for L sooner than later.~ [OH85318] */
  IF ~~ THEN GOTO 156
END

IF ~~ THEN BEGIN 158 // from: 152.2 153.0
  SAY #85319 /* ~Let me know when you are ready to face the lich. I would see this assignment for L finished sooner than later.~ [OH85319] */
  IF ~~ THEN DO ~SetGlobal("OHH_cabrina25","GLOBAL",2)
~ EXIT
END

IF ~  Global("OHH_cabrinadead","GLOBAL",1)
~ THEN BEGIN 159 // from:
  SAY #85287 /* ~You have no idea what you cost me, <CHARNAME>. It's cost you a valuable friend and ally.~ [OH85287] */
  IF ~~ THEN DO ~SetGlobal("OHH_cabrinadead","GLOBAL",2)
SetGlobal("OHH_hexxatjoined","LOCALS",0)
LeaveParty()
EscapeArea()
~ EXIT
  IF ~  Global("HexxatRomanceActive","GLOBAL",2)
~ THEN GOTO 160
END

IF ~~ THEN BEGIN 160 // from: 159.1
  SAY #85288 /* ~It's cost you more than you could imagine.~ [OH85288] */
  IF ~~ THEN DO ~SetGlobal("OHH_cabrinadead","GLOBAL",2)
SetGlobal("OHH_hexxatjoined","LOCALS",0)
LeaveParty()
EscapeArea()
~ EXIT
END

IF ~  Global("OHH_cabrina25","GLOBAL",2)
InParty(Myself)
HasItem("OHHPRISN",Myself)
!AreaCheck("AR4500")
~ THEN BEGIN 161 // from:
  SAY #85320 /* ~Are you ready for me to use the Casque of Entrapment, <CHARNAME>?~ [OH85320] */
  IF ~~ THEN REPLY #85321 /* ~Yes, we should move to confront this lich.~ */ GOTO 162
  IF ~~ THEN REPLY #85322 /* ~No, I need more time to prepare.~ */ EXIT
END

IF ~~ THEN BEGIN 162 // from: 156.2 161.0
  SAY #85323 /* ~One more journey into darkness and death.~ [OH85323] */
  IF ~~ THEN REPLY #85324 /* ~The last one.~ */ GOTO 163
  IF ~~ THEN REPLY #85325 /* ~You make it sound so appealing.~ */ GOTO 164
  IF ~~ THEN REPLY #85326 /* ~I'm not ready to take it. Not yet.~ */ GOTO 169
END

IF ~~ THEN BEGIN 163 // from: 162.0
  SAY #85361 /* ~I believe so.~ [OH85361] */
  IF ~~ THEN REPLY #85327 /* ~I hope you're right.~ */ GOTO 164
  IF ~~ THEN REPLY #85328 /* ~Then let's do this thing.~ */ DO ~ClearAllActions()
StartCutSceneMode()
StartCutScene("OHHCUT25")
~ EXIT
  IF ~~ THEN REPLY #85329 /* ~I'm not convinced.~ */ GOTO 169
END

IF ~~ THEN BEGIN 164 // from: 162.1 163.0
  SAY #85362 /* ~What's life without risk?~ [OH85362] */
  IF ~~ THEN REPLY #85330 /* ~Lengthy and content.~ */ GOTO 165
  IF ~~ THEN REPLY #85331 /* ~Boring.~ */ GOTO 172
  IF ~~ THEN REPLY #85332 /* ~A long and drawn-out death. We're better than that. Let's go see this lich.~ */ DO ~ClearAllActions()
StartCutSceneMode()
StartCutScene("OHHCUT25")
~ EXIT
END

IF ~~ THEN BEGIN 165 // from: 164.0
  SAY #85363 /* ~Tell it to someone else, <CHARNAME>. I know you better than that.~ [OH85363] */
  IF ~  Gender(Player1,FEMALE)
Global("HexxatRomanceActive","GLOBAL",2)
~ THEN REPLY #85333 /* ~You could know me better still.~ */ GOTO 166
  IF ~  OR(2)
!Gender(Player1,FEMALE)
!Global("HexxatRomanceActive","GLOBAL",2)
~ THEN REPLY #85333 /* ~You could know me better still.~ */ GOTO 167
  IF ~~ THEN REPLY #85334 /* ~You don't know me as well as you think.~ */ GOTO 173
  IF ~~ THEN REPLY #85335 /* ~You know nothing about me, Hexxat.~ */ DO ~SetGlobal("OHH_romance_active","LOCALS",-1)
~ GOTO 173
END

IF ~~ THEN BEGIN 166 // from: 165.0
  SAY #85364 /* ~When this is over. I promise.~ [OH85364] */
  IF ~~ THEN REPLY #85336 /* ~I'm more enthusiastic about this venture by the second. Shall we?~ */ DO ~ClearAllActions()
StartCutSceneMode()
StartCutScene("OHHCUT25")
~ EXIT
  IF ~  Gender(Player1,FEMALE)
Global("HexxatRomanceActive","GLOBAL",2)
~ THEN REPLY #85337 /* ~Is that true, or are you just telling me what I want to hear?~ */ GOTO 174
  IF ~  OR(2)
!Gender(Player1,FEMALE)
!Global("HexxatRomanceActive","GLOBAL",2)
~ THEN REPLY #85337 /* ~Is that true, or are you just telling me what I want to hear?~ */ GOTO 168
  IF ~~ THEN REPLY #85338 /* ~I'll hold you to that, Hexxat. Let's go.~ */ DO ~ClearAllActions()
StartCutSceneMode()
StartCutScene("OHHCUT25")
~ EXIT
END

IF ~~ THEN BEGIN 167 // from: 165.1
  SAY #85365 /* ~I'd like that.~ [OH85365] */
  IF ~~ THEN REPLY #85339 /* ~Let's do this, then.~ */ DO ~ClearAllActions()
StartCutSceneMode()
StartCutScene("OHHCUT25")
~ EXIT
  IF ~~ THEN REPLY #85340 /* ~Is that true, or are you just telling me what I want to hear?~ */ GOTO 168
  IF ~~ THEN REPLY #85341 /* ~I hope you're telling it true, Hexxat. I really do. All right, I'm ready. Let's go finish a lich.~ */ DO ~ClearAllActions()
StartCutSceneMode()
StartCutScene("OHHCUT25")
~ EXIT
END

IF ~~ THEN BEGIN 168 // from: 166.2 167.1 173.2 173.4 174.2 175.0
  SAY #85366 /* ~I'd be happy to talk to you about this—after we're done with the lich. Are you ready to go?~ [OH85366] */
  IF ~~ THEN REPLY #85342 /* ~I am.~ */ DO ~ClearAllActions()
StartCutSceneMode()
StartCutScene("OHHCUT25")
ClearAllActions()
StartCutSceneMode()
StartCutScene("OHHCUT25")
~ EXIT
  IF ~~ THEN REPLY #85343 /* ~No. I'm afraid this is where our paths diverge. Farewell, Hexxat.~ */ DO ~LeaveParty()
EscapeArea()
~ EXIT
  IF ~~ THEN REPLY #85344 /* ~I cannot say I'm enthusiastic about it, but yes. I'm with you.~ */ DO ~ClearAllActions()
StartCutSceneMode()
StartCutScene("OHHCUT25")
~ EXIT
END

IF ~~ THEN BEGIN 169 // from: 162.2 163.2 171.0 172.2
  SAY #85367 /* ~If not now, when?~ [OH85367] */
  IF ~~ THEN REPLY #85345 /* ~Soon.~ */ GOTO 170
  IF ~~ THEN REPLY #85346 /* ~I don't know. ~ */ GOTO 170
  IF ~~ THEN REPLY #85347 /* ~When I'm ready.~ */ GOTO 170
END

IF ~~ THEN BEGIN 170 // from: 169.0 169.1 169.2 177.1
  SAY #85368 /* ~We started this together, <CHARNAME>. I'd prefer we end it the same way. When you're ready, that's when we shall go.~ [OH85368] */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 171 // from:
  SAY #85369 /* ~You won't help me finish this?~ [OH85369] */
  IF ~~ THEN GOTO 169
END

IF ~~ THEN BEGIN 172 // from: 164.1
  SAY #85370 /* ~Exactly. Will you join me, then?~ [OH85370] */
  IF ~~ THEN REPLY #85348 /* ~Absolutely.~ */ DO ~ClearAllActions()
StartCutSceneMode()
StartCutScene("OHHCUT25")
~ EXIT
  IF ~~ THEN REPLY #85349 /* ~All right.~ */ DO ~ClearAllActions()
StartCutSceneMode()
StartCutScene("OHHCUT25")
~ EXIT
  IF ~~ THEN REPLY #85350 /* ~I cannot.~ */ GOTO 169
END

IF ~~ THEN BEGIN 173 // from: 165.2 165.3
  SAY #85371 /* ~I'd like to change that—when this is over.~ [OH85371] */
  IF ~~ THEN REPLY #85336 /* ~I'm more enthusiastic about this venture by the second. Shall we?~ */ DO ~ClearAllActions()
StartCutSceneMode()
StartCutScene("OHHCUT25")
~ EXIT
  IF ~  Gender(Player1,FEMALE)
Global("HexxatRomanceActive","GLOBAL",2)
~ THEN REPLY #85337 /* ~Is that true, or are you just telling me what I want to hear?~ */ GOTO 174
  IF ~  OR(2)
!Gender(Player1,FEMALE)
!Global("HexxatRomanceActive","GLOBAL",2)
~ THEN REPLY #85337 /* ~Is that true, or are you just telling me what I want to hear?~ */ GOTO 168
  IF ~  Gender(Player1,FEMALE)
Global("HexxatRomanceActive","GLOBAL",2)
~ THEN REPLY #85351 /* ~I'd like to believe you.~ */ GOTO 174
  IF ~  OR(2)
!Gender(Player1,FEMALE)
!Global("HexxatRomanceActive","GLOBAL",2)
~ THEN REPLY #85351 /* ~I'd like to believe you.~ */ GOTO 168
END

IF ~~ THEN BEGIN 174 // from: 166.1 173.1 173.3
  SAY #85372 /* ~You doubt me, <CHARNAME>? I'm hurt.~ [OH85372] */
  IF ~~ THEN REPLY #85352 /* ~That's regrettable—or it would be, if I believed you. This is no joke, Hexxat. I need to know.~ */ GOTO 175
  IF ~~ THEN REPLY #85353 /* ~I so want to say better you than me—but I wouldn't mean it.~ */ GOTO 176
  IF ~~ THEN REPLY #85354 /* ~You've been hurt worse.~ */ GOTO 168
END

IF ~~ THEN BEGIN 175 // from: 174.0
  SAY #85373 /* ~Know this, then: When I'm finally done with L, I belong to you.~ [OH85373] */
  IF ~~ THEN REPLY #85354 /* ~You've been hurt worse.~ */ GOTO 168
END

IF ~~ THEN BEGIN 176 // from: 174.1
  SAY #85374 /* ~I feel the same. I know it may not always seem that way, but I do.~ [OH85374] */
  IF ~~ THEN REPLY #85355 /* ~That will do—for now. Let's finish this.~ */ DO ~ClearAllActions()
StartCutSceneMode()
StartCutScene("OHHCUT25")
~ EXIT
  IF ~~ THEN REPLY #85356 /* ~I hope you're telling the truth, Hexxat.~ */ GOTO 177
  IF ~~ THEN REPLY #85357 /* ~I trust you, Hexxat, though I'm not entirely certain why. Let's finish L's business, so we can properly get on with our own.~ */ DO ~ClearAllActions()
StartCutSceneMode()
StartCutScene("OHHCUT25")
~ EXIT
END

IF ~~ THEN BEGIN 177 // from: 176.1
  SAY #85425 /* ~There's only one way to find out. Are you ready?~ [OH85425] */
  IF ~~ THEN REPLY #85358 /* ~Yes.~ */ DO ~ClearAllActions()
StartCutSceneMode()
StartCutScene("OHHCUT25")
~ EXIT
  IF ~~ THEN REPLY #85359 /* ~No.~ */ GOTO 170
  IF ~~ THEN REPLY #85360 /* ~As ready as I'm ever like to be.~ */ DO ~ClearAllActions()
StartCutSceneMode()
StartCutScene("OHHCUT25")
~ EXIT
END

IF ~  Global("OHH_arrival","OH7300",1)
~ THEN BEGIN 178 // from:
  SAY #85381 /* ~Let's get this done quickly.~ [OH85381] */
  IF ~~ THEN DO ~SetGlobal("OHH_arrival","OH7300",2)
~ EXIT
END

IF ~~ THEN BEGIN 179 // from:
  SAY #85442 /* ~No.~ [OH85442] */
  IF ~~ THEN EXTERN ~OHHPHREY~ 1
END

IF ~~ THEN BEGIN 180 // from:
  SAY #85440 /* ~I'd rather not.~ [OH85440] */
  IF ~~ THEN DO ~SetGlobal("OHH_phreya_z","OH7300",1)
ActionOverride("OHHPHREY",Enemy())
~ EXIT
END

IF ~~ THEN BEGIN 181 // from:
  SAY #85446 /* ~Stay your hand, <CHARNAME>.~ [OH85446] */
  IF ~~ THEN REPLY #85407 /* ~What?~ */ GOTO 182
END

IF ~~ THEN BEGIN 182 // from: 181.0
  SAY #85447 /* ~We've no quarrel with you, Phreya. I'm here to do a job, same as you were. Let us pass.~ [OH85447] */
  IF ~~ THEN EXTERN ~OHHPHREY~ 19
END

IF ~  Global("OHH_phreya","OH7300",2)
Global("OHH_phreya_q","OH7300",1)
~ THEN BEGIN 183 // from:
  SAY #85449 /* ~Let's move on.~ [OH85449] */
  IF ~~ THEN REPLY #85408 /* ~As you wish.~ */ DO ~SetGlobal("OHH_phreya","OH7300",3)
~ EXIT
  IF ~~ THEN REPLY #85409 /* ~You realize Phreya will dog our every move now, right? You do realize that?~ */ DO ~SetGlobal("OHH_phreya","OH7300",3)
~ GOTO 184
  IF ~~ THEN REPLY #85410 /* ~That was a mistake.~ */ DO ~SetGlobal("OHH_phreya","OH7300",3)
~ GOTO 184
END

IF ~~ THEN BEGIN 184 // from: 183.1 183.2
  SAY #85450 /* ~I gave her a chance. I owe her that much.~ [OH85450] */
  IF ~~ THEN REPLY #85411 /* ~She's manipulating you, Hexxat. You see that, don't you?~ */ GOTO 185
  IF ~~ THEN REPLY #85412 /* ~You owe me more. Letting her go hurts our own chances for success.~ */ GOTO 187
  IF ~~ THEN REPLY #85413 /* ~You owe her nothing. When we encounter her next—and we will meet her again—I hope you're ready to do what must be done.~ */ GOTO 186
END

IF ~~ THEN BEGIN 185 // from: 184.0
  SAY #85451 /* ~I see what she's trying to do. When—if—she stands in our way, she'll learn that I'm not so easily led.~ [OH85451] */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 186 // from: 184.2
  SAY #85452 /* ~I always am.~ [OH85452] */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 187 // from: 184.1
  SAY #85453 /* ~I'll take that risk.~ [OH85453] */
  IF ~~ THEN REPLY #85414 /* ~Perhaps next time you could consult me before making a decision that puts my life in danger.~ */ GOTO 189
  IF ~~ THEN REPLY #85415 /* ~So will I, apparently.~ */ GOTO 189
  IF ~~ THEN REPLY #85416 /* ~It's not your place to take it for both of us.~ */ GOTO 188
END

IF ~~ THEN BEGIN 188 // from: 187.2
  SAY #85454 /* ~Don't tell me my place, <CHARNAME>. You won't like where that ends.~ [OH85454] */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 189 // from: 187.0 187.1
  SAY #85455 /* ~Save the scolding till we've done what we came here to do, <CHARNAME>. I can't properly appreciate it while the lich still lives.~ [OH85455] */
  IF ~~ THEN EXIT
END

IF ~  Global("OHH_phreya","OH7300",2)
Global("OHH_phreya_w","OH7300",1)
~ THEN BEGIN 190 // from:
  SAY #85456 /* ~She may be right.~ [OH85456] */
  IF ~~ THEN REPLY #85417 /* ~She's not. You'll see.~ */ DO ~SetGlobal("OHH_phreya","OH7300",3)
~ EXIT
  IF ~~ THEN REPLY #85418 /* ~I know.~ */ DO ~SetGlobal("OHH_phreya","OH7300",3)
~ EXIT
  IF ~~ THEN REPLY #85419 /* ~We'll find out soon enough.~ */ DO ~SetGlobal("OHH_phreya","OH7300",3)
~ EXIT
END

IF ~~ THEN BEGIN 191 // from: 193.1
  SAY #85457 /* ~I feel for Phreya, <CHARNAME>, I truly do. But I'll not risk the success of this mission on her account—or anyone else's.~ [OH85457] */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 192 // from: 193.0
  SAY #85458 /* ~I knew the risks, and so did she. We've no one to blame but ourselves.~ [OH85458] */
  IF ~~ THEN EXIT
END

IF ~  Global("OHH_phreya","OH7300",2)
Global("OHH_phreya_z","OH7300",1)
~ THEN BEGIN 193 // from:
  SAY #85459 /* ~She'll dog us every step we take through this place. We've got to eliminate her.~ [OH85459] */
  IF ~~ THEN REPLY #85420 /* ~I agree, but—you must have some sympathy for her. L treated you both poorly.~ */ DO ~SetGlobal("OHH_phreya","OH7300",3)
~ GOTO 192
  IF ~~ THEN REPLY #85421 /* ~Perhaps we can turn her to our cause. You didn't turn your back on L when he left you to rot in Dragomir's Tomb.~ */ DO ~SetGlobal("OHH_phreya","OH7300",3)
~ GOTO 191
  IF ~~ THEN REPLY #85422 /* ~Agreed. She needs to be put out of everyone's misery. Particularly mine.~ */ DO ~SetGlobal("OHH_phreya","OH7300",3)
~ EXIT
END

IF ~  Global("OHH_phreyatookcloak","OH7300",1)
Global("OHH_phreya","OH7300",6)
~ THEN BEGIN 194 // from:
  SAY #85502 /* ~She's got my cloak. She took my cloak.~ [OH85502] */
  IF ~~ THEN REPLY #85511 /* ~We'll get you another when we're out of this place.~ */ GOTO 195
  IF ~~ THEN REPLY #85512 /* ~Better that than your life.~ */ GOTO 196
  IF ~~ THEN REPLY #85513 /* ~She can't leave this place any more than we can. We'll get it back.~ */ GOTO 195
END

IF ~~ THEN BEGIN 195 // from: 194.0 194.2 196.0
  SAY #85503 /* ~I need it to survive the daylight.~ [OH85503] */
  IF ~~ THEN REPLY #85514 /* ~We'll get it back.~ */ GOTO 199
  IF ~~ THEN REPLY #85515 /* ~Oh, right. It's THAT cloak.~ */ GOTO 199
  IF ~~ THEN REPLY #85516 /* ~Plenty of vampires get by without daylight.~ */ GOTO 197
END

IF ~~ THEN BEGIN 196 // from: 194.1
  SAY #85504 /* ~That cloak IS my life, <CHARNAME>.~ [OH85504] */
  IF ~~ THEN GOTO 195
END

IF ~~ THEN BEGIN 197 // from: 195.2
  SAY #85505 /* ~I won't be one of them. I can't be.~ [OH85505] */
  IF ~~ THEN REPLY #85517 /* ~Calm yourself, Hexxat. We'll get it back.~ */ GOTO 198
  IF ~~ THEN REPLY #85518 /* ~You won't be. I promise.~ */ GOTO 199
  IF ~~ THEN REPLY #85519 /* ~Then stop sniveling and let's get after her.~ */ GOTO 199
END

IF ~~ THEN BEGIN 198 // from: 197.0
  SAY #85506 /* ~Don't patronize me. You have no idea what that cloak means to me.~ [OH85506] */
  IF ~  CheckStatLT(Player1,14,CHR)
~ THEN REPLY #85520 /* ~Phreya's trying to break you down. Don't let her. You've survived worse than this.~ */ GOTO 202
  IF ~  CheckStatGT(Player1,13,CHR)
~ THEN REPLY #85520 /* ~Phreya's trying to break you down. Don't let her. You've survived worse than this.~ */ GOTO 201
  IF ~~ THEN REPLY #85521 /* ~You called it a filthy rag. And it stinks.~ */ GOTO 200
  IF ~~ THEN REPLY #85522 /* ~I'm beginning to get one.~ */ GOTO 199
END

IF ~~ THEN BEGIN 199 // from: 195.0 195.1 197.1 197.2 198.3 200.0 201.0 202.0
  SAY #85507 /* ~We need to move quickly. Gods know what she'll do if we don't catch up to her.~ [OH85507] */
  IF ~~ THEN DO ~SetGlobal("OHH_phreyatookcloak","OH7300",2)
~ EXIT
END

IF ~~ THEN BEGIN 200 // from: 198.2
  SAY #85508 /* ~That's as may be.~ [OH85508] */
  IF ~~ THEN GOTO 199
END

IF ~~ THEN BEGIN 201 // from: 198.1
  SAY #85509 /* ~You're right.~ [OH85509] */
  IF ~~ THEN GOTO 199
END

IF ~~ THEN BEGIN 202 // from: 198.0
  SAY #85510 /* ~You don't know what I've survived, <CHARNAME>. You haven't a clue. Now come on.~ [OH85510] */
  IF ~~ THEN GOTO 199
END

IF ~~ THEN BEGIN 203 // from:
  SAY #85525 /* ~There was a chance for you to walk away from this alive, Phreya. You just lost that chance.~ [OH85525] */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 204 // from:
  SAY #85538 /* ~I trust him to honor his word to me.~ [OH85538] */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 205 // from:
  SAY #85539 /* ~She's telling the truth, <CHARNAME>. I was a predator before I ever became a vampire. I used people and cast them aside. But not you. Never you.~ [OH85539] */
  IF ~~ THEN REPLY #85548 /* ~I believe you.~ */ EXTERN ~OHHPHREY~ 51
  IF ~~ THEN REPLY #85549 /* ~I want to believe you.~ */ GOTO 206
  IF ~~ THEN REPLY #85550 /* ~I can't believe you, Hexxat. I want to, but I cannot.~ */ GOTO 206
  IF ~~ THEN REPLY #85551 /* ~You know what I want to hear, but I never know whether you speak the truth.~ */ GOTO 206
END

IF ~~ THEN BEGIN 206 // from: 205.1 205.2 205.3
  SAY #85540 /* ~If you've ever believed a word I said, believe this, <CHARNAME>.~ [OH85540] */
  IF ~~ THEN EXTERN ~OHHPHREY~ 51
END

IF ~  Global("OHH_break","OH7300",0)
Global("OHH_phreya","OH7300",12)
~ THEN BEGIN 207 // from:
  SAY #85541 /* ~She's taking me apart, <CHARNAME>. Picking away at me, piece by piece. I don't know how much more of this I can endure...~ [OH85541] */
  IF ~~ THEN DO ~SetGlobal("OHH_break","OH7300",2)
~ EXIT
END

IF ~  Global("OHH_doorpuzzle","OH7300",1)
~ THEN BEGIN 208 // from:
  SAY #85626 /* ~These doors are connected... Opening one closes another.~ [OH85626] */
  IF ~~ THEN DO ~SetGlobal("OHH_doorpuzzle","OH7300",2)
~ EXIT
END

IF ~  Global("OHH_necroticcomment","OH7300",1)
~ THEN BEGIN 209 // from:
  SAY #85599 /* ~The barrier has no effect on me.~ [OH85599] */
  IF ~~ THEN DO ~SetGlobal("OHH_necroticcomment","OH7300",2)
AddJournalEntry(86488,INFO)
~ GOTO 210
  IF ~  IfValidForPartyDialogue("dorn")
~ THEN DO ~SetGlobal("OHH_necroticcomment","OH7300",2)
AddJournalEntry(86488,INFO)
~ EXTERN ~DORN25J~ 215
END

IF ~~ THEN BEGIN 210 // from: 209.0
  SAY #85601 /* ~I'll have to go forward on my own.~ [OH85601] */
  IF ~~ THEN REPLY #85608 /* ~I don't like the idea of you venturing alone through a lich's lair.~ */ GOTO 211
  IF ~~ THEN REPLY #85609 /* ~Be careful, said the person invading a lich's crypt.~ */ GOTO 212
  IF ~~ THEN REPLY #85610 /* ~Find a way to remove this obstruction. You can't take a lich on your own.~ */ GOTO 216
END

IF ~~ THEN BEGIN 211 // from: 210.0
  SAY #85602 /* ~I'm not thrilled about it myself, but we've little choice while this barrier blocks your way.~ [OH85602] */
  IF ~~ THEN GOTO 212
END

IF ~~ THEN BEGIN 212 // from: 210.1 211.0
  SAY #85603 /* ~Watch your back.~ [OH85603] */
  IF ~~ THEN REPLY #85611 /* ~You do the same.~ */ GOTO 214
  IF ~~ THEN REPLY #85612 /* ~I'd rather watch yours.~ */ GOTO 213
  IF ~~ THEN REPLY #85613 /* ~Always.~ */ GOTO 215
END

IF ~~ THEN BEGIN 213 // from: 212.1
  SAY #85604 /* ~Yes, I noticed.~ [OH85604] */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 214 // from: 212.0
  SAY #85605 /* ~Count on it.~ [OH85605] */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 215 // from: 212.2
  SAY #85606 /* ~I'll be back soon.~ [OH85606] */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 216 // from: 210.2
  SAY #85607 /* ~I'll do what I have to do, <CHARNAME>. I always have.~ [OH85607] */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 217 // from:
  SAY #85644 /* ~I hope you're entertaining yourself, <CHARNAME>. I doubt anyone else appreciates your humor, least of all the lich.~ [OH85644] */
  IF ~~ THEN EXTERN ~OHHDECOY~ 1
END

IF ~~ THEN BEGIN 218 // from:
  SAY #85645 /* ~You've a thing or two to learn about discretion, <CHARNAME>.~ [OH85645] */
  IF ~~ THEN EXTERN ~OHHPHREY~ 53
END

IF ~~ THEN BEGIN 219 // from:
  SAY #85646 /* ~Can, but won't.~ [OH85646] */
  IF ~~ THEN EXTERN ~OHHPHREY~ 54
END

IF ~~ THEN BEGIN 220 // from:
  SAY #85647 /* ~You flatter yourself, Phreya.~ [OH85647] */
  IF ~~ THEN EXTERN ~OHHDECOY~ 3
END

IF ~~ THEN BEGIN 221 // from:
  SAY #85648 /* ~First, I've a message for you, lich!~ [OH85648] */
  IF ~~ THEN DO ~ActionOverride("OHHPHREY",Enemy())
ActionOverride("OHHDECOY",Enemy())
~ EXIT
END

IF ~~ THEN BEGIN 222 // from:
  SAY #85649 /* ~Take it down!~ [OH85649] */
  IF ~~ THEN DO ~ActionOverride("OHHPHREY",Enemy())
ActionOverride("OHHDECOY",Enemy())
~ EXIT
END

IF ~~ THEN BEGIN 223 // from:
  SAY #85650 /* ~That was too easy. Too easy by far.~ [OH85650] */
  IF ~  IfValidForPartyDialogue("NEERA")
~ THEN EXTERN ~NEERA25J~ 18
  IF ~  !IfValidForPartyDialogue("NEERA")
~ THEN GOTO 226
END

IF ~~ THEN BEGIN 224 // from:
  SAY #85651 /* ~Perhaps I'm making this more difficult than it needs to be. We should check the rest of the crypt, just to be on the safe side.~ */
  IF ~  IfValidForPartyDialogue("NEERA")
~ THEN EXTERN ~NEERA25J~ 19
  IF ~  !IfValidForPartyDialogue("NEERA")
~ THEN EXIT
END

IF ~  Global("OHH_lichlab","OH7300",1)
~ THEN BEGIN 225 // from:
  SAY #85669 /* ~This looks promising.~ [OH85669] */
  IF ~~ THEN DO ~SetGlobal("OHH_lichlab","OH7300",2)
~ EXIT
  IF ~  IfValidForPartyDialogue("neera")
~ THEN DO ~SetGlobal("OHH_lichlab","OH7300",2)
~ EXTERN ~NEERA25J~ 16
  IF ~  IfValidForPartyDialogue("jan")
~ THEN DO ~SetGlobal("OHH_lichlab","OH7300",2)
~ EXTERN ~JAN25J~ 23
END

IF ~  Global("OHH_decoydead","OH7300",1)
~ THEN BEGIN 226 // from: 223.1
  SAY #85677 /* ~The Casque of Entrapment didn't work as it should... Something's not right here.~ [OH85677] */
  IF ~~ THEN REPLY #85690 /* ~Will it get us out of here?~ */ DO ~SetGlobal("OHH_decoydead","OH7300",2)
~ GOTO 230
  IF ~~ THEN REPLY #85691 /* ~Take a look around. NOTHING is right here.~ */ DO ~SetGlobal("OHH_decoydead","OH7300",2)
~ GOTO 227
  IF ~~ THEN REPLY #85692 /* ~The lich is destroyed. Seems about right to me.~ */ DO ~SetGlobal("OHH_decoydead","OH7300",2)
~ GOTO 234
END

IF ~~ THEN BEGIN 227 // from: 226.1
  SAY #85678 /* ~There's something going on, beyond the obvious.~ [OH85678] */
  IF ~~ THEN REPLY #85693 /* ~There usually is...~ */ GOTO 228
  IF ~~ THEN REPLY #85694 /* ~Let's discuss it back at the pocket plane.~ */ GOTO 230
  IF ~~ THEN REPLY #85695 /* ~Curiosity kills more than cats.~ */ GOTO 228
END

IF ~~ THEN BEGIN 228 // from: 227.0 227.2
  SAY #85679 /* ~We can't leave. Not yet.~ [OH85679] */
  IF ~~ THEN REPLY #85696 /* ~We can't leave, or you won't leave?~ */ GOTO 229
  IF ~~ THEN REPLY #85697 /* ~Well, of course not. We've barely begun to loot the place.~ */ GOTO 237
  IF ~~ THEN REPLY #85698 /* ~Why not?~ */ GOTO 230
END

IF ~~ THEN BEGIN 229 // from: 228.0
  SAY #85680 /* ~Both.~ [OH85680] */
  IF ~~ THEN GOTO 230
END

IF ~~ THEN BEGIN 230 // from: 226.0 227.1 228.2 229.0 234.1 237.0
  SAY #85681 /* ~The Casque won't let me tombwalk.~ [OH85681] */
  IF ~~ THEN REPLY #85699 /* ~But the lich is dead.~ */ GOTO 232
  IF ~~ THEN REPLY #85700 /* ~It's broken?~ */ GOTO 231
  IF ~~ THEN REPLY #85701 /* ~L has betrayed us.~ */ GOTO 231
END

IF ~~ THEN BEGIN 231 // from: 230.1 230.2
  SAY #85682 /* ~Either that, or the mission hasn't yet been completed.~ [OH85682] */
  IF ~~ THEN REPLY #85702 /* ~The lich is dead.~ */ GOTO 232
  IF ~  !IfValidForPartyDialogue("neera")
~ THEN REPLY #85703 /* ~How is that possible?~ */ GOTO 233
  IF ~  IfValidForPartyDialogue("neera")
~ THEN REPLY #85703 /* ~How is that possible?~ */ EXTERN ~NEERA25J~ 21
  IF ~~ THEN REPLY #85704 /* ~I've an undead puddle forming beneath my feet that says otherwise.~ */ GOTO 232
END

IF ~~ THEN BEGIN 232 // from: 230.0 231.0 231.3 235.0
  SAY #85683 /* ~A lich is dead.~ [OH85683] */
  IF ~~ THEN GOTO 233
  IF ~  IfValidForPartyDialogue("neera")
~ THEN EXTERN ~NEERA25J~ 21
END

IF ~~ THEN BEGIN 233 // from: 231.1 232.0
  SAY #85684 /* ~This isn't Korkorran. We still have work to do.~ [OH85684] */
  IF ~~ THEN EXIT
  IF ~  IfValidForPartyDialogue("neera")
~ THEN EXTERN ~NEERA25J~ 22
END

IF ~~ THEN BEGIN 234 // from: 226.2
  SAY #85685 /* ~It should not have died as it did...~ [OH85685] */
  IF ~~ THEN REPLY #85705 /* ~What are you suggesting?~ */ GOTO 235
  IF ~~ THEN REPLY #85706 /* ~But it did die. Let's focus on the positive here.~ */ GOTO 230
  IF ~~ THEN REPLY #85707 /* ~Will L truly be bothered by the fashion of the lich's destruction?~ */ GOTO 236
END

IF ~~ THEN BEGIN 235 // from: 234.0
  SAY #85686 /* ~The Casque won't let me tombwalk. The mission hasn't been completed yet.~ [OH85686] */
  IF ~~ THEN REPLY #85708 /* ~How is that possible? The lich is dead.~ */ GOTO 232
  IF ~~ THEN REPLY #85709 /* ~A decoy lich? What kind of twisted mind would do something like that?~ */ GOTO 238
  IF ~~ THEN REPLY #85710 /* ~More undead to kill? I can think of worse ways to spend the <DAYNIGHTALL>.~ */ EXIT
END

IF ~~ THEN BEGIN 236 // from: 234.2
  SAY #85687 /* ~I doubt it—if we'd killed the correct lich.~ [OH85687] */
  IF ~~ THEN EXIT
  IF ~  IfValidForPartyDialogue("neera")
~ THEN EXTERN ~NEERA25J~ 22
END

IF ~~ THEN BEGIN 237 // from: 228.1
  SAY #85688 /* ~This isn't about plunder.~ [OH85688] */
  IF ~~ THEN GOTO 230
END

IF ~~ THEN BEGIN 238 // from: 235.1
  SAY #85689 /* ~Korkorran's, apparently.~ [OH85689] */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 239 // from:
  SAY #85721 /* ~One way or the other.~ [OH85721] */
  IF ~~ THEN EXTERN ~OHHKORK~ 2
END

IF ~~ THEN BEGIN 240 // from:
  SAY #85722 /* ~You know me?~ [OH85722] */
  IF ~~ THEN EXTERN ~OHHKORK~ 3
END

IF ~~ THEN BEGIN 241 // from:
  SAY #85723 /* ~Let it talk.~ [OH85723] */
  IF ~~ THEN REPLY #85792 /* ~What? Why?~ */ GOTO 242
  IF ~~ THEN REPLY #85793 /* ~I've heard enough.~ */ GOTO 242
  IF ~~ THEN REPLY #85794 /* ~I'd rather hear it scream.~ */ EXTERN ~OHHKORK~ 11
END

IF ~~ THEN BEGIN 242 // from: 241.0 241.1
  SAY #85724 /* ~It knows we can hurt it, perhaps destroy it. It's not stupid. It's going to make us an offer.~ [OH85724] */
  IF ~~ THEN EXTERN ~OHHKORK~ 9
  IF ~  IfValidForPartyDialogue("jaheira")
~ THEN EXTERN ~JAHEI25J~ 51
END

IF ~~ THEN BEGIN 243 // from:
  SAY #85720 /* ~Have you a point to make, lich? Because I'm not seeing it.~ [OH85720] */
  IF ~~ THEN REPLY #85798 /* ~It's trying to get in your head. Don't listen to it.~ */ EXTERN ~OHHKORK~ 9
  IF ~~ THEN REPLY #85799 /* ~No, seriously now. Let's stop talking with this thing and kill it.~ */ EXTERN ~OHHKORK~ 9
  IF ~  !IfValidForPartyDialogue("dorn")
~ THEN REPLY #85800 /* ~Would you like me to make you some tea so you can continue your chat? Or can we do what we came to do now?~ */ EXTERN ~OHHKORK~ 9
  IF ~  IfValidForPartyDialogue("dorn")
~ THEN REPLY #85800 /* ~Would you like me to make you some tea so you can continue your chat? Or can we do what we came to do now?~ */ EXTERN ~DORN25J~ 221
END

IF ~~ THEN BEGIN 244 // from:
  SAY #85726 /* ~I did not seek to become what I am. Your destruction is the last stone on my path to regaining what I lost.~ [OH85726] */
  IF ~~ THEN REPLY #85804 /* ~Your deal with L—it's for him to restore your humanity.~ */ GOTO 246
END

IF ~~ THEN BEGIN 245 // from:
  SAY #85727 /* ~I speak of the sun. Of eating for pleasure rather than need. Of seeing my friends as something other than food.~ [OH85727] */
  IF ~~ THEN EXTERN ~OHHKORK~ 14
END

IF ~~ THEN BEGIN 246 // from: 244.0
  SAY #85728 /* ~He has that power.~ [OH85728] */
  IF ~~ THEN REPLY #85807 /* ~People with that kind of power are rarely trustworthy.~ */ GOTO 249
  IF ~~ THEN REPLY #85808 /* ~What kind of creature have we been working for?~ */ EXTERN ~OHHKORK~ 18
  IF ~~ THEN REPLY #85809 /* ~But why would you sacrifice all that you've gained?~ */ GOTO 247
END

IF ~~ THEN BEGIN 247 // from: 246.2
  SAY #85729 /* ~You do not—you cannot understand.~ [OH85729] */
  IF ~~ THEN EXTERN ~OHHKORK~ 14
END

IF ~~ THEN BEGIN 248 // from:
  SAY #85730 /* ~And in exchange?~ [OH85730] */
  IF ~~ THEN EXTERN ~OHHKORK~ 15
END

IF ~~ THEN BEGIN 249 // from: 246.0
  SAY #85731 /* ~We have a business relationship. He hasn't wronged me yet.~ [OH85731] */
  IF ~~ THEN REPLY #85813 /* ~Give it time.~ */ GOTO 252
  IF ~~ THEN REPLY #85814 /* ~There was that one time he let you lie in a vampire's crypt for two hundred years. But other than that, you're right, he's perfectly trustworthy.~ */ EXTERN ~OHHKORK~ 14
  IF ~~ THEN REPLY #85815 /* ~Because you still have value to him. That could change if you were human.~ */ GOTO 250
END

IF ~~ THEN BEGIN 250 // from: 249.2
  SAY #85732 /* ~He valued my skills before I turned. The last thing I need fear is losing his favor.~ [OH85732] */
  IF ~~ THEN EXTERN ~OHHKORK~ 14
END

IF ~~ THEN BEGIN 251 // from:
  SAY #85733 /* ~Truly?~ [OH85733] */
  IF ~~ THEN REPLY #85816 /* ~Well, yeah, but then I never wanted to come here in the first place.~ */ GOTO 254
END

IF ~~ THEN BEGIN 252 // from: 249.0
  SAY #85734 /* ~So I should take Korkorran's offer, then?~ [OH85734] */
  IF ~~ THEN REPLY #85817 /* ~I didn't say that.~ */ GOTO 254
END

IF ~~ THEN BEGIN 253 // from:
  SAY #85735 /* ~You think so?~ [OH85735] */
  IF ~~ THEN REPLY #85818 /* ~This may be your only chance to have your humanity restored. You have to take it.~ */ GOTO 257
  IF ~~ THEN REPLY #85819 /* ~If he's lying, we're well situated to make him pay for it. Will we ever be able to say the same of L?~ */ GOTO 257
  IF ~~ THEN REPLY #85820 /* ~I would never surrender the gifts you've been given. But the choice is yours.~ */ GOTO 259
END

IF ~~ THEN BEGIN 254 // from: 251.0 252.0
  SAY #85736 /* ~This may be the last chance I have to walk in the sun again.~ [OH85736] */
  IF ~  Gender(Player1,MALE)
~ THEN REPLY #85821 /* ~I would not deny you that.~ */ GOTO 257
  IF ~  Gender(Player1,FEMALE)
OR(2)
Global("HexxatRomanceActive","GLOBAL",1)
Global("HexxatRomanceActive","GLOBAL",2)
~ THEN REPLY #85822 /* ~I cannot deny you that—or anything, for that matter.~ */ GOTO 257
  IF ~~ THEN REPLY #85823 /* ~How long will you walk there if L finds out you betrayed him?~ */ GOTO 255
  IF ~~ THEN REPLY #85824 /* ~The sun is overrated. You'd be a fool to give up everything being a vampire offers.~ */ GOTO 256
END

IF ~~ THEN BEGIN 255 // from: 254.2 256.1
  SAY #85737 /* ~A very good point.~ [OH85737] */
  IF ~~ THEN DO ~ActionOverride("ohhkork",Enemy())
~ EXIT
END

IF ~~ THEN BEGIN 256 // from: 254.3
  SAY #85738 /* ~It offers nothing to compare to the sun on my face.~ [OH85738] */
  IF ~~ THEN REPLY #85825 /* ~I've said my piece. The choice is yours.~ */ GOTO 257
  IF ~~ THEN REPLY #85826 /* ~The choice is yours. But remember, you made a deal with L.~ */ GOTO 255
  IF ~~ THEN REPLY #85827 /* ~I'll not let this creature steal your power away from you.~ */ EXTERN ~OHHKORK~ 16
END

IF ~~ THEN BEGIN 257 // from: 253.0 253.1 254.0 254.1 256.0 259.0
  SAY #85739 /* ~All right, Korkorran. You've got a deal. Make me human again, and we'll leave you in peace.~ [OH85739] */
  IF ~~ THEN EXTERN ~OHHKORK~ 17
END

IF ~~ THEN BEGIN 258 // from:
  SAY #85740 /* ~They don't need to know.~ [OH85740] */
  IF ~~ THEN DO ~ActionOverride("ohhkork",Enemy())
~ EXIT
END

IF ~~ THEN BEGIN 259 // from: 253.2
  SAY #85741 /* ~What you call gifts come with a price beyond measure.~ [OH85741] */
  IF ~~ THEN GOTO 257
END

IF ~~ THEN BEGIN 260 // from:
  SAY #85769 /* ~I think he will be, Viconia.~ [OH85769] */
  IF ~~ THEN GOTO 261
END

IF ~~ THEN BEGIN 261 // from: 260.0
  SAY #85742 /* ~I think my employer will be very pleased indeed.~ [OH85742] */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 262 // from:
  SAY #85859 /* ~I have always done well for you, L. Now you must do the same for me.~ [OH85859] */
  IF ~~ THEN DO ~SetGlobal("OHH_korkfalls","OH7300",2)
~ EXTERN ~OHHKORK~ 47
END

IF ~~ THEN BEGIN 263 // from:
  SAY #85860 /* ~I'll be waiting.~ [OH85860] */
  IF ~~ THEN DO ~EraseJournalEntry(86500)
AddJournalEntry(103140,QUEST_DONE)
~ EXIT
  IF ~  Global("ohh_kork_offered_mortality","global",1)
~ THEN DO ~AddJournalEntry(86504,INFO)
EraseJournalEntry(86500)
AddJournalEntry(86506,QUEST_DONE)
~ EXIT
END

IF ~~ THEN BEGIN 264 // from:
  SAY #86160 /* ~I did as L bid. Is he ready to fulfill his end of the bargain?~ [OH86160] */
  IF ~~ THEN EXTERN ~OHHCAB25~ 34
END

IF ~~ THEN BEGIN 265 // from:
  SAY #86161 /* ~You underestimate them, Cabrina. They've saved my skin more than once.~ [OH86161] */
  IF ~~ THEN EXTERN ~OHHCAB25~ 36
END

IF ~~ THEN BEGIN 266 // from:
  SAY #86166 /* ~Good morning, Larloch.~ [OH86166] */
  IF ~~ THEN EXTERN ~OHHKORK~ 50
END

IF ~~ THEN BEGIN 267 // from:
  SAY #86172 /* ~That's not Korkorran.~ [OH86172] */
  IF ~~ THEN EXTERN ~OHHKORK~ 49
  IF ~  IfValidForPartyDialogue("edwin")
~ THEN EXTERN ~EDWIN25J~ 17
END

IF ~~ THEN BEGIN 268 // from: 270.3
  SAY #86177 /* ~You go, <CHARNAME>. I'll rejoin you presently.~ [OH86177] */
  IF ~~ THEN REPLY #86178 /* ~You're lying. This is the last time I'll see you, isn't it?~ */ GOTO 269
  IF ~~ THEN REPLY #86179 /* ~No, no. We started this together, I will see it end.~ */ EXTERN ~OHHKORK~ 51
END

IF ~~ THEN BEGIN 269 // from: 268.0
  SAY #86783 /* ~Farewell, <CHARNAME>.~ [OH86783] */
  IF ~~ THEN REPLY #86784 /* ~Goodbye, Hexxat.~ */ DO ~SetGlobal("OHH_cabkorkleave","GLOBAL",1)
LeaveParty()
EscapeAreaDestroy(4)
~ EXIT
END

IF ~~ THEN BEGIN 270 // from:
  SAY #86180 /* ~It doesn't matter.~ [OH86180] */
  IF ~~ THEN REPLY #86181 /* ~We took care of your lich problem for you.~ */ EXTERN ~OHHKORK~ 51
  IF ~~ THEN REPLY #86182 /* ~I'm not sure what's going on here, but can we please get it over with?~ */ EXTERN ~OHHKORK~ 53
  IF ~~ THEN REPLY #86183 /* ~After this morning, she's done with you.~ */ EXTERN ~OHHKORK~ 52
  IF ~~ THEN REPLY #86184 /* ~None of this matters. I'm finished with this. Hexxat, are you with me?~ */ GOTO 268
END

IF ~~ THEN BEGIN 271 // from:
  SAY #86192 /* ~Can you truly do this, Larloch?~ [OH86192] */
  IF ~~ THEN EXTERN ~OHHKORK~ 56
END

IF ~~ THEN BEGIN 272 // from:
  SAY #86193 /* ~I'll leave when the scales have been balanced. You go, <CHARNAME>. I'll catch up to you.~ [OH86193] */
  IF ~~ THEN REPLY #86297 /* ~Do it quickly, all right?~ */ DO ~SetGlobal("OHH_cabkorkleave","GLOBAL",1)
LeaveParty()
EscapeAreaDestroy(4)
~ EXIT
  IF ~~ THEN REPLY #86298 /* ~I'm not leaving you alone to face this lich.~ */ EXTERN ~OHHKORK~ 56
END

IF ~~ THEN BEGIN 273 // from:
  SAY #86194 /* ~Would you truly see me continue living this half-life, <CHARNAME>?~ [OH86194] */
  IF ~~ THEN REPLY #86303 /* ~I would see you happy, nothing more.~ */ GOTO 275
  IF ~  OR(2)
Global("HexxatRomanceActive","GLOBAL",1)
Global("HexxatRomanceActive","GLOBAL",2)
~ THEN REPLY #86304 /* ~Whatever life you have, I'd see you live it beside me.~ */ EXTERN ~OHHKORK~ 56
  IF ~~ THEN REPLY #86305 /* ~Half-life? You're a vampire. I wish I could live as you do, wield the power you wield, see the things you see.~ */ GOTO 274
END

IF ~~ THEN BEGIN 274 // from: 273.2
  SAY #86195 /* ~You ignore the things I've lost. I can only stand here now shrouded in a rotted cloak that reeks of death. I cannot look upon the sun.~ [OH86195] */
  IF ~~ THEN REPLY #86306 /* ~I understand. If you can reclaim that which you've lost, you must take the opportunity.~ */ EXTERN ~OHHKORK~ 56
  IF ~~ THEN REPLY #86307 /* ~Why would you want to? It's a bright light in the sky. Bo-ring.~ */ GOTO 276
  IF ~~ THEN REPLY #86308 /* ~A small price to pay for what you have gained.~ */ GOTO 278
END

IF ~~ THEN BEGIN 275 // from: 273.0
  SAY #86196 /* ~Then support me in this. I'll never find happiness in this corpse's shell.~ [OH86196] */
  IF ~~ THEN EXTERN ~OHHKORK~ 56
END

IF ~~ THEN BEGIN 276 // from: 274.1
  SAY #86197 /* ~Support me in this, <CHARNAME>. I can never be happy trapped in this corpse's flesh.~ [OH86197] */
  IF ~~ THEN EXTERN ~OHHKORK~ 56
END

IF ~~ THEN BEGIN 277 // from:
  SAY #86198 /* ~"After a fashion"?~ [OH86198] */
  IF ~~ THEN EXTERN ~OHHKORK~ 56
END

IF ~~ THEN BEGIN 278 // from: 274.2
  SAY #86199 /* ~The cost is not for you to judge, <CHARNAME>. Let's get this over with, Larloch.~ [OH86199] */
  IF ~~ THEN EXTERN ~OHHKORK~ 56
END

IF ~~ THEN BEGIN 279 // from:
  SAY #86200 /* ~You go, <CHARNAME>. I must see this through.~ [OH86200] */
  IF ~~ THEN REPLY #86309 /* ~If that is your wish, I'll honor it, but you can't expect me to stand here and watch you die. Goodbye, Hexxat.~ */ DO ~SetGlobal("OHH_cabkorkleave","GLOBAL",1)
LeaveParty()
EscapeAreaDestroy(4)
~ EXIT
  IF ~~ THEN REPLY #86310 /* ~I'll not let you see it through alone.~ */ GOTO 282
END

IF ~~ THEN BEGIN 280 // from: 284.1
  SAY #86201 /* ~It's tempting. But no. You carry enough already—I'll not burden you with my darkness.~ [OH86201] */
  IF ~~ THEN EXTERN ~OHHKORK~ 58
END

IF ~~ THEN BEGIN 281 // from: 283.0 284.3 291.0 293.0 296.0 298.0 298.1 298.2 299.0
  SAY #86202 /* ~I cannot give you what you desire, <CHARNAME>. If I made it seem otherwise—well, I'm good at making it seem otherwise. But I'm done using you.~ [OH86202] */
  IF ~~ THEN EXTERN ~OHHKORK~ 59
END

IF ~~ THEN BEGIN 282 // from: 279.1
  SAY #86203 /* ~I do not want to carry on like this.~ [OH86203] */
  IF ~  Gender(Player1,MALE)
~ THEN REPLY #86315 /* ~I do not want to lose you. ~ */ GOTO 296
  IF ~  Gender(Player1,FEMALE)
~ THEN REPLY #86315 /* ~I do not want to lose you. ~ */ GOTO 297
  IF ~  !Global("HexxatRomanceActive","GLOBAL",2)
~ THEN REPLY #86316 /* ~Has our time together truly been so awful?~ */ GOTO 283
  IF ~  Global("HexxatRomanceActive","GLOBAL",2)
~ THEN REPLY #86316 /* ~Has our time together truly been so awful?~ */ GOTO 284
  IF ~  CheckStatLT(Player1,14,CHR)
~ THEN REPLY #86317 /* ~Carry on like what? A supremely powerful being in a world of prey? Surely there are worse positions to be in. Surely dead, truly and finally dead, is one of them.~ */ GOTO 297
  IF ~  CheckStatGT(Player1,13,CHR)
~ THEN REPLY #86317 /* ~Carry on like what? A supremely powerful being in a world of prey? Surely there are worse positions to be in. Surely dead, truly and finally dead, is one of them.~ */ GOTO 303
END

IF ~~ THEN BEGIN 283 // from: 282.2
  SAY #86204 /* ~Our time together has been naught but chaos, bloodshed, and death.~ [OH86204] */
  IF ~~ THEN REPLY #86318 /* ~It was more than that—to me, at least.~ */ GOTO 281
  IF ~~ THEN REPLY #86319 /* ~Exactly. Things can only get better from here.~ */ GOTO 285
  IF ~  !IfValidForPartyDialogue("dorn")
~ THEN REPLY #86320 /* ~Yes. It's been glorious!~ */ GOTO 286
  IF ~  IfValidForPartyDialogue("dorn")
~ THEN REPLY #86320 /* ~Yes. It's been glorious!~ */ EXTERN ~DORN25J~ 222
END

IF ~~ THEN BEGIN 284 // from: 282.3
  SAY #86205 /* ~You've made the unbearable tolerable, <CHARNAME>.~ [OH86205] */
  IF ~~ THEN REPLY #86321 /* ~But you can bear no more. I understand. I wish I didn't, but I do.~ */ GOTO 310
  IF ~  False()
~ THEN REPLY #86322 /* ~I'll keep doing it too, if you'll let me.~ */ GOTO 280
  IF ~  
~ THEN REPLY #86322 /* ~I'll keep doing it too, if you'll let me.~ */ GOTO 304
  IF ~~ THEN REPLY #86323 /* ~And abandonment is my reward.~ */ GOTO 281
END

IF ~~ THEN BEGIN 285 // from: 283.1
  SAY #86206 /* ~Perhaps you are right, <CHARNAME>.~ [OH86206] */
  IF ~~ THEN GOTO 304
END

IF ~~ THEN BEGIN 286 // from: 283.2
  SAY #86207 /* ~Glorious? No. I did what I had to to survive. But everything I knew before Dragomir's Tomb is gone. Everything I built has crumbled to dust. What have I left to live for?~ [OH86207] */
  IF ~~ THEN REPLY #86324 /* ~If you have to ask the question, you already know the answer.~ */ EXTERN ~OHHKORK~ 59
  IF ~~ THEN REPLY #86325 /* ~You really need to ask that question?~ */ GOTO 287
  IF ~~ THEN REPLY #86326 /* ~Live for me. Give me the vampire's gift, and together we shall reign over the night.~ */ GOTO 299
END

IF ~~ THEN BEGIN 287 // from: 286.1 308.1
  SAY #86208 /* ~In truth, I do not. In my heart, I know the answer.~ [OH86208] */
  IF ~~ THEN EXTERN ~OHHKORK~ 58
END

IF ~~ THEN BEGIN 288 // from: 296.1
  SAY #86209 /* ~Heh. I'll see you the next time you close your eyes, <CHARNAME>.~ [OH86209] */
  IF ~~ THEN EXTERN ~OHHKORK~ 59
END

IF ~~ THEN BEGIN 289 // from: 296.2
  SAY #86210 /* ~Too far, <CHARNAME>.~ [OH86210] */
  IF ~~ THEN REPLY #86327 /* ~Forgive me, Hexxat. In my fear, I spoke without thinking.~ */ GOTO 290
  IF ~  !IfValidForPartyDialogue("neera")
~ THEN REPLY #86328 /* ~And what will you do about it? Kill me? Go ahead, what do I care?~ */ GOTO 291
  IF ~  IfValidForPartyDialogue("neera")
~ THEN REPLY #86328 /* ~And what will you do about it? Kill me? Go ahead, what do I care?~ */ EXTERN ~NEERA25J~ 24
END

IF ~~ THEN BEGIN 290 // from: 289.0 300.0
  SAY #86211 /* ~Forget it, <CHARNAME>. And forget me while you're about it.~ [OH86211] */
  IF ~~ THEN EXTERN ~OHHKORK~ 58
END

IF ~~ THEN BEGIN 291 // from: 289.1 299.1
  SAY #86212 /* ~Damn it, <CHARNAME>! I don't want it to end like this...~ [OH86212] */
  IF ~~ THEN REPLY #86329 /* ~It doesn't need to end at all. That's a choice you made, Hexxat. You alone, with no consideration for how it would affect those of us who care for you.~ */ GOTO 281
  IF ~~ THEN REPLY #86330 /* ~I don't want it to end at all—but that decision apparently isn't mine to make, so have at you!~ */ GOTO 292
END

IF ~~ THEN BEGIN 292 // from: 291.1
  SAY #86237 /* ~We'll die together, then.~ [OH86237] */
  IF ~~ THEN DO ~SetGlobal("OHH_cabkorkleave","GLOBAL",1)
LeaveParty()
Enemy()
~ EXIT
END

IF ~~ THEN BEGIN 293 // from: 297.0 297.2
  SAY #86238 /* ~I'm sorry.~ [OH86238] */
  IF ~~ THEN GOTO 281
END

IF ~~ THEN BEGIN 294 // from:
  SAY #86239 /* ~I thought I had, but now I'm not so certain.~ [OH86239] */
  IF ~~ THEN GOTO 307
END

IF ~~ THEN BEGIN 295 // from:
  SAY #86240 /* ~You'll not allow it? I don't answer to you, <CHARNAME>.~ [OH86240] */
  IF ~~ THEN EXTERN ~OHHKORK~ 59
END

IF ~~ THEN BEGIN 296 // from: 282.0
  SAY #86241 /* ~You can't lose what you never had.~ [OH86241] */
  IF ~~ THEN REPLY #86331 /* ~We could have been something, Hexxat.~ */ GOTO 281
  IF ~~ THEN REPLY #86332 /* ~I can dream, Hexxat. And I have. Repeatedly.~ */ GOTO 288
  IF ~~ THEN REPLY #86333 /* ~You owe me, Hexxat.~ */ GOTO 289
END

IF ~~ THEN BEGIN 297 // from: 282.1 282.4
  SAY #86242 /* ~I see no way to avoid it.~ [OH86242] */
  IF ~  CheckStatLT(Player1,14,CHR)
!Global("HexxatRomanceActive","GLOBAL",2)
~ THEN REPLY #86334 /* ~You embrace death when you should embrace me. If that is truly your wish, I'll not stand in your way.~ */ GOTO 293
  IF ~  OR(2)
CheckStatGT(Player1,13,CHR)
Global("HexxatRomanceActive","GLOBAL",2)
~ THEN REPLY #86334 /* ~You embrace death when you should embrace me. If that is truly your wish, I'll not stand in your way.~ */ EXTERN ~OHHKORK~ 60
  IF ~  CheckStatLT(Player1,14,CHR)
!Global("HexxatRomanceActive","GLOBAL",2)
~ THEN REPLY #86335 /* ~Look harder, damn it!~ */ GOTO 293
  IF ~  OR(2)
CheckStatGT(Player1,13,CHR)
Global("HexxatRomanceActive","GLOBAL",2)
~ THEN REPLY #86335 /* ~Look harder, damn it!~ */ GOTO 304
  IF ~~ THEN REPLY #86336 /* ~I do. Take me as Dragomir did you—make me a vampire. We can share the night together, for all eternity.~ */ GOTO 299
END

IF ~~ THEN BEGIN 298 // from: 304.2 307.2
  SAY #86243 /* ~You would give up the sun to be with me always.~ [OH86243] */
  IF ~~ THEN REPLY #86337 /* ~Gladly.~ */ GOTO 281
  IF ~~ THEN REPLY #86338 /* ~There isn't much I wouldn't give up to be with you.~ */ GOTO 281
  IF ~~ THEN REPLY #86339 /* ~No great loss.~ */ GOTO 281
END

IF ~~ THEN BEGIN 299 // from: 286.2 297.4 303.2 308.2
  SAY #86244 /* ~If you knew what you ask, you would never ask it of me. I'd see you dead before I cursed you to an eternity of darkness.~ [OH86244] */
  IF ~~ THEN REPLY #86340 /* ~I'd die before I gave you up.~ */ GOTO 281
  IF ~~ THEN REPLY #86341 /* ~So be it. Kill me, then.~ */ GOTO 291
  IF ~~ THEN REPLY #86342 /* ~Give me the gift, Hexxat. I'll not ask again.~ */ EXTERN ~OHHCAB25~ 39
END

IF ~~ THEN BEGIN 300 // from:
  SAY #86245 /* ~I'll honor your life, or gift you death. But I'll never make a vampire of you.~ [OH86245] */
  IF ~~ THEN REPLY #86343 /* ~Forgive me, Hexxat. I lost myself for a moment. ~ */ GOTO 290
  IF ~~ THEN REPLY #86344 /* ~Then be made human and die. What do I care?~ */ GOTO 310
  IF ~~ THEN REPLY #86345 /* ~Then you're no longer of any use to me.~ */ GOTO 301
END

IF ~~ THEN BEGIN 301 // from: 300.2
  SAY #86246 /* ~Was that all I ever was to you, <CHARNAME>? A means to an end? So be it, then. I'll give you an end, though not the one you wanted.~ [OH86246] */
  IF ~~ THEN DO ~SetGlobal("OHH_cabkorkleave","GLOBAL",1)
LeaveParty()
Enemy()
~ EXIT
END

IF ~~ THEN BEGIN 302 // from: 304.0 307.0
  SAY #86247 /* ~You promise me, <CHARNAME>?~ [OH86247] */
  IF ~~ THEN REPLY #86346 /* ~I promise.~ */ GOTO 306
END

IF ~~ THEN BEGIN 303 // from: 282.5
  SAY #86248 /* ~What you say isn't without merit, <CHARNAME>. This state of undeath offers many advantages—but the cost is higher than you realize.~ [OH86248] */
  IF ~~ THEN REPLY #86347 /* ~You're a survivor, Hexxat. No cost is too high if it means you see another day—or night, as the case may be.~ */ GOTO 308
  IF ~~ THEN REPLY #86348 /* ~All Larloch offers you is death—that option will always be there, and once chosen, there's no coming back.~ */ GOTO 304
  IF ~~ THEN REPLY #86349 /* ~Then help me understand. Make me a vampire. We can stalk the night together.~ */ GOTO 299
END

IF ~~ THEN BEGIN 304 // from: 284.2 285.0 297.3 303.1
  SAY #86249 /* ~You've nearly convinced me. We'll go forward together as we have—me as I am, you as you are—on one condition. If, one day, I should ask you to end my existence, you must do so with neither hesitation nor regret.~ [OH86249] */
  IF ~~ THEN REPLY #86350 /* ~I can do that.~ */ GOTO 302
  IF ~~ THEN REPLY #86351 /* ~I can't do that. I won't.~ */ GOTO 305
  IF ~~ THEN REPLY #86352 /* ~I will, but I've a condition of my own. To ensure that I'm there to end your life at the time of your choosing, I must become as you are. You must give me the vampire's gift.~ */ GOTO 298
END

IF ~~ THEN BEGIN 305 // from: 304.1 307.1
  SAY #86250 /* ~You must, <CHARNAME>. Promise me.~ [OH86250] */
  IF ~~ THEN REPLY #86353 /* ~Very well. I promise to see you dead, if and when you wish it so.~ */ GOTO 306
  IF ~~ THEN REPLY #86354 /* ~I thought there was nothing I would deny you, Hexxat. You've proven me wrong by asking this.~ */ GOTO 309
  IF ~  CheckStatLT(Player1,16,CHR)
~ THEN REPLY #86355 /* ~I'll make no such promise. You have always been a survivor. You will not stop now. You don't know how.~ */ GOTO 312
  IF ~  CheckStatGT(Player1,15,CHR)
~ THEN REPLY #86355 /* ~I'll make no such promise. You have always been a survivor. You will not stop now. You don't know how.~ */ GOTO 311
END

IF ~~ THEN BEGIN 306 // from: 302.0 305.0 311.0
  SAY #86251 /* ~I believe our business is concluded, Larloch.~ [OH86251] */
  IF ~~ THEN EXTERN ~OHHKORK~ 61
END

IF ~~ THEN BEGIN 307 // from: 294.0
  SAY #86252 /* ~You've nearly convinced me, <CHARNAME>. We'll go forward together—on one condition. If, one day, I should ask you to end my existence, you must do so with neither hesitation nor regret.~ [OH86252] */
  IF ~~ THEN REPLY #86356 /* ~I can do that.~ */ GOTO 302
  IF ~~ THEN REPLY #86357 /* ~I can't do that.~ */ GOTO 305
  IF ~~ THEN REPLY #86358 /* ~I will, but I've a condition of my own. To ensure that I'm there to end your life at the time of your choosing, I must become as you are. You must give me the vampire's gift.~ */ GOTO 298
END

IF ~~ THEN BEGIN 308 // from: 303.0
  SAY #86253 /* ~I have spent more than two centuries surviving, and what has that gained me? Everything I knew before Dragomir's Tomb is gone. Everything I built has crumbled to dust. What have I left to live for?~ [OH86253] */
  IF ~~ THEN REPLY #86359 /* ~If you have to ask the question, you already know the answer.~ */ EXTERN ~OHHKORK~ 59
  IF ~~ THEN REPLY #86360 /* ~You really need to ask that question?~ */ GOTO 287
  IF ~~ THEN REPLY #86361 /* ~Live for me. Give me the vampire's gift, and together we shall reign over the night.~ */ GOTO 299
END

IF ~~ THEN BEGIN 309 // from: 305.1
  SAY #86254 /* ~Then let me end this now.~ [OH86254] */
  IF ~~ THEN GOTO 310
END

IF ~~ THEN BEGIN 310 // from: 284.0 300.1 309.0 312.0
  SAY #86255 /* ~Give me what I've lost, Larloch. I'd see this end.~ [OH86255] */
  IF ~~ THEN EXTERN ~OHHKORK~ 62
END

IF ~~ THEN BEGIN 311 // from: 305.3
  SAY #86265 /* ~You know me too well, <CHARNAME>.~ [OH86265] */
  IF ~~ THEN GOTO 306
END

IF ~~ THEN BEGIN 312 // from: 305.2
  SAY #86266 /* ~I learn new things quickly. And I've given this much thought.~ [OH86266] */
  IF ~~ THEN GOTO 310
END

IF ~~ THEN BEGIN 313 // from:
  SAY #102320 /* ~A restored heart and all is mended. What I would do...~ */
  IF ~True()~ THEN EXTERN ~HGNYA01~ 30
  IF ~IsValidForPartyDialog("Minsc")~ THEN EXTERN ~MINSC25J~ 7
  IF ~IsValidForPartyDialog("Valygar")~ THEN EXTERN ~VALYG25J~ 18
  IF ~IsValidForPartyDialog("Cernd")~ THEN EXTERN ~CERND25J~ 7
  IF ~IsValidForPartyDialog("HaerDalis")~ THEN EXTERN ~HAERD25J~ 13
END

IF ~~ THEN BEGIN 314 // from:
  SAY #102320 /* ~A restored heart and all is mended. What I would do...~ */
  IF ~True()~ THEN EXTERN ~HGNYA01~ 30
  IF ~IsValidForPartyDialog("Minsc")~ THEN EXTERN ~MINSC25J~ 7
  IF ~IsValidForPartyDialog("Valygar")~ THEN EXTERN ~VALYG25J~ 18
  IF ~IsValidForPartyDialog("Cernd")~ THEN EXTERN ~CERND25J~ 7
  IF ~IsValidForPartyDialog("HaerDalis")~ THEN EXTERN ~HAERD25J~ 13
END

IF ~~ THEN BEGIN 315 // from:
  SAY #102320 /* ~A restored heart and all is mended. What I would do...~ */
  IF ~True()~ THEN EXTERN ~HGNYA01~ 30
  IF ~IsValidForPartyDialog("Minsc")~ THEN EXTERN ~MINSC25J~ 7
  IF ~IsValidForPartyDialog("Valygar")~ THEN EXTERN ~VALYG25J~ 18
  IF ~IsValidForPartyDialog("Cernd")~ THEN EXTERN ~CERND25J~ 7
  IF ~IsValidForPartyDialog("HaerDalis")~ THEN EXTERN ~HAERD25J~ 13
END

IF ~~ THEN BEGIN 316 // from:
  SAY #102320 /* ~A restored heart and all is mended. What I would do...~ */
  IF ~True()~ THEN EXTERN ~HGNYA01~ 30
  IF ~IsValidForPartyDialog("Minsc")~ THEN EXTERN ~MINSC25J~ 7
  IF ~IsValidForPartyDialog("Valygar")~ THEN EXTERN ~VALYG25J~ 18
  IF ~IsValidForPartyDialog("Cernd")~ THEN EXTERN ~CERND25J~ 7
  IF ~IsValidForPartyDialog("HaerDalis")~ THEN EXTERN ~HAERD25J~ 13
END
