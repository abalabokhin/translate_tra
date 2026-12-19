// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : NEERA25J.DLG
// source   : data/25Dialog.bif
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~NEERA25J~

IF ~~ THEN BEGIN 0 // from:
  SAY #83024 /* ~You're advising another not to dwell upon what she's lost? Seriously?~ [OH83024] */
  IF ~~ THEN EXTERN ~RASAA25J~ 111
END

IF ~  AreaCheck("OH4230")
Global("OHR_FINALE","GLOBAL",17)
~ THEN BEGIN 1 // from:
  SAY #83157 /* ~The rumbling's getting louder. This is not good. It is the exact opposite of good, in fact. This is very, very, very, very, very, very bad...~ [OH83157] */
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
END

IF ~  AreaCheck("OH4220")
Global("OHR_FINALE","GLOBAL",24)
~ THEN BEGIN 2 // from:
  SAY #83249 /* ~Is that it? Is it over? Please tell me that's it and it's over.~ [OH83249] */
  IF ~  StateCheck("OHRDWS01",STATE_REALLY_DEAD)
~ THEN EXTERN ~OHRDWS02~ 6
  IF ~  !StateCheck("OHRDWS01",STATE_REALLY_DEAD)
~ THEN EXTERN ~OHRDWS01~ 11
  IF ~  IfValidForPartyDialogue("HAERDALIS")
~ THEN EXTERN ~HAERD25J~ 17
  IF ~  IfValidForPartyDialogue("DORN")
~ THEN EXTERN ~DORN25J~ 1
  IF ~  IfValidForPartyDialogue("JAHEIRA")
~ THEN EXTERN ~JAHEI25J~ 48
END

IF ~~ THEN BEGIN 3 // from:
  SAY #83274 /* ~No. Just—NO.~ [OH83274] */
  IF ~~ THEN EXTERN ~RASAA25J~ 157
END

IF ~~ THEN BEGIN 4 // from:
  SAY #82999 /* ~Ew. Ew ew ew ew ew. I mean, just EWWWW!~ [OH82999] */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 5 // from:
  SAY #82377 /* ~No idea!~ [OH82377] */
  IF ~~ THEN EXTERN ~OHRMEEMS~ 52
END

IF ~~ THEN BEGIN 6 // from:
  SAY #89682 /* ~Hehehe, I bet those solars are HOT. Get it? Solar? Heat? Eh? Eh?~ [OH89682] */
  IF ~~ THEN REPLY #89692 /* ~I'm going to pretend I didn't hear that. And wish I didn't need to.~ */ EXTERN ~DORN25J~ 87
END

IF ~~ THEN BEGIN 7 // from:
  SAY #92255 /* ~Seriously? You're saying someone ELSE took to slaughter too eagerly? YOU'RE saying someone else took to slaughter too eagerly.~ [OH92255] */
  IF ~~ THEN EXTERN ~DORN25J~ 122
END

IF ~  Global("OHD_homeagain","OH5400",1)
~ THEN BEGIN 8 // from:
  SAY #92222 /* ~We made it! I think we made it. We made it, right? I'm not just dreaming this as I lay bleeding to death in some higher realm, am I?~ [OH92222] */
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
  IF ~  IfValidForPartyDialogue("hexxat")
~ THEN EXTERN ~HEXXA25J~ 13
  IF ~  IfValidForPartyDialogue("haerdalis")
~ THEN EXTERN ~HAERD25J~ 18
  IF ~  IfValidForPartyDialogue("viconia")
~ THEN EXTERN ~VICON25J~ 48
END

IF ~~ THEN BEGIN 9 // from:
  SAY #92188 /* ~We're going to FIGHT those things? SERIOUSLY?~ */
  IF ~~ THEN EXTERN ~OHDDIXTH~ 0
END

IF ~~ THEN BEGIN 10 // from:
  SAY #92116 /* ~We're gonna FIGHT those things? SERIOUSLY?~ [OH92116] */
  IF ~~ THEN EXTERN ~OHDDIXTH~ 6
END

IF ~~ THEN BEGIN 11 // from:
  SAY #85257 /* ~I don't know if I really want to hear more of that list...~ [OH85257] */
  IF ~~ THEN EXTERN ~HEXXA25J~ 141
END

IF ~  Global("OHH_arrival","OH7300",1)
~ THEN BEGIN 12 // from:
  SAY #85376 /* ~All right. I've now seen enough of these places to officially want to be cremated when I die.~ [OH85376] */
  IF ~~ THEN EXTERN ~HEXXA25J~ 178
  IF ~  IfValidForPartyDialogue("korgan")
~ THEN EXTERN ~KORGA25J~ 28
END

IF ~~ THEN BEGIN 13 // from:
  SAY #83578 /* ~Is it gold? I hope it's gold.~ */
  IF ~~ THEN EXTERN ~KORGA25J~ 29
END

IF ~~ THEN BEGIN 14 // from:
  SAY #85380 /* ~Yeah!~ [OH85380] */
  IF ~~ THEN EXTERN ~HEXXA25J~ 178
END

IF ~  Global("OHH_culak","OH7300",1)
~ THEN BEGIN 15 // from:
  SAY #85561 /* ~Is it just me, or is that a lot of webs? Even for a tomb, that seems a bit much.~ [OH85561] */
  IF ~~ THEN EXTERN ~OHHCULAK~ 0
  IF ~  IfValidForPartyDialogue("viconia")
~ THEN EXTERN ~VICON25J~ 51
END

IF ~~ THEN BEGIN 16 // from:
  SAY #85673 /* ~That's not the first word that springs to my mind...~ */
  IF ~~ THEN EXIT
END

IF ~  Dead("OHHDECOY")
AreaCheck("OH7300")
!Global("OHH_decoydead","OH7300",2)
~ THEN BEGIN 17 // from:
  SAY #85652 /* ~All right. We came to destroy the lich, the lich is about as destroyed as it can get, we're leaving now. Right?~ [OH85652] */
  IF ~~ THEN DO ~SetGlobal("OHH_decoydead","OH7300",2)
~ EXIT
  IF ~  IsValidForPartyDialogue("HEXXAT")
~ THEN EXTERN ~HEXXA25J~ 223
END

IF ~~ THEN BEGIN 18 // from:
  SAY #85653 /* ~No. No, it was hard. It was just exactly hard enough. And now we leave.~ [OH85653] */
  IF ~~ THEN EXTERN ~HEXXA25J~ 226
END

IF ~~ THEN BEGIN 19 // from:
  SAY #85654 /* ~You don't even know what a safe side is, do you? Do you? You don't, just admit it!~ */
  IF ~~ THEN EXIT
END

IF ~  False()
Dead("OHHDECOY")
AreaCheck("OH7300")
!Global("OHH_decoydead","OH7300",2)
~ THEN BEGIN 20 // from:
  SAY #85675 /* ~Are dead liches supposed to do that?~ */
  IF ~~ THEN DO ~SetGlobal("OHH_decoydead","OH7300",2)
~ EXIT
  IF ~  IfValidForPartyDialogue("hexxat")
~ THEN EXTERN ~HEXXA25J~ 226
  IF ~  IfValidForPartyDialogue("aerie")
~ THEN EXTERN ~AERIE25J~ 38
END

IF ~~ THEN BEGIN 21 // from:
  SAY #86672 /* ~I don't like where this is headed.~ [OH86672] */
  IF ~~ THEN EXTERN ~HEXXA25J~ 233
END

IF ~~ THEN BEGIN 22 // from:
  SAY #86673 /* ~Definitely don't like where this is headed.~ [OH86673] */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 23 // from:
  SAY #85858 /* ~Ahh! What is that—that voice? Is it a voice? It's in my head!~ */
  IF ~~ THEN EXTERN ~HEXXA25J~ 262
END

IF ~~ THEN BEGIN 24 // from:
  SAY #86279 /* ~Uh, don't listen to them. This is obviously an emotional time, and I don't think we should—~ [OH86279] */
  IF ~~ THEN EXTERN ~HEXXA25J~ 291
END

IF ~  Global("OHH_hexxatdeadcomments","GLOBAL",1)
~ THEN BEGIN 25 // from:
  SAY #86290 /* ~Hexxat was a nice person, as vampires go. I don't really know what to say... I'm sorry for your loss, <CHARNAME>.~ */
  IF ~~ THEN DO ~SetGlobal("OHH_hexxatdeadcomments","GLOBAL",2)
~ EXIT
  IF ~  IfValidForPartyDialogue("dorn")
~ THEN EXTERN ~DORN25J~ 223
  IF ~  IfValidForPartyDialogue("rasaad")
~ THEN EXTERN ~RASAA25J~ 245
END

IF ~  Global("OHN_TOB_PLOT","GLOBAL",1)
AreaCheck("oh6400")
~ THEN BEGIN 26 // from:
  SAY #89823 /* ~This is the spot. All right, I'll cast reckless dweomer, we'll rest, and then we'll see who comes along. I have reckless dweomer memorized, don't I? If I don't, I guess we'll just have to take a couple naps.~ [OH89823] */
  IF ~~ THEN DO ~SetGlobal("OHN_TOB_PLOT","GLOBAL",2)
~ EXIT
END

IF ~  Global("OHN_TOB_PLOT","GLOBAL",3)
~ THEN BEGIN 27 // from:
  SAY #89824 /* ~That should do it. Let's set up camp—but remember, the Red Wizards could show up at any moment.~ [OH89824] */
  IF ~~ THEN DO ~AddJournalEntry(96069,QUEST)
SetGlobal("OHN_TOB_PLOT","GLOBAL",4)
SetGlobalTimer("ohn_vicross_timer","locals",1800)
~ EXIT
END

IF ~~ THEN BEGIN 28 // from:
  SAY #89828 /* ~Y-you? You're Vicross?~ [OH89828] */
  IF ~~ THEN EXTERN ~OHNVICRO~ 1
END

IF ~~ THEN BEGIN 29 // from:
  SAY #89830 /* ~Someone more imperious, I guess. You know, "Seize the elf and kill her friends!"~ [OH89830] */
  IF ~~ THEN EXTERN ~OHNVICRO~ 2
END

IF ~~ THEN BEGIN 30 // from:
  SAY #89833 /* ~I am! But your servants always get it wrong.~ [OH89833] */
  IF ~~ THEN EXTERN ~OHNVICRO~ 3
END

IF ~~ THEN BEGIN 31 // from:
  SAY #89854 /* ~I don't understand. How can killing wild mages help you? Gods, why am I even talking to you?!~ [OH89854] */
  IF ~~ THEN DO ~StartCutSceneMode()
ClearAllActions()
FaceObject("ohnvicro")
ActionOverride("ohnvicro",FaceObject("neera"))
ActionOverride("cutspy2",DestroySelf())
SmallWait(5)
SetSequence(SEQ_CONJURE)
Wait(1)
SetSequence(SEQ_CAST)
SmallWait(4)
CreateVisualEffectObject("spfirepi",Myself)
PlaySound("eff_e06")
SmallWait(17)
StartDialogNoSet(Myself)
~ EXIT
END

IF ~  Global("ohn_vicross_plot","oh6400",1)
~ THEN BEGIN 32 // from:
  SAY #89855 /* ~Huh? My magic isn't working! How did you—?~ [OH89855] */
  IF ~~ THEN DO ~SetGlobal("ohn_vicross_plot","oh6400",2)
~ EXTERN ~OHNVICRO~ 7
END

IF ~  Global("OHN_TOB_PLOT","GLOBAL",6)
~ THEN BEGIN 33 // from:
  SAY #89861 /* ~Something happened! I can use my magic again... Hey! Vicross is trying to get away.~ [OH89861] */
  IF ~~ THEN DO ~SetGlobal("OHN_TOB_PLOT","GLOBAL",7)
StartCutSceneMode()
StartCutScene("ohncut13")
~ EXIT
END

IF ~~ THEN BEGIN 34 // from:
  SAY #89865 /* ~Oh, I don't know. Maybe it was your WILD SURGE that did it. Fraud! Coward! Killer of your own kind! Come on, <CHARNAME>! Let's get her!~ [OH89865] */
  IF ~~ THEN REPLY #89866 /* ~I swear we will, Neera, but we've found ourselves in the thick of yet another battle.~ */ EXTERN ~OHNVICRO~ 12
END

IF ~~ THEN BEGIN 35 // from:
  SAY #90186 /* ~You! You TRAITOR! You had me, my friends, and other innocent wild mages hunted and killed, while you just sat here in your grand estate, having wild surges in private, letting it all happen. I'll kill you for what you've done!~ [OH90186] */
  IF ~~ THEN EXTERN ~OHNVICRO~ 16
END

IF ~~ THEN BEGIN 36 // from:
  SAY #93774 /* ~I'll—wait, you what now?~ [OH93774] */
  IF ~~ THEN EXTERN ~OHNVICRO~ 17
END

IF ~~ THEN BEGIN 37 // from:
  SAY #90188 /* ~So... you surrender?~ [OH90188] */
  IF ~~ THEN EXTERN ~OHNVICRO~ 18
END

IF ~~ THEN BEGIN 38 // from:
  SAY #93639 /* ~Uh, pardon, then! You mentioned Vicross. Do you know her? We need to find her!~ [OH93639] */
  IF ~~ THEN EXTERN ~OHNSZASS~ 6
END

IF ~~ THEN BEGIN 39 // from:
  SAY #93641 /* ~I'm guessing it's not the basis for a lasting friendship?~ [OH93641] */
  IF ~~ THEN EXTERN ~OHNSZASS~ 7
END

IF ~~ THEN BEGIN 40 // from:
  SAY #93649 /* ~Yes, SO much better... Uh, sorry. Politeness. Right.~ [OH93649] */
  IF ~~ THEN EXTERN ~OHNSZASS~ 12
END

IF ~~ THEN BEGIN 41 // from:
  SAY #102319 /* ~Do we HAVE to kill her? I'm sorry, lady!~ */
  IF ~  True()
~ THEN EXTERN ~HGNYA01~ 30
  IF ~  IfValidForPartyDialogue("Minsc")
~ THEN EXTERN ~MINSC25J~ 7
  IF ~  IfValidForPartyDialogue("Valygar")
~ THEN EXTERN ~VALYG25J~ 18
  IF ~  IfValidForPartyDialogue("Cernd")
~ THEN EXTERN ~CERND25J~ 7
  IF ~  IfValidForPartyDialogue("HaerDalis")
~ THEN EXTERN ~HAERD25J~ 13
  IF ~  IfValidForPartyDialogue("hexxat")
~ THEN EXTERN ~HEXXA25J~ 314
END

IF ~~ THEN BEGIN 42 // from:
  SAY #102319 /* ~Do we HAVE to kill her? I'm sorry, lady!~ */
  IF ~  True()
~ THEN EXTERN ~HGNYA01~ 30
  IF ~  IfValidForPartyDialogue("Minsc")
~ THEN EXTERN ~MINSC25J~ 7
  IF ~  IfValidForPartyDialogue("Valygar")
~ THEN EXTERN ~VALYG25J~ 18
  IF ~  IfValidForPartyDialogue("Cernd")
~ THEN EXTERN ~CERND25J~ 7
  IF ~  IfValidForPartyDialogue("HaerDalis")
~ THEN EXTERN ~HAERD25J~ 13
  IF ~  IfValidForPartyDialogue("hexxat")
~ THEN EXTERN ~HEXXA25J~ 315
END

IF ~~ THEN BEGIN 43 // from:
  SAY #102319 /* ~Do we HAVE to kill her? I'm sorry, lady!~ */
  IF ~  True()
~ THEN EXTERN ~HGNYA01~ 30
  IF ~  IfValidForPartyDialogue("Minsc")
~ THEN EXTERN ~MINSC25J~ 7
  IF ~  IfValidForPartyDialogue("Valygar")
~ THEN EXTERN ~VALYG25J~ 18
  IF ~  IfValidForPartyDialogue("Cernd")
~ THEN EXTERN ~CERND25J~ 7
  IF ~  IfValidForPartyDialogue("HaerDalis")
~ THEN EXTERN ~HAERD25J~ 13
  IF ~  IfValidForPartyDialogue("hexxat")
~ THEN EXTERN ~HEXXA25J~ 316
END

IF ~~ THEN BEGIN 44 // from:
  SAY #102322 /* ~Seriously? SERIOUSLY?~ */
  IF ~  True()
~ THEN UNSOLVED_JOURNAL #73858 /* ~Destiny's next stop

According to Sarevok, the place I need to go next is the Tethyrian city of Saradush. I may not have much of a choice, either... this pocket plane isn't a simple portal that takes me where I want to go. It takes me where I need to be.~ */ EXIT
  IF ~  IfValidForPartyDialogue("Keldorn")
~ THEN UNSOLVED_JOURNAL #73858 /* ~Destiny's next stop

According to Sarevok, the place I need to go next is the Tethyrian city of Saradush. I may not have much of a choice, either... this pocket plane isn't a simple portal that takes me where I want to go. It takes me where I need to be.~ */ EXTERN ~KELDO25J~ 5
  IF ~  IfValidForPartyDialogue("HaerDalis")
~ THEN UNSOLVED_JOURNAL #73858 /* ~Destiny's next stop

According to Sarevok, the place I need to go next is the Tethyrian city of Saradush. I may not have much of a choice, either... this pocket plane isn't a simple portal that takes me where I want to go. It takes me where I need to be.~ */ EXTERN ~HAERD25J~ 6
  IF ~  IfValidForPartyDialogue("Jaheira")
~ THEN UNSOLVED_JOURNAL #73858 /* ~Destiny's next stop

According to Sarevok, the place I need to go next is the Tethyrian city of Saradush. I may not have much of a choice, either... this pocket plane isn't a simple portal that takes me where I want to go. It takes me where I need to be.~ */ EXTERN ~JAHEI25J~ 30
  IF ~  IfValidForPartyDialogue("Valygar")
~ THEN UNSOLVED_JOURNAL #73858 /* ~Destiny's next stop

According to Sarevok, the place I need to go next is the Tethyrian city of Saradush. I may not have much of a choice, either... this pocket plane isn't a simple portal that takes me where I want to go. It takes me where I need to be.~ */ EXTERN ~VALYG25J~ 15
  IF ~  IfValidForPartyDialogue("rasaad")
~ THEN EXTERN ~RASAA25J~ 249
END

IF ~~ THEN BEGIN 45 // from:
  SAY #102322 /* ~Seriously? SERIOUSLY?~ */
  IF ~  True()
~ THEN UNSOLVED_JOURNAL #73858 /* ~Destiny's next stop

According to Sarevok, the place I need to go next is the Tethyrian city of Saradush. I may not have much of a choice, either... this pocket plane isn't a simple portal that takes me where I want to go. It takes me where I need to be.~ */ EXIT
  IF ~  IfValidForPartyDialogue("Keldorn")
~ THEN UNSOLVED_JOURNAL #73858 /* ~Destiny's next stop

According to Sarevok, the place I need to go next is the Tethyrian city of Saradush. I may not have much of a choice, either... this pocket plane isn't a simple portal that takes me where I want to go. It takes me where I need to be.~ */ EXTERN ~KELDO25J~ 5
  IF ~  IfValidForPartyDialogue("HaerDalis")
~ THEN UNSOLVED_JOURNAL #73858 /* ~Destiny's next stop

According to Sarevok, the place I need to go next is the Tethyrian city of Saradush. I may not have much of a choice, either... this pocket plane isn't a simple portal that takes me where I want to go. It takes me where I need to be.~ */ EXTERN ~HAERD25J~ 6
  IF ~  IfValidForPartyDialogue("Jaheira")
~ THEN UNSOLVED_JOURNAL #73858 /* ~Destiny's next stop

According to Sarevok, the place I need to go next is the Tethyrian city of Saradush. I may not have much of a choice, either... this pocket plane isn't a simple portal that takes me where I want to go. It takes me where I need to be.~ */ EXTERN ~JAHEI25J~ 30
  IF ~  IfValidForPartyDialogue("Valygar")
~ THEN UNSOLVED_JOURNAL #73858 /* ~Destiny's next stop

According to Sarevok, the place I need to go next is the Tethyrian city of Saradush. I may not have much of a choice, either... this pocket plane isn't a simple portal that takes me where I want to go. It takes me where I need to be.~ */ EXTERN ~VALYG25J~ 15
  IF ~  IfValidForPartyDialogue("rasaad")
~ THEN EXTERN ~RASAA25J~ 250
END

IF ~  Global("NeeraToBLovetalks","GLOBAL",2)
~ THEN BEGIN 46 // from:
  SAY #89957 /* ~Things are really getting serious, aren't they? Not that they weren't before. But this—the Bhaalspawn hunting each other, so many dying... This is different. I can tell.~ [OH89957] */
  IF ~~ THEN REPLY #89958 /* ~This Bhaalspawn crisis will change the world forever, one way or another.~ */ DO ~IncrementGlobal("NeeraToBLovetalks","GLOBAL",1)
RealSetGlobalTimer("NeeraToBLovetalksTimer","GLOBAL",5400)
~ GOTO 49
  IF ~~ THEN REPLY #89959 /* ~Perhaps. But we are different too now. We can handle it.~ */ DO ~IncrementGlobal("NeeraToBLovetalks","GLOBAL",1)
RealSetGlobalTimer("NeeraToBLovetalksTimer","GLOBAL",5400)
~ GOTO 47
  IF ~~ THEN REPLY #89960 /* ~Indeed. I can sense the violence, the deaths of my brothers and sisters. The time is coming.~ */ DO ~IncrementGlobal("NeeraToBLovetalks","GLOBAL",1)
RealSetGlobalTimer("NeeraToBLovetalksTimer","GLOBAL",5400)
~ GOTO 48
END

IF ~~ THEN BEGIN 47 // from: 46.1
  SAY #89961 /* ~I hope you're right. I mean, I'm pretty sure I can handle it—but you? ~ [OH89961] */
  IF ~~ THEN GOTO 50
END

IF ~~ THEN BEGIN 48 // from: 46.2
  SAY #89962 /* ~Yeah, but the time for what, exactly?~ [OH89962] */
  IF ~~ THEN GOTO 50
END

IF ~~ THEN BEGIN 49 // from: 46.0
  SAY #89963 /* ~It's how it'll change it I'm worried about.~ [OH89963] */
  IF ~~ THEN GOTO 50
END

IF ~~ THEN BEGIN 50 // from: 47.0 48.0 49.0
  SAY #89964 /* ~I don't know. We've never talked about what you are, not in depth. I mean, I've gone on and on and ON and on about being a wild mage.~ [OH89964] */
  IF ~  !Kit(Player1,WILDMAGE)
~ THEN REPLY #89965 /* ~True. I consider myself an expert on wild mages and their habits, thanks to you.~ */ GOTO 51
  IF ~  Kit(Player1,WILDMAGE)
~ THEN REPLY #89967 /* ~Well, I'm a wild mage too. But that's not what you mean, is it?~ */ GOTO 52
  IF ~~ THEN REPLY #89968 /* ~I don't have much to go on and on about. I don't really understand what I am.~ */ GOTO 53
  IF ~~ THEN REPLY #89970 /* ~You want to talk about being a child of the dead Lord of Murder?~ */ GOTO 54
END

IF ~~ THEN BEGIN 51 // from: 50.0
  SAY #89971 /* ~I'll be the judge of that!~ [OH89971] */
  IF ~~ THEN GOTO 55
END

IF ~~ THEN BEGIN 52 // from: 50.1
  SAY #89973 /* ~No, it's not.~ [OH89973] */
  IF ~~ THEN GOTO 55
END

IF ~~ THEN BEGIN 53 // from: 50.2
  SAY #89974 /* ~That makes two of us, then.~ [OH89974] */
  IF ~~ THEN GOTO 55
END

IF ~~ THEN BEGIN 54 // from: 50.3
  SAY #89976 /* ~Something like that. "Lord of Murder"—wow. My dad's name was Kevan.~ [OH89976] */
  IF ~~ THEN GOTO 55
END

IF ~~ THEN BEGIN 55 // from: 51.0 52.0 53.0 54.0
  SAY #89978 /* ~Be frank. What does it mean to you, to have this tainted blood? Does it scare you? Are you curious about it? Do you... feel it?~ [OH89978] */
  IF ~~ THEN REPLY #89980 /* ~It's part of who I am—how could I not? Especially when I fight... I am consumed by a rage somehow barren of emotion.~ */ GOTO 56
  IF ~~ THEN REPLY #89982 /* ~That's a lot of questions all at once. Don't know, yes, maybe, and yes?~ */ GOTO 57
  IF ~~ THEN REPLY #89983 /* ~Fear it? Feel it? I embrace it. I love it. It is more than who I am: it is who I am destined to be.~ */ GOTO 58
  IF ~~ THEN REPLY #89985 /* ~It's my blood, nothing more. It's not me. I feel it like I feel the joy that strong drink brings. It doesn't last. It isn't real.~ */ GOTO 60
END

IF ~~ THEN BEGIN 56 // from: 55.0 57.0
  SAY #89987 /* ~That sounds scary. I'd hate to feel something like that was a part of me.~ [OH89987] */
  IF ~~ THEN GOTO 60
END

IF ~~ THEN BEGIN 57 // from: 55.1
  SAY #89988 /* ~All right, all right! I'm just really curious. Come on, you must feel something. Tell me about it.~ [OH89988] */
  IF ~~ THEN REPLY #89990 /* ~I do feel it. It's part of who I am—how could I not? I feel it especially when I fight... a rage somehow barren of emotion.~ */ GOTO 56
  IF ~~ THEN REPLY #89992 /* ~Fear it? Feel it? I embrace it. I love it. It is more than who I am: it is who I am destined to be.~ */ GOTO 58
  IF ~~ THEN REPLY #89993 /* ~It is my blood, nothing more. It does not define me. I feel it like I feel the joy strong drink brings. It does not last. It isn't real.~ */ GOTO 59
END

IF ~~ THEN BEGIN 58 // from: 55.2 57.1
  SAY #89995 /* ~You dirty louse! I thought you were embracing and loving me, and all the while you've thought of nothing but your divine essence.~ [OH89995] */
  IF ~~ THEN GOTO 60
END

IF ~~ THEN BEGIN 59 // from: 57.2
  SAY #89997 /* ~Then it's different from wild magic. Probably a good thing. Cozying up to a dead, evil god can't make for healthy romantic relationships with others.~ [OH89997] */
  IF ~~ THEN GOTO 60
END

IF ~~ THEN BEGIN 60 // from: 55.3 56.0 58.0 59.0
  SAY #89999 /* ~I guess that answers my question, though. I have others, but I kind of don't want them answered. We can talk about them when the time comes. If it ever does.~ [OH89999] */
  IF ~~ THEN EXIT
END

IF ~  Global("NeeraToBLovetalks","GLOBAL",4)
~ THEN BEGIN 61 // from:
  SAY #90001 /* ~I can't believe it's over.~ [OH90001] */
  IF ~~ THEN REPLY #90003 /* ~We are far from finished.~ */ DO ~IncrementGlobal("NeeraToBLovetalks","GLOBAL",1)
~ GOTO 63
  IF ~~ THEN REPLY #90004 /* ~What are you talking about?~ */ DO ~IncrementGlobal("NeeraToBLovetalks","GLOBAL",1)
~ GOTO 64
  IF ~~ THEN REPLY #90006 /* ~You're breaking up with me.~ */ DO ~IncrementGlobal("NeeraToBLovetalks","GLOBAL",1)
~ GOTO 62
END

IF ~~ THEN BEGIN 62 // from: 61.2
  SAY #90008 /* ~Breaking up? Are we even together? No, that's not what I'm talking about.~ [OH90008] */
  IF ~~ THEN GOTO 64
END

IF ~~ THEN BEGIN 63 // from: 61.0
  SAY #90009 /* ~Far from finished your business, maybe. But my quest, my dream ever since Ekandor hounded me all across the Sword Coast, is over.~ [OH90009] */
  IF ~~ THEN GOTO 64
END

IF ~~ THEN BEGIN 64 // from: 61.1 62.0 63.0
  SAY #90011 /* ~The Order of the Eight Staves is gone. We cut off its head. We uprooted the tree. We drained the pond. We—~ [OH90011] */
  IF ~~ THEN REPLY #90013 /* ~Yes, I get it. I'm glad to have helped out.~ */ GOTO 66
  IF ~~ THEN REPLY #90015 /* ~I get it, I get it! You're right; we did well.~ */ GOTO 66
  IF ~~ THEN REPLY #90016 /* ~It's not over. What about Szass Tam?~ */ GOTO 65
END

IF ~~ THEN BEGIN 65 // from: 64.2
  SAY #90017 /* ~Were you even paying attention? Szass Tam didn't care about the Order. Killing him would've been great, but Vicross was the real enemy.~ [OH90017] */
  IF ~~ THEN GOTO 66
END

IF ~~ THEN BEGIN 66 // from: 64.0 64.1 65.0
  SAY #90018 /* ~The funny thing? I'm happy. But I'm not—HAPPY, you know?~ [OH90018] */
  IF ~~ THEN REPLY #90020 /* ~Why would you be? Justice has been done, but that doesn't change the evils that came before.~ */ GOTO 67
  IF ~~ THEN REPLY #90021 /* ~No? But why not?~ */ GOTO 69
  IF ~~ THEN REPLY #90023 /* ~You should be. Revel in your vengeance! It is well deserved and has been a long time coming.~ */ GOTO 68
END

IF ~~ THEN BEGIN 67 // from: 66.0
  SAY #90024 /* ~You're right. I see that now.~ [OH90024] */
  IF ~~ THEN GOTO 69
END

IF ~~ THEN BEGIN 68 // from: 66.2
  SAY #90026 /* ~Believe me, I'm not trying to hold back on the righteous glee.~ [OH90026] */
  IF ~~ THEN GOTO 69
END

IF ~~ THEN BEGIN 69 // from: 66.1 67.0 68.0
  SAY #90027 /* ~It's just that—well, I changed something. I maybe even changed the world, and for the better. But inside, nothing's different. I thought for sure it would be.~ [OH90027] */
  IF ~~ THEN REPLY #90029 /* ~Why does anything inside you NEED to change, Neera? I don't think it does.~ */ GOTO 70
  IF ~~ THEN REPLY #90030 /* ~That is to be expected. That is why, when one quest is finished, we begin another.~ */ GOTO 72
  IF ~~ THEN REPLY #90031 /* ~It does not matter. You have killed your enemies and made the most powerful zulkir in Thay tremble.~ */ GOTO 74
END

IF ~~ THEN BEGIN 70 // from: 69.0
  SAY #90033 /* ~BECAUSE!~ [OH90033] */
  IF ~~ THEN GOTO 73
END

IF ~~ THEN BEGIN 71 // from: 73.0
  SAY #90035 /* ~That I can't be happy. ~ [OH90035] */
  IF ~~ THEN GOTO 75
END

IF ~~ THEN BEGIN 72 // from: 69.1
  SAY #90037 /* ~Yes. Quest after quest, more power, more experience. Life goes on and on, and then we die. But I don't WANT that.~ [OH90037] */
  IF ~~ THEN GOTO 73
END

IF ~~ THEN BEGIN 73 // from: 70.0 72.0 74.0
  SAY #90043 /* ~I WANT something to change inside me. It needs to change! Because there's still something that tells me I can't—~ [OH90043] */
  IF ~~ THEN REPLY #90044 /* ~Can't what, Neera?~ */ GOTO 71
END

IF ~~ THEN BEGIN 74 // from: 69.2
  SAY #90046 /* ~But it DOES matter. I should care about all that, obviously. But on some level I don't care at all!~ [OH90046] */
  IF ~~ THEN GOTO 73
END

IF ~~ THEN BEGIN 75 // from: 71.0
  SAY #90048 /* ~Ah, look at me. I'm being silly. Maybe it's shock. Like I'm actually so happy that if I felt it, I'd die. So... yeah. Just protecting myself. Don't worry about me. Conversation over.~ [OH90048] */
  IF ~~ THEN REPLY #90049 /* ~Does nothing make you happy, Neera? Nothing at all?~ */ GOTO 76
  IF ~~ THEN REPLY #90051 /* ~I can make you happy, Neera.~ */ GOTO 77
END

IF ~~ THEN BEGIN 76 // from: 75.0 77.0
  SAY #90052 /* ~You make me happy... sometimes, in some ways. But I want to be happy all the time. Is that so wrong?~ [OH90052] */
  IF ~~ THEN GOTO 78
END

IF ~~ THEN BEGIN 77 // from: 75.1
  SAY #90054 /* ~Can you? ~ [OH90054] */
  IF ~~ THEN GOTO 76
END

IF ~~ THEN BEGIN 78 // from: 76.0
  SAY #90055 /* ~Let's just get moving. Maybe someday, when this is over, we can figure things out... together. I—I just want you to know that, for what it's worth, I—~ [OH90055] */
  IF ~~ THEN GOTO 79
END

IF ~~ THEN BEGIN 79 // from: 78.0
  SAY #90057 /* ~I—~ [OH90057] */
  IF ~~ THEN GOTO 80
END

IF ~~ THEN BEGIN 80 // from: 79.0
  SAY #90059 /* ~I mean—~ [OH90059] */
  IF ~~ THEN GOTO 81
END

IF ~~ THEN BEGIN 81 // from: 80.0
  SAY #90061 /* ~I'm really glad you're with me.~ [OH90061] */
  IF ~~ THEN EXIT
END

IF ~  Global("OHN_saradush","GLOBAL",1)
~ THEN BEGIN 82 // from:
  SAY #98049 /* ~Red Wizards chased me around, and I was banished because of my wild surges. Sure, wild magic can be dangerous. But look at this. Saradush, an entire city, destroyed. Why aren't generals hounded like wild mages?~ [OH98049] */
  IF ~~ THEN REPLY #98185 /* ~Wars can be just, Neera.~ */ DO ~IncrementGlobal("OHN_saradush","GLOBAL",1)
RealSetGlobalTimer("NeeraToBLovetalksTimer","GLOBAL",5400)
~ GOTO 83
  IF ~~ THEN REPLY #98186 /* ~There's little use trying to make sense of war.~ */ DO ~IncrementGlobal("OHN_saradush","GLOBAL",1)
RealSetGlobalTimer("NeeraToBLovetalksTimer","GLOBAL",5400)
~ GOTO 84
  IF ~~ THEN REPLY #98187 /* ~Generals aren't usually the only ones behind wars.~ */ DO ~IncrementGlobal("OHN_saradush","GLOBAL",1)
RealSetGlobalTimer("NeeraToBLovetalksTimer","GLOBAL",5400)
~ GOTO 85
END

IF ~~ THEN BEGIN 83 // from: 82.0
  SAY #98050 /* ~So can wild mages. I'm a very JUST wild mage, if you hadn't noticed.~ [OH98050] */
  IF ~~ THEN GOTO 86
END

IF ~~ THEN BEGIN 84 // from: 82.1
  SAY #98051 /* ~Hmm. It's hard making sense of something you really don't want to make sense of, isn't it?~ [OH98051] */
  IF ~~ THEN GOTO 86
END

IF ~~ THEN BEGIN 85 // from: 82.2
  SAY #98052 /* ~I know that! It wasn't an entirely serious question.~ [OH98052] */
  IF ~~ THEN GOTO 86
END

IF ~~ THEN BEGIN 86 // from: 83.0 84.0 85.0
  SAY #98053 /* ~Anyway, I'm curious. What was it like for you, seeing all that death and destruction? You've seen plenty before, I know—we both have. But the scale of this—and the fact that your blood—or what's in it—caused it all... ~ [OH98053] */
  IF ~~ THEN REPLY #98188 /* ~I saw nothing but what you saw, Neera. Please believe I want nothing to do with it.~ */ GOTO 90
  IF ~~ THEN REPLY #98189 /* ~I did feel something within me answering to the destruction, but the horror I felt was stronger.~ */ GOTO 90
  IF ~~ THEN REPLY #98190 /* ~In truth? It filled me with a sense of power. I didn't dislike it. I look forward to feeling it again.~ */ GOTO 87
END

IF ~~ THEN BEGIN 87 // from: 86.2 92.2
  SAY #98054 /* ~I was afraid you might say something like that. If that's true, <CHARNAME>, I'm not sure what we have will last much longer.~ [OH98054] */
  IF ~~ THEN REPLY #98191 /* ~What? What are you saying?~ */ GOTO 88
  IF ~~ THEN REPLY #98192 /* ~So be it, Neera. ~ */ GOTO 88
END

IF ~~ THEN BEGIN 88 // from: 87.0 87.1
  SAY #98055 /* ~I'm not angry, just... sad, I guess. Whatever's inside of you is taking over. I get the power thing. Really! I know the rush, what it feels like to want more. But what makes you feel that way—all that death—it's not something I want to be close to.~ [OH98055] */
  IF ~~ THEN GOTO 89
END

IF ~~ THEN BEGIN 89 // from: 88.0
  SAY #98056 /* ~I'll see you to your journey's end. But I won't be what I was to you before.~ [OH98056] */
  IF ~~ THEN DO ~SetGlobal("NeeraRomanceActive","GLOBAL",3)
~ EXIT
END

IF ~~ THEN BEGIN 90 // from: 86.0 86.1
  SAY #98057 /* ~That's good to hear. You've gotten so powerful, <CHARNAME>... When I saw Saradush, I felt like I was seeing your future. I've told you what it's like to see into chaos, haven't I? How a wild surge is like terror and ecstasy rolled into one?~ [OH98057] */
  IF ~~ THEN REPLY #98193 /* ~Yes, you did.~ */ GOTO 92
  IF ~~ THEN REPLY #98194 /* ~I don't recall.~ */ GOTO 91
END

IF ~~ THEN BEGIN 91 // from: 90.1
  SAY #98058 /* ~Well, I did! I'd think that divine essence would make you a better listener—that's what gods do, right? Listen to their followers?~ [OH98058] */
  IF ~~ THEN GOTO 92
END

IF ~~ THEN BEGIN 92 // from: 90.0 91.0
  SAY #98059 /* ~Anyway, the scary part is that when I'm in the grip of a surge, I can't distinguish between the fear and the joy. When I saw your future in Saradush, it felt like that—except I had no trouble distinguishing the terror. That's all there was.~ [OH98059] */
  IF ~~ THEN REPLY #98195 /* ~Shhh. What you saw wasn't real. I am here, and I am me; nothing will change that.~ */ GOTO 93
  IF ~~ THEN REPLY #98196 /* ~That future is not yet certain, Neera. Do not let what may not come to pass trouble you.~ */ GOTO 94
  IF ~~ THEN REPLY #98197 /* ~Then you should know something, Neera: That terror is indeed my birthright, and I look forward to claiming it.~ */ GOTO 87
END

IF ~~ THEN BEGIN 93 // from: 92.0
  SAY #98060 /* ~That's good to hear. Really good to hear.~ [OH98060] */
  IF ~~ THEN GOTO 95
END

IF ~~ THEN BEGIN 94 // from: 92.1
  SAY #98061 /* ~That's easy to say. Not so easy to do.~ [OH98061] */
  IF ~~ THEN GOTO 95
END

IF ~~ THEN BEGIN 95 // from: 93.0 94.0
  SAY #98062 /* ~Let's get moving; there's better things to do than stand around dooming and glooming.~ [OH98062] */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 96 // from:
  SAY #90246 /* ~Wha... what does this mean? Is this what you must decide? It's your decision, <CHARNAME>. It's—all your call. There. I've said my piece.~ [OH90246] */
  IF ~~ THEN GOTO 97
END

IF ~~ THEN BEGIN 97 // from: 96.0
  SAY #90247 /* ~No, I haven't. I'm not done yet. I—~ [OH90247] */
  IF ~~ THEN GOTO 98
END

IF ~~ THEN BEGIN 98 // from: 97.0
  SAY #90248 /* ~I love you. There, I said it. I do, and I don't want you to become a god. I want you to walk with me out of this place and go back to Athkatla and get a beer with me at the Copper Coronet. I want to have as many—cats with you as Barad Ding had at the Hidden Refuge. I want you to yell at me about my wild surges when I'm sixty-seven. I want you to never regret the decision you make here. I want you to feel the same way about me as I feel about you. Because you make me happy. Always. Whenever I am at your side.~ [OH90248] */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 99 // from:
  SAY #96084 /* ~I can't believe it. All this time I've walked with someone who might become a god. It's—~ [OH96084] */
  IF ~~ THEN GOTO 100
END

IF ~~ THEN BEGIN 100 // from: 99.0
  SAY #96085 /* ~Weird. Just weird. I can't tell if it's good weird or bad weird. That kind of depends on what happens next.~ [OH96085] */
  IF ~~ THEN GOTO 101
END

IF ~~ THEN BEGIN 101 // from: 100.0
  SAY #96086 /* ~Just know that I'll always think of you as <CHARNAME>, the person I've been proud to call a friend.~ [OH96086] */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 102 // from:
  SAY #98432 /* ~Sounds like a happy ending to me. I'll take it.~ */
  IF ~~ THEN EXTERN ~SARVOLO~ 54
END

IF ~~ THEN BEGIN 103 // from:
  SAY #98483 /* ~Great... Something to look forward to...~ */
  IF ~~ THEN EXTERN ~SARVOLO~ 9
END

IF ~~ THEN BEGIN 104 // from:
  SAY #98433 /* ~The beginning? No, no, no. I'm done with Thay. Dee oh en ee DONE.~ */
  IF ~~ THEN EXTERN ~SARVOLO~ 56
END

IF ~~ THEN BEGIN 105 // from:
  SAY #96084 /* ~I can't believe it. All this time I've walked with someone who might become a god. It's—~ [OH96084] */
  IF ~~ THEN GOTO 106
END

IF ~~ THEN BEGIN 106 // from: 105.0
  SAY #96085 /* ~Weird. Just weird. I can't tell if it's good weird or bad weird. That kind of depends on what happens next.~ [OH96085] */
  IF ~~ THEN GOTO 107
END

IF ~~ THEN BEGIN 107 // from: 106.0
  SAY #96086 /* ~Just know that I'll always think of you as <CHARNAME>, the person I've been proud to call a friend.~ [OH96086] */
  IF ~  True()
~ THEN EXTERN ~FINSOL01~ 28
  IF ~  IfValidForPartyDialogue("Valygar")
Global("ValygarRomanceActive","GLOBAL",2)
~ THEN EXTERN ~VALYG25J~ 3
  IF ~  IfValidForPartyDialogue("Anomen")
Global("AnomenRomanceActive","GLOBAL",2)
~ THEN EXTERN ~ANOME25J~ 11
  IF ~  IfValidForPartyDialogue("Viconia")
Global("ViconiaRomanceActive","GLOBAL",2)
~ THEN EXTERN ~VICON25J~ 8
  IF ~  IfValidForPartyDialogue("Aerie")
Global("AerieRomanceActive","GLOBAL",2)
~ THEN EXTERN ~AERIE25J~ 9
  IF ~  IfValidForPartyDialogue("Jaheira")
Global("JaheiraRomanceActive","GLOBAL",2)
~ THEN EXTERN ~JAHEI25J~ 9
  IF ~  IfValidForPartyDialogue("Valygar")
!Global("ValygarRomanceActive","GLOBAL",2)
~ THEN EXTERN ~VALYG25J~ 2
  IF ~  IfValidForPartyDialogue("Anomen")
!Global("AnomenRomanceActive","GLOBAL",2)
~ THEN EXTERN ~ANOME25J~ 10
  IF ~  IfValidForPartyDialogue("Viconia")
!Global("ViconiaRomanceActive","GLOBAL",2)
~ THEN EXTERN ~VICON25J~ 6
  IF ~  IfValidForPartyDialogue("Aerie")
!Global("AerieRomanceActive","GLOBAL",2)
~ THEN EXTERN ~AERIE25J~ 7
  IF ~  IfValidForPartyDialogue("Jaheira")
!Global("JaheiraRomanceActive","GLOBAL",2)
~ THEN EXTERN ~JAHEI25J~ 7
  IF ~  IfValidForPartyDialogue("Imoen2")
~ THEN EXTERN ~IMOEN25J~ 15
  IF ~  IfValidForPartyDialogue("Sarevok")
!Alignment("Sarevok",MASK_EVIL)
~ THEN EXTERN ~SAREV25J~ 2
  IF ~  IfValidForPartyDialogue("Sarevok")
Alignment("Sarevok",MASK_EVIL)
~ THEN EXTERN ~SAREV25J~ 3
  IF ~  IfValidForPartyDialogue("Minsc")
~ THEN EXTERN ~MINSC25J~ 0
  IF ~  IfValidForPartyDialogue("Nalia")
~ THEN EXTERN ~NALIA25J~ 1
  IF ~  IfValidForPartyDialogue("HaerDalis")
~ THEN EXTERN ~HAERD25J~ 1
  IF ~  IfValidForPartyDialogue("Jan")
~ THEN EXTERN ~JAN25J~ 3
  IF ~  IfValidForPartyDialogue("Cernd")
~ THEN EXTERN ~CERND25J~ 0
  IF ~  IfValidForPartyDialogue("Mazzy")
~ THEN EXTERN ~MAZZY25J~ 0
  IF ~  IfValidForPartyDialogue("Edwin")
~ THEN EXTERN ~EDWIN25J~ 0
  IF ~  IfValidForPartyDialogue("Korgan")
~ THEN EXTERN ~KORGA25J~ 2
  IF ~  IfValidForPartyDialogue("Keldorn")
~ THEN EXTERN ~KELDO25J~ 0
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
  IF ~  IfValidForPartyDialogue("Hexxat")
!Global("HexxatRomanceActive","GLOBAL",2)
Global("OHH_FinSol","GLOBAL",0)
~ THEN DO ~SetGlobal("OHH_FinSol","GLOBAL",1)
~ EXTERN ~HEXXA25J~ 22
  IF ~  IfValidForPartyDialogue("Hexxat")
Global("HexxatRomanceActive","GLOBAL",2)
Global("OHH_FinSol","GLOBAL",0)
~ THEN DO ~SetGlobal("OHH_FinSol","GLOBAL",1)
~ EXTERN ~HEXXA25J~ 27
END

IF ~~ THEN BEGIN 108 // from:
  SAY #90246 /* ~Wha... what does this mean? Is this what you must decide? It's your decision, <CHARNAME>. It's—all your call. There. I've said my piece.~ [OH90246] */
  IF ~~ THEN GOTO 109
END

IF ~~ THEN BEGIN 109 // from: 108.0
  SAY #90247 /* ~No, I haven't. I'm not done yet. I—~ [OH90247] */
  IF ~~ THEN GOTO 110
END

IF ~~ THEN BEGIN 110 // from: 109.0
  SAY #90248 /* ~I love you. There, I said it. I do, and I don't want you to become a god. I want you to walk with me out of this place and go back to Athkatla and get a beer with me at the Copper Coronet. I want to have as many—cats with you as Barad Ding had at the Hidden Refuge. I want you to yell at me about my wild surges when I'm sixty-seven. I want you to never regret the decision you make here. I want you to feel the same way about me as I feel about you. Because you make me happy. Always. Whenever I am at your side.~ [OH90248] */
  IF ~  True()
~ THEN EXTERN ~FINSOL01~ 28
  IF ~  IfValidForPartyDialogue("Valygar")
Global("ValygarRomanceActive","GLOBAL",2)
~ THEN EXTERN ~VALYG25J~ 3
  IF ~  IfValidForPartyDialogue("Anomen")
Global("AnomenRomanceActive","GLOBAL",2)
~ THEN EXTERN ~ANOME25J~ 11
  IF ~  IfValidForPartyDialogue("Viconia")
Global("ViconiaRomanceActive","GLOBAL",2)
~ THEN EXTERN ~VICON25J~ 8
  IF ~  IfValidForPartyDialogue("Aerie")
Global("AerieRomanceActive","GLOBAL",2)
~ THEN EXTERN ~AERIE25J~ 9
  IF ~  IfValidForPartyDialogue("Jaheira")
Global("JaheiraRomanceActive","GLOBAL",2)
~ THEN EXTERN ~JAHEI25J~ 9
  IF ~  IfValidForPartyDialogue("Valygar")
!Global("ValygarRomanceActive","GLOBAL",2)
~ THEN EXTERN ~VALYG25J~ 2
  IF ~  IfValidForPartyDialogue("Anomen")
!Global("AnomenRomanceActive","GLOBAL",2)
~ THEN EXTERN ~ANOME25J~ 10
  IF ~  IfValidForPartyDialogue("Viconia")
!Global("ViconiaRomanceActive","GLOBAL",2)
~ THEN EXTERN ~VICON25J~ 6
  IF ~  IfValidForPartyDialogue("Aerie")
!Global("AerieRomanceActive","GLOBAL",2)
~ THEN EXTERN ~AERIE25J~ 7
  IF ~  IfValidForPartyDialogue("Jaheira")
!Global("JaheiraRomanceActive","GLOBAL",2)
~ THEN EXTERN ~JAHEI25J~ 7
  IF ~  IfValidForPartyDialogue("Imoen2")
~ THEN EXTERN ~IMOEN25J~ 15
  IF ~  IfValidForPartyDialogue("Sarevok")
!Alignment("Sarevok",MASK_EVIL)
~ THEN EXTERN ~SAREV25J~ 2
  IF ~  IfValidForPartyDialogue("Sarevok")
Alignment("Sarevok",MASK_EVIL)
~ THEN EXTERN ~SAREV25J~ 3
  IF ~  IfValidForPartyDialogue("Minsc")
~ THEN EXTERN ~MINSC25J~ 0
  IF ~  IfValidForPartyDialogue("Nalia")
~ THEN EXTERN ~NALIA25J~ 1
  IF ~  IfValidForPartyDialogue("HaerDalis")
~ THEN EXTERN ~HAERD25J~ 1
  IF ~  IfValidForPartyDialogue("Jan")
~ THEN EXTERN ~JAN25J~ 3
  IF ~  IfValidForPartyDialogue("Cernd")
~ THEN EXTERN ~CERND25J~ 0
  IF ~  IfValidForPartyDialogue("Mazzy")
~ THEN EXTERN ~MAZZY25J~ 0
  IF ~  IfValidForPartyDialogue("Edwin")
~ THEN EXTERN ~EDWIN25J~ 0
  IF ~  IfValidForPartyDialogue("Korgan")
~ THEN EXTERN ~KORGA25J~ 2
  IF ~  IfValidForPartyDialogue("Keldorn")
~ THEN EXTERN ~KELDO25J~ 0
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
  IF ~  IfValidForPartyDialogue("Hexxat")
!Global("HexxatRomanceActive","GLOBAL",2)
Global("OHH_FinSol","GLOBAL",0)
~ THEN DO ~SetGlobal("OHH_FinSol","GLOBAL",1)
~ EXTERN ~HEXXA25J~ 22
  IF ~  IfValidForPartyDialogue("Hexxat")
Global("HexxatRomanceActive","GLOBAL",2)
Global("OHH_FinSol","GLOBAL",0)
~ THEN DO ~SetGlobal("OHH_FinSol","GLOBAL",1)
~ EXTERN ~HEXXA25J~ 27
END

IF ~~ THEN BEGIN 111 // from:
  SAY #100194 /* ~So this is it, huh? Everything we've been through and then you become a god and it's over?~ */
  IF ~~ THEN GOTO 112
END

IF ~~ THEN BEGIN 112 // from: 111.0
  SAY #100195 /* ~I guess I'm not surprised. But disappointed? Yeah, I'm a little disappointed.~ */
  IF ~~ THEN GOTO 113
END

IF ~~ THEN BEGIN 113 // from: 112.0
  SAY #100196 /* ~Farewell, <CHARNAME>.~ */
  IF ~  True()
~ THEN EXTERN ~FINSOL01~ 33
  IF ~  IfValidForPartyDialogue("Valygar")
Global("ValygarRomanceActive","GLOBAL",2)
~ THEN EXTERN ~VALYG25J~ 11
  IF ~  IfValidForPartyDialogue("Anomen")
Global("AnomenRomanceActive","GLOBAL",2)
~ THEN EXTERN ~ANOME25J~ 20
  IF ~  IfValidForPartyDialogue("Viconia")
Global("ViconiaRomanceActive","GLOBAL",2)
~ THEN EXTERN ~VICON25J~ 18
  IF ~  IfValidForPartyDialogue("Aerie")
Global("AerieRomanceActive","GLOBAL",2)
~ THEN EXTERN ~AERIE25J~ 20
  IF ~  IfValidForPartyDialogue("Jaheira")
Global("JaheiraRomanceActive","GLOBAL",2)
~ THEN EXTERN ~JAHEI25J~ 18
  IF ~  IfValidForPartyDialogue("Imoen2")
~ THEN EXTERN ~IMOEN25J~ 18
  IF ~  IfValidForPartyDialogue("Sarevok")
Alignment("Sarevok",MASK_EVIL)
~ THEN EXTERN ~SAREV25J~ 4
  IF ~  IfValidForPartyDialogue("Sarevok")
!Alignment("Sarevok",MASK_EVIL)
~ THEN EXTERN ~SAREV25J~ 6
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
  IF ~  IfValidForPartyDialogue("Hexxat")
Global("OHH_PCGod","GLOBAL",0)
Global("HexxatRomanceActive","GLOBAL",2)
~ THEN DO ~SetGlobal("OHH_PCGod","GLOBAL",1)
~ EXTERN ~HEXXA25J~ 32
END

IF ~~ THEN BEGIN 114 // from:
  SAY #100197 /* ~You're staying with me instead of becoming a god. That's crazy. You're insane. INSANE.~ */
  IF ~~ THEN GOTO 115
END

IF ~~ THEN BEGIN 115 // from: 114.0
  SAY #100198 /* ~I guess that's why I love you. That and... you know. That thing you do.~ */
  IF ~  True()
~ THEN EXTERN ~FINSOL01~ 33
  IF ~  IfValidForPartyDialogue("Valygar")
Global("ValygarRomanceActive","GLOBAL",2)
~ THEN EXTERN ~VALYG25J~ 12
  IF ~  IfValidForPartyDialogue("Anomen")
Global("AnomenRomanceActive","GLOBAL",2)
~ THEN EXTERN ~ANOME25J~ 21
  IF ~  IfValidForPartyDialogue("Viconia")
Global("ViconiaRomanceActive","GLOBAL",2)
~ THEN EXTERN ~VICON25J~ 19
  IF ~  IfValidForPartyDialogue("Aerie")
Global("AerieRomanceActive","GLOBAL",2)
~ THEN EXTERN ~AERIE25J~ 21
  IF ~  IfValidForPartyDialogue("Jaheira")
Global("JaheiraRomanceActive","GLOBAL",2)
~ THEN EXTERN ~JAHEI25J~ 19
  IF ~  IfValidForPartyDialogue("Imoen2")
~ THEN EXTERN ~IMOEN25J~ 19
  IF ~  IfValidForPartyDialogue("Sarevok")
Alignment("Sarevok",MASK_EVIL)
~ THEN EXTERN ~SAREV25J~ 5
  IF ~  IfValidForPartyDialogue("Sarevok")
!Alignment("Sarevok",MASK_EVIL)
~ THEN EXTERN ~SAREV25J~ 7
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
  IF ~  IfValidForPartyDialogue("Hexxat")
Global("OHH_PCNotGod","GLOBAL",0)
Global("HexxatRomanceActive","GLOBAL",2)
~ THEN DO ~SetGlobal("OHH_PCNotGod","GLOBAL",1)
~ EXTERN ~HEXXA25J~ 33
END

IF ~~ THEN BEGIN 116 // from:
  SAY #98989 /* ~Me? I'm not in THAT much pain, really.~ [OH98989] */
  IF ~~ THEN EXTERN ~HGWRA01~ 33
END

IF ~~ THEN BEGIN 117 // from:
  SAY #98990 /* ~No! But I'm guessing that answer won't satisfy you.~ [OH98990] */
  IF ~~ THEN EXTERN ~HGWRA01~ 24
END

IF ~~ THEN BEGIN 118 // from:
  SAY #98991 /* ~Avrum?! But—that can't be you! You're not dead.~ [OH98991] */
  IF ~~ THEN EXTERN ~OHNAVRUM~ 1
END

IF ~~ THEN BEGIN 119 // from:
  SAY #98992 /* ~But… no! I didn't mean to—I didn't want to see your sorrow. You have to believe me! It was the right thing to do. I could've handled it better, sure—but—this is ridiculous! You're alive! This is an illusion.~ [OH98992] */
  IF ~~ THEN EXTERN ~OHNAVRUM~ 2
END

IF ~~ THEN BEGIN 120 // from:
  SAY #98993 /* ~No! You're alive. I didn't want you dead. I never—~ [OH98993] */
  IF ~~ THEN EXTERN ~OHNAVRUM~ 3
END

IF ~~ THEN BEGIN 121 // from:
  SAY #98994 /* ~No! It isn't, I swear! It's—it's not that! ~ [OH98994] */
  IF ~~ THEN REPLY #99001 /* ~Don't listen to him, Neera, it's not true!~ */ DO ~SetGlobal("OHN_wraith","GLOBAL",2)
~ EXTERN ~HGWRA01~ 25
  IF ~~ THEN REPLY #99002 /* ~Stop this, Gorion! This is madness and cruelty.~ */ DO ~SetGlobal("OHN_wraith","GLOBAL",2)
~ EXTERN ~HGWRA01~ 25
  IF ~~ THEN REPLY #99003 /* ~Do not speak to her that way, specter.~ */ DO ~SetGlobal("OHN_wraith","GLOBAL",2)
~ EXTERN ~HGWRA01~ 25
  IF ~~ THEN REPLY #99004 /* ~Enough of this! I tire of these lies.~ */ DO ~SetGlobal("OHN_wraith","GLOBAL",2)
~ EXTERN ~HGWRA01~ 25
END

IF ~  Global("OHN_BIRD_TALK","LOCALS",1)
~ THEN BEGIN 122 // from:
  SAY #89731 /* ~Oh, look! It's Jerome.~ [OH89731] */
  IF ~~ THEN DO ~SetGlobal("OHN_BIRD_TALK","LOCALS",2)
ClearAllActions()
StartCutSceneMode()
StartCutScene("OHNCUT30")
~ EXIT
END

IF ~  Global("OHN_BIRD_TALK","LOCALS",2)
~ THEN BEGIN 123 // from:
  SAY #89732 /* ~Thanks, Jerome! Let's see what Telana has to say.~ [OH89732] */
  IF ~~ THEN REPLY #89733 /* ~Jerome? Who's that? A victim of a wild polymorph?~ */ DO ~SetGlobal("OHN_BIRD_TALK","LOCALS",3)
~ GOTO 125
  IF ~~ THEN REPLY #89734 /* ~Did you just receive a message from that bird?~ */ DO ~SetGlobal("OHN_BIRD_TALK","LOCALS",3)
~ GOTO 124
END

IF ~~ THEN BEGIN 124 // from: 123.1
  SAY #89735 /* ~That bird has a name! It's Jerome, as you should know by now.~ [OH89735] */
  IF ~~ THEN GOTO 126
END

IF ~~ THEN BEGIN 125 // from: 123.0
  SAY #89736 /* ~No, silly. It's Jerome. The messenger bird that carries letters between Telana and me.~ [OH89736] */
  IF ~~ THEN GOTO 126
END

IF ~~ THEN BEGIN 126 // from: 124.0 125.0
  SAY #89737 /* ~Why are you looking all confused? I'm really into birds. Beaks, feathers, beady eyes? I love that stuff.~ [OH89737] */
  IF ~~ THEN GOTO 129
  IF ~  PartyHasItem("OHNMBIRD")
~ THEN GOTO 128
  IF ~  IfValidForPartyDialogue("HaerDalis")
~ THEN GOTO 127
END

IF ~~ THEN BEGIN 127 // from: 126.2
  SAY #89738 /* ~Really! I'm surprised you don't get me confused with Haer'Dalis.~ [OH89738] */
  IF ~~ THEN GOTO 129
  IF ~  PartyHasItem("OHNMBIRD")
~ THEN GOTO 128
END

IF ~~ THEN BEGIN 128 // from: 126.1 127.1
  SAY #89741 /* ~And hey! Don't you remember that mechanical bird I gave you?~ [OH89741] */
  IF ~~ THEN GOTO 129
END

IF ~~ THEN BEGIN 129 // from: 126.0 127.0 128.0
  SAY #89743 /* ~It's true that Jerome doesn't come around that much. But surely you've seen Anton. The falcon? No! I know you're a self-absorbed Bhaalspawn, but how can you take such little interest in other people's lives?~ [OH89743] */
  IF ~~ THEN REPLY #89744 /* ~Other people make it easy. Well, what news did Jerome bring you?~ */ GOTO 135
  IF ~~ THEN REPLY #89745 /* ~I'm interested now. When did you start employing avian messengers?~ */ GOTO 130
END

IF ~~ THEN BEGIN 130 // from: 129.1
  SAY #89746 /* ~As an intelligent woman gaining experience in the world, I thought I'd develop my... proficiencies with certain things. For personal enrichment, you know? I'm no good with weapons, so I thought I'd work on my, well, non-weapon-oriented talent. Which meant bird training, pottery, or dancing. ~ [OH89746] */
  IF ~~ THEN REPLY #89748 /* ~I see. What made you decide to go with birds?~ */ GOTO 133
  IF ~~ THEN REPLY #93711 /* ~I've seen you dance. You made the right choice.~ */ GOTO 131
  IF ~~ THEN REPLY #89749 /* ~Understood. So, what news did Jerome bring?~ */ GOTO 135
END

IF ~~ THEN BEGIN 131 // from: 130.1
  SAY #93712 /* ~Shut up. I'm an AMAZING dancer.~ [OH93712] */
  IF ~~ THEN REPLY #93713 /* ~If you insist.~ */ GOTO 132
  IF ~~ THEN REPLY #93714 /* ~So what news did Jerome bring?~ */ GOTO 135
END

IF ~~ THEN BEGIN 132 // from: 131.0
  SAY #93715 /* ~Let's see what Telana has to say... Oh, bugger. It's a warning. "Vicross, the Order of the Eight Staves leader, is in Tethyr, not far from the Wealdath," she says. "The Order's become very good at tracking mages. A wild surge within a certain proximity to them will attract their attention."~ [OH93715] */
  IF ~~ THEN GOTO 139
  IF ~  Global("NeeraRomanceActive","GLOBAL",2)
~ THEN GOTO 136
END

IF ~~ THEN BEGIN 133 // from: 130.0
  SAY #89751 /* ~Pottery and wild magic seemed like a bad combination. Also, pots are pretty boring in general. ~ [OH89751] */
  IF ~~ THEN REPLY #89753 /* ~Understood. So, what news did Jerome bring?~ */ GOTO 135
  IF ~~ THEN REPLY #89755 /* ~But what about dancing?~ */ GOTO 134
END

IF ~~ THEN BEGIN 134 // from: 133.1
  SAY #89757 /* ~Oh, I'm already an amazing dancer!~ [OH89757] */
  IF ~~ THEN REPLY #89759 /* ~I'm sure. What news did Jerome bring?~ */ GOTO 135
END

IF ~~ THEN BEGIN 135 // from: 129.0 130.2 131.1 133.0 134.0
  SAY #89760 /* ~Let me see... It's—it's a warning. "Vicross, the Order of Eight Staves leader, is in Tethyr, not far from the Wealdath," she says. "The Order's gotten very good at tracking mages. Just a wild surge within a certain proximity to them will attract their attention."~ [OH89760] */
  IF ~~ THEN GOTO 139
  IF ~  Global("NeeraRomanceActive","GLOBAL",2)
~ THEN GOTO 136
END

IF ~~ THEN BEGIN 136 // from: 132.1 135.1
  SAY #89762 /* ~"How are things going otherwise? The Bhaalspawn is very handsome, and after what you told me in your last letter, I think you have a..." Oh, Hells. Did I just read that out loud?~ [OH89762] */
  IF ~~ THEN REPLY #89763 /* ~You did. Why don't you keep going?~ */ GOTO 138
  IF ~~ THEN REPLY #89765 /* ~Don't blush. Now I understand why you've kept the birds a secret.~ */ GOTO 137
END

IF ~~ THEN BEGIN 137 // from: 136.1
  SAY #89767 /* ~They were NOT a secret! I'm sure she's talking about one of the other Bhaalspawn. Yaga-Shura, maybe. Anyway—~ [OH89767] */
  IF ~~ THEN GOTO 139
END

IF ~~ THEN BEGIN 138 // from: 136.0
  SAY #89768 /* ~Absolutely not. I'm sure she's talking about one of the other Bhaalspawn. Yaga-Shura, maybe. Anyway—~ [OH89768] */
  IF ~~ THEN GOTO 139
END

IF ~~ THEN BEGIN 139 // from: 132.0 135.0 137.0 138.0
  SAY #89770 /* ~Hmm. If I could take out the Order's leader, it would crumble.~ [OH89770] */
  IF ~~ THEN REPLY #89771 /* ~Perhaps, perhaps not. What are you suggesting?~ */ GOTO 141
  IF ~~ THEN REPLY #93716 /* ~If pigs had wings, bacon would fly.~ */ GOTO 140
  IF ~~ THEN REPLY #89773 /* ~I don't like the sound of this.~ */ GOTO 141
END

IF ~~ THEN BEGIN 140 // from: 139.1
  SAY #93717 /* ~Bacon? What does bacon have to do with anything?~ [OH93717] */
  IF ~~ THEN REPLY #93718 /* ~Nothing. Go on.~ */ GOTO 141
END

IF ~~ THEN BEGIN 141 // from: 139.0 139.2 140.0
  SAY #89774 /* ~There's a clearing west of the Wealdath and north of Saradush, pretty close to where the Red Wizards might be.~ [OH89774] */
  IF ~~ THEN REPLY #89776 /* ~Did Jerome tell you that, too?~ */ GOTO 144
  IF ~~ THEN REPLY #93719 /* ~There are lots of clearings in a lot of places.~ */ GOTO 142
  IF ~~ THEN REPLY #89777 /* ~Go on.~ */ GOTO 145
END

IF ~~ THEN BEGIN 142 // from: 141.1
  SAY #93720 /* ~True, but I only know about the one close to the where the Red Wizards are.~ [OH93720] */
  IF ~~ THEN REPLY #93721 /* ~Where they might be, you mean.~ */ GOTO 143
END

IF ~~ THEN BEGIN 143 // from: 142.0
  SAY #93722 /* ~I'll work out the details after.~ [OH93722] */
  IF ~~ THEN GOTO 145
END

IF ~~ THEN BEGIN 144 // from: 141.0
  SAY #89778 /* ~No, that was Anton's work.~ [OH89778] */
  IF ~~ THEN GOTO 145
END

IF ~~ THEN BEGIN 145 // from: 141.2 143.0 144.0
  SAY #89779 /* ~Anyway, if we headed there, and I used my wild magic, we could draw their attention... They're so used to setting up ambushes, it'd be great to ambush them for a change!~ [OH89779] */
  IF ~~ THEN REPLY #89780 /* ~A good plan. We'll head there soon.~ */ DO ~AddJournalEntry(96068,QUEST)
SetGlobal("OHN_TOB_PLOT","GLOBAL",1)
RevealAreaOnMap("OH6400")
~ EXIT
  IF ~~ THEN REPLY #89781 /* ~It would be, but we've other matters to attend to first.~ */ DO ~AddJournalEntry(96068,QUEST)
SetGlobal("OHN_TOB_PLOT","GLOBAL",1)
RevealAreaOnMap("OH6400")
~ EXIT
  IF ~~ THEN REPLY #89783 /* ~I'll consider it. The Thayans probably have magical items that would be of use to me.~ */ DO ~AddJournalEntry(96068,QUEST)
SetGlobal("OHN_TOB_PLOT","GLOBAL",1)
RevealAreaOnMap("OH6400")
~ EXIT
END

IF ~~ THEN BEGIN 146 // from:
  SAY #89796 /* ~He's talking about my gift. You know, from when we took care of the Red Wizard Enclave? Seems like so long ago, doesn't it? Show it to him!~ [OH89796] */
  IF ~~ THEN EXTERN ~OHNSCOLL~ 1
END

IF ~~ THEN BEGIN 147 // from:
  SAY #89809 /* ~Wow! I'd have made more of those if I knew it'd fetch that kind of price. I'm glad you didn't let go of it, though. It means a lot to me that you still carry it after all this time.~ [OH89809] */
  IF ~~ THEN DO ~AddXPObject(Player1,100000)
ActionOverride("OHNSCOLL",EscapeArea())
~ EXIT
END

IF ~~ THEN BEGIN 148 // from:
  SAY #89811 /* ~A fortune most would kill for, and you turned it down just like that. Just so you could hold on to my little heap of twittering brass.~ [OH89811] */
  IF ~~ THEN REPLY #89812 /* ~I like holding on to it—and on to you.~ */ DO ~AddXPObject(Player1,100000)
~ GOTO 150
  IF ~~ THEN REPLY #89814 /* ~It WAS hard to pass up. But you're harder to pass up.~ */ DO ~AddXPObject(Player1,100000)
~ GOTO 150
  IF ~~ THEN REPLY #89815 /* ~Ha! You're lucky he showed up when you were around.~ */ DO ~AddXPObject(Player1,100000)
~ GOTO 149
END

IF ~~ THEN BEGIN 149 // from: 148.2
  SAY #89817 /* ~You're lucky I'm around at all!~ [OH89817] */
  IF ~~ THEN GOTO 151
END

IF ~~ THEN BEGIN 150 // from: 148.0 148.1
  SAY #89818 /* ~So sweet! Put the bird away; you'll get sap in its gears.~ [OH89818] */
  IF ~~ THEN GOTO 151
END

IF ~~ THEN BEGIN 151 // from: 149.0 150.0
  SAY #89821 /* ~Come here, my goose... ~ [OH89821] */
  IF ~~ THEN DO ~ActionOverride("OHNSCOLL",EscapeArea())
~ EXIT
END

IF ~~ THEN BEGIN 152 // from:
  SAY #89822 /* ~Wow! I'd have made more of those if I knew they'd fetch that kind of price. But I'm a little sad. It was just a heap of brass, but—oh well! Let's move on. Next round of drinks is on you.~ [OH89822] */
  IF ~~ THEN EXIT
END

IF ~  Global("OHN_THAY_TALK","LOCALS",1)
~ THEN BEGIN 153 // from:
  SAY #93734 /* ~Are we back? Is it over? I smell burning. Am I burning? Are you burning? Something's burning.~ [OH93734] */
  IF ~~ THEN REPLY #93735 /* ~We are indeed back, Neera. Thay is a most... unwelcoming place.~ */ DO ~SetGlobal("OHN_THAY_TALK","LOCALS",2)
~ GOTO 154
  IF ~~ THEN REPLY #93736 /* ~Quickly, cover yourself in a blanket and roll upon the ground.~ */ DO ~SetGlobal("OHN_THAY_TALK","LOCALS",2)
~ GOTO 155
  IF ~~ THEN REPLY #93737 /* ~Knock off the babbling. We've made it back alive.~ */ DO ~SetGlobal("OHN_THAY_TALK","LOCALS",2)
~ GOTO 156
END

IF ~~ THEN BEGIN 154 // from: 153.0
  SAY #93738 /* ~You can say that again! Wait, I know you. Don't say it again. But we really did make it back.~ [OH93738] */
  IF ~~ THEN GOTO 157
END

IF ~~ THEN BEGIN 155 // from: 153.1
  SAY #93739 /* ~Hah! You'd need to wake up preeeetty early to fool me like that again. The smell seems to be going away. I guess we're all clear.~ [OH93739] */
  IF ~~ THEN GOTO 157
END

IF ~~ THEN BEGIN 156 // from: 153.2
  SAY #93740 /* ~Hey, don't bite my head off for being concerned about fire! It's not like there's no precedent for agonizing, fire-based suffering in my vicinity. But... you're right. We made it back. We're alive!~ [OH93740] */
  IF ~~ THEN GOTO 157
END

IF ~~ THEN BEGIN 157 // from: 154.0 155.0 156.0
  SAY #93741 /* ~That means it's... it's over. The Order, being chased day and night by bald crazies. And I guess Vicross is gone as well.~ [OH93741] */
  IF ~~ THEN REPLY #93742 /* ~A satisfying conclusion. Your friends are out of danger, and wild mages everywhere can breathe a sigh of relief due to your efforts.~ */ GOTO 158
  IF ~~ THEN REPLY #93743 /* ~Thay will need to think long and hard about confronting the archmage Neera in the future.~ */ GOTO 159
  IF ~~ THEN REPLY #93744 /* ~Excellent. We can get back to more important matters.~ */ GOTO 160
END

IF ~~ THEN BEGIN 158 // from: 157.0
  SAY #93745 /* ~You're right. Everything's just peachy now... I suppose. But I can't get that damn autharch out of my head.~ [OH93745] */
  IF ~~ THEN REPLY #93746 /* ~Vicross?~ */ GOTO 161
END

IF ~~ THEN BEGIN 159 // from: 157.1
  SAY #93747 /* ~You can bet your bottom on that! But even so... I can't stop thinking about that jerky autharch.~ [OH93747] */
  IF ~~ THEN REPLY #93746 /* ~Vicross?~ */ GOTO 161
END

IF ~~ THEN BEGIN 160 // from: 157.2
  SAY #93748 /* ~Y'know, <CHARNAME>, I don't want to offend, but you're a real ass sometimes. I guess I should thank you anyway, for helping deal with that autharch.~ [OH93748] */
  IF ~~ THEN REPLY #93746 /* ~Vicross?~ */ GOTO 161
END

IF ~~ THEN BEGIN 161 // from: 158.0 159.0 160.0
  SAY #93749 /* ~Yeah. Vicross. She seemed so familiar despite being so... well, foreign. Frighteningly familiar.~ [OH93749] */
  IF ~~ THEN REPLY #93750 /* ~Is this one of those "There but for the grace of the gods go I" scenarios?~ */ GOTO 162
END

IF ~~ THEN BEGIN 162 // from: 161.0
  SAY #93751 /* ~I guess it is. When I saw Vicross, I realized I was only a kitten's whisker away from ending up like her. Full of anger and confusion, lashing out at others when I SHOULD be helping them. Bald. Well, not bald, but the rest of it.~ [OH93751] */
  IF ~~ THEN REPLY #93752 /* ~But you didn't end up like that, Neera. Your whole life seems to be dedicated to helping others, protecting the weak from the strong.~ */ GOTO 163
  IF ~~ THEN REPLY #93753 /* ~Kitten's whisker?~ */ GOTO 164
  IF ~~ THEN REPLY #93754 /* ~And we wouldn't have had this thrilling conversation.~ */ GOTO 165
END

IF ~~ THEN BEGIN 163 // from: 162.0
  SAY #93755 /* ~That's kind of you to say. But it makes me wonder how much of a difference there really is between us. Nature versus nurture, y'know?~ [OH93755] */
  IF ~~ THEN GOTO 166
END

IF ~~ THEN BEGIN 164 // from: 162.1
  SAY #93756 /* ~I'm not good at metaphors, okay? Lay off. I just experienced a life-changing event.~ [OH93756] */
  IF ~~ THEN GOTO 166
END

IF ~~ THEN BEGIN 165 // from: 162.2
  SAY #93757 /* ~I swear to whichever god is applicable, if you don't shut up, I'll stuff my fist down your sneering, sarcastic, evil-god-tainted throat!~ [OH93757] */
  IF ~~ THEN GOTO 166
END

IF ~~ THEN BEGIN 166 // from: 163.0 164.0 165.0
  SAY #93758 /* ~Anyway, I think I'll need some time to think about... all this. Today is the first day of the rest of my life. I need to figure out what to do with it. Probably something involving birds.~ [OH93758] */
  IF ~~ THEN REPLY #93759 /* ~Take all the time you need, Neera. I'm eager to hear what you decide.~ */ GOTO 167
  IF ~~ THEN REPLY #93760 /* ~Again with the birds.~ */ GOTO 168
  IF ~~ THEN REPLY #93761 /* ~Take all the time you need, Neera. And then keep taking it.~ */ GOTO 169
END

IF ~~ THEN BEGIN 167 // from: 166.0
  SAY #93762 /* ~You'll be the first to know, <CHARNAME>. I promise.~ [OH93762] */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 168 // from: 166.1
  SAY #93763 /* ~You leave Jerome out of this! And again... thanks for your help, <CHARNAME>. I appreciate it.~ [OH93763] */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 169 // from: 166.2
  SAY #93764 /* ~I hate you. I hate you so much. I hate you more than that gross skin on the top of soup. Let's just get moving, shall we?~ [OH93764] */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 170 // from:
  SAY #88474 /* ~Wh-what? You want this strangely non-bald Thayan maniac instead of me? All right. I just have two words for you: evil wizard.~ [OH88474] */
  IF ~~ THEN DO ~SetGlobal("KickedOut","LOCALS",1)
LeaveParty()
SetLeavePartyDialogueFile()
ChangeAIScript("",DEFAULT)
EscapeAreaMove("AR4500",2172,1168,SW)
~ EXIT
  IF ~  AreaCheck("AR4500")
~ THEN DO ~SetGlobal("KickedOut","LOCALS",1)
LeaveParty()
SetLeavePartyDialogueFile()
ChangeAIScript("",DEFAULT)
MoveToPointNoInterrupt([2172.1168])
Face(SW)
~ EXIT
END
