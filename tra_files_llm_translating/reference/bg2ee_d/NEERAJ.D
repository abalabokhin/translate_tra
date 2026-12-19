// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : NEERAJ.DLG
// source   : data/25Dialog.bif
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~NEERAJ~
//////////////////////////////////////////////////
// WARNING: this file contains non-trivial WEIGHTs
//////////////////////////////////////////////////

IF ~~ THEN BEGIN 0 // from:
  SAY #77696 /* ~Ha ha ha, and I'm sure he used his catlike grace to... th... tho... ah, I've got nothing.~ [OH77696] */
  IF ~~ THEN REPLY #77697 /* ~Don't start unless you can finish.~ */ EXTERN ~RASAAD~ 25
END

IF ~~ THEN BEGIN 1 // from:
  SAY #78808 /* ~At least the rest of you didn't just keep going.~ [OH78808] */
  IF ~~ THEN EXTERN ~RASAADJ~ 471
END

IF ~~ THEN BEGIN 2 // from:
  SAY #78852 /* ~I don't know about crippled, but someone sure did a number on her.~ [OH78852] */
  IF ~~ THEN EXTERN ~RASAADJ~ 497
END

IF ~~ THEN BEGIN 3 // from:
  SAY #79186 /* ~Uh... You know that's a bear you're talking to, right?~ [OH79186] */
  IF ~~ THEN EXTERN ~WILSON~ 3
END

IF ~~ THEN BEGIN 4 // from:
  SAY #79187 /* ~Hey, <CHARNAME>—you realize you're talking to a bear, right?~ [OH79187] */
  IF ~~ THEN EXTERN ~WILSON~ 4
END

IF ~~ THEN BEGIN 5 // from:
  SAY #79188 /* ~I don't know if you're aware of this or not, <CHARNAME>, but you're currently carrying on a conversation with a bear.~ [OH79188] */
  IF ~~ THEN EXTERN ~WILSON~ 7
END

IF ~~ THEN BEGIN 6 // from:
  SAY #79227 /* ~You want a bear as your companion? Seriously?~ */
  IF ~~ THEN EXTERN ~OHRJOLST~ 8
  IF ~  IfValidForPartyDialogue("NALIA")
~ THEN EXTERN ~NALIAJ~ 322
END

IF ~~ THEN BEGIN 7 // from:
  SAY #80740 /* ~Aw, does he have to go? He's so CUTE.~ [OH80740] */
  IF ~~ THEN EXTERN ~WILSON~ 16
  IF ~  IfValidForPartyDialogue("KELDORN")
~ THEN EXTERN ~KELDORJ~ 258
END

IF ~~ THEN BEGIN 8 // from:
  SAY #74512 /* ~That's you. Making friends and influencing people.~ [OH74512] */
  IF ~~ THEN EXTERN ~DORN~ 1
  IF ~  InParty("MINSC")
~ THEN EXTERN ~MINSCJ~ 248
END

IF ~~ THEN BEGIN 9 // from:
  SAY #74525 /* ~Hear hear! I'm actually a bit surprised we haven't turned to stone yet.~ [OH74525] */
  IF ~~ THEN REPLY #74526 /* ~Let's go.~ */ EXIT
  IF ~~ THEN REPLY #74527 /* ~Did he hear that? I think he heard that—we should probably start running.~ */ EXIT
END

IF ~~ THEN BEGIN 10 // from:
  SAY #74587 /* ~Ummm... exactly how well is "well"?~ [OH74587] */
  IF ~~ THEN REPLY #74588 /* ~I've worked with Dorn before.~ */ EXTERN ~DORN~ 22
  IF ~~ THEN REPLY #74589 /* ~Well enough to know what I'm getting into.~ */ EXTERN ~DORN~ 20
  IF ~  IfValidForPartyDialogue("Korgan")
~ THEN EXTERN ~KORGANJ~ 230
  IF ~  IfValidForPartyDialogue("Imoen2")
~ THEN EXTERN ~IMOEN2J~ 52
END

IF ~~ THEN BEGIN 11 // from:
  SAY #74683 /* ~A wedding?! I LOVE WEDDINGS! I haven't been to a wedding in years! The last one had two fights and a whole pack of summoned dire wolves. It was so romantic! Although... this one probably won't be as much.~ [OH74683] */
  IF ~~ THEN EXTERN ~OHDDOOR1~ 1
  IF ~  InParty("VICONIA")
IfValidForPartyDialogue("VICONIA")
~ THEN EXTERN ~VICONIJ~ 408
END

IF ~~ THEN BEGIN 12 // from:
  SAY #74853 /* ~Don't be gross, <CHARNAME>!~ [OH74853] */
  IF ~~ THEN EXTERN ~DORNJ~ 319
END

IF ~~ THEN BEGIN 13 // from:
  SAY #75162 /* ~Yeesh! Who writes your dialogue? Baeloth?~ [OH75162] */
  IF ~~ THEN EXTERN ~OHDTRAGG~ 1
END

IF ~~ THEN BEGIN 14 // from:
  SAY #75224 /* ~Don't stress about it, Dorn. I'm sure you'll find a way to get out from under his thumb. Now, we were talking about something before we ran into those guys... oh yeah! So that w—~ [OH75224] */
  IF ~~ THEN EXIT
END

IF WEIGHT #3 /* Triggers after states #: 140 139 137 even though they appear after this state */
~  Global("OHD_GORGE_NTRJEX","OH5100",1)
~ THEN BEGIN 15 // from:
  SAY #75738 /* ~Forging through the branches of a giant tree hundreds of feet above the ground. This. Is. AWESOME.~ [OH75738] */
  IF ~~ THEN DO ~SetGlobal("OHD_GORGE_NTRJEX","OH5100",2)
~ EXIT
  IF ~  IfValidForPartyDialogue("hexxat")
~ THEN EXTERN ~HEXXATJ~ 2
END

IF ~~ THEN BEGIN 16 // from:
  SAY #75921 /* ~You're damn right you've heard that one before! I turn my back for five seconds and some leafy bint starts stealing my material? Ridiculous!~ [OH75921] */
  IF ~~ THEN EXTERN ~OHDYARR~ 27
END

IF WEIGHT #4 /* Triggers after states #: 140 139 137 even though they appear after this state */
~  Global("OHD_ritual_interjects","GLOBAL",1)
~ THEN BEGIN 17 // from:
  SAY #77502 /* ~I don't like this place. I mean it's okay, I guess, but I'd rather be out there. Way out there. Like no longer in Resurrection Gorge out there.~ [OH77502] */
  IF ~~ THEN DO ~SetGlobal("OHD_ritual_interjects","GLOBAL",2)
~ EXIT
  IF ~  IfValidForPartyDialogue("imoen2")
~ THEN EXTERN ~IMOEN2J~ 56
  IF ~  IfValidForPartyDialogue("rasaad")
~ THEN EXTERN ~RASAADJ~ 771
  IF ~  IfValidForPartyDialogue("korgan")
~ THEN EXTERN ~KORGANJ~ 236
  IF ~  IfValidForPartyDialogue("keldorn")
~ THEN EXTERN ~KELDORJ~ 266
  IF ~  IfValidForPartyDialogue("valygar")
~ THEN EXTERN ~VALYGARJ~ 129
END

IF ~~ THEN BEGIN 18 // from:
  SAY #74845 /* ~I think I preferred the last wedding I went to. I need to sit down for a minute. Oh, gross, there was blood there!~ [OH74845] */
  IF ~~ THEN EXTERN ~DORNJ~ 318
  IF ~  IfValidForPartyDialogue("EDWIN")
~ THEN EXTERN ~EDWINJ~ 200
  IF ~  IfValidForPartyDialogue("VICONIA")
~ THEN EXTERN ~VICONIJ~ 417
  IF ~  IfValidForPartyDialogue("KORGAN")
~ THEN EXTERN ~KORGANJ~ 241
END

IF WEIGHT #5 /* Triggers after states #: 140 139 137 even though they appear after this state */
~  Global("OHD_sexreactions","GLOBAL",1)
~ THEN BEGIN 19 // from:
  SAY #96643 /* ~I thought we had something. Obviously, I was wrong.~ */
  IF ~~ THEN DO ~SetGlobal("OHD_sexreactions","GLOBAL",2)
SetGlobal("NeeraRomanceActive","GLOBAL",3)
~ EXIT
  IF ~  IfValidForPartyDialogue("rasaad")
OR(2)
Global("RasaadRomanceActive","GLOBAL",1)
Global("RasaadRomanceActive","GLOBAL",2)
~ THEN DO ~SetGlobal("NeeraRomanceActive","GLOBAL",3)
~ EXTERN ~RASAADJ~ 772
  IF ~  IfValidForPartyDialogue("hexxat")
OR(2)
Global("HexxatRomanceActive","GLOBAL",1)
Global("HexxatRomanceActive","GLOBAL",2)
~ THEN DO ~SetGlobal("NeeraRomanceActive","GLOBAL",3)
~ EXTERN ~HEXXATJ~ 3
END

IF ~~ THEN BEGIN 20 // from:
  SAY #83797 /* ~Oh, barf. Get a stable, you two.~ [OH83797] */
  IF ~~ THEN EXTERN ~HEXXATJ~ 495
END

IF ~~ THEN BEGIN 21 // from:
  SAY #84080 /* ~Guess I'm lucky all this dust has my nose stuffed.~ [OH84080] */
  IF ~~ THEN EXTERN ~HEXXATJ~ 531
END

IF ~~ THEN BEGIN 22 // from:
  SAY #84500 /* ~Hey, stone face, why the long... no, no. It fell apart on me.~ [OH84500] */
  IF ~~ THEN EXTERN ~OHHSTONE~ 1
  IF ~  IfValidForPartyDialogue("viconia")
~ THEN EXTERN ~VICONIJ~ 426
END

IF ~~ THEN BEGIN 23 // from:
  SAY #84546 /* ~I'm so proud of you, <CHARNAME>.~ [OH84546] */
  IF ~~ THEN DO ~SetGlobal("OHH_stoneneera","OH7200",1)
~ EXIT
END

IF ~~ THEN BEGIN 24 // from:
  SAY #102367 /* ~I suppose you'd know, miss mind controlling vampire.~ */
  IF ~  !IfValidForPartyDialogue("Edwin")
!IfValidForPartyDialogue("Nalia")
!IfValidForPartyDialogue("Jan")
!IfValidForPartyDialogue("Aerie")
~ THEN EXIT
  IF ~  IfValidForPartyDialogue("Edwin")
~ THEN EXTERN ~EDWINJ~ 133
  IF ~  !IfValidForPartyDialogue("Edwin")
IfValidForPartyDialogue("Nalia")
~ THEN EXTERN ~NALIAJ~ 292
  IF ~  !IfValidForPartyDialogue("Edwin")
!IfValidForPartyDialogue("Nalia")
IfValidForPartyDialogue("Jan")
~ THEN EXTERN ~JANJ~ 172
  IF ~  !IfValidForPartyDialogue("Edwin")
!IfValidForPartyDialogue("Nalia")
!IfValidForPartyDialogue("Jan")
IfValidForPartyDialogue("Aerie")
~ THEN EXTERN ~AERIEJ~ 172
  IF ~  IfValidForPartyDialogue("neera")
IfValidForPartyDialogue("neera")
~ THEN GOTO 26
  IF ~  IfValidForPartyDialogue("neera")
IfValidForPartyDialogue("hexxat")
~ THEN EXTERN ~HEXXATJ~ 301
  IF ~  IfValidForPartyDialogue("neera")
IfValidForPartyDialogue("neera")
~ THEN GOTO 25
  IF ~  IfValidForPartyDialogue("neera")
IfValidForPartyDialogue("hexxat")
~ THEN EXTERN ~HEXXATJ~ 300
END

IF ~~ THEN BEGIN 25 // from: 24.7
  SAY #102369 /* ~My point is... uh. It's obvious, really. Isn't it?~ */
  IF ~  !IfValidForPartyDialogue("Edwin")
!IfValidForPartyDialogue("Nalia")
!IfValidForPartyDialogue("Jan")
!IfValidForPartyDialogue("Aerie")
~ THEN EXIT
  IF ~  IfValidForPartyDialogue("Edwin")
~ THEN EXTERN ~EDWINJ~ 133
  IF ~  !IfValidForPartyDialogue("Edwin")
IfValidForPartyDialogue("Nalia")
~ THEN EXTERN ~NALIAJ~ 292
  IF ~  !IfValidForPartyDialogue("Edwin")
!IfValidForPartyDialogue("Nalia")
IfValidForPartyDialogue("Jan")
~ THEN EXTERN ~JANJ~ 172
  IF ~  !IfValidForPartyDialogue("Edwin")
!IfValidForPartyDialogue("Nalia")
!IfValidForPartyDialogue("Jan")
IfValidForPartyDialogue("Aerie")
~ THEN EXTERN ~AERIEJ~ 172
  IF ~  IfValidForPartyDialogue("neera")
IfValidForPartyDialogue("neera")
~ THEN GOTO 26
  IF ~  IfValidForPartyDialogue("neera")
IfValidForPartyDialogue("hexxat")
~ THEN EXTERN ~HEXXATJ~ 301
END

IF ~~ THEN BEGIN 26 // from: 24.5 25.5
  SAY #102371 /* ~Why are— This isn't about me. What're we gonna do about mind-controlled guy here?~ */
  IF ~  !IfValidForPartyDialogue("Edwin")
!IfValidForPartyDialogue("Nalia")
!IfValidForPartyDialogue("Jan")
!IfValidForPartyDialogue("Aerie")
~ THEN EXIT
  IF ~  IfValidForPartyDialogue("Edwin")
~ THEN EXTERN ~EDWINJ~ 133
  IF ~  !IfValidForPartyDialogue("Edwin")
IfValidForPartyDialogue("Nalia")
~ THEN EXTERN ~NALIAJ~ 292
  IF ~  !IfValidForPartyDialogue("Edwin")
!IfValidForPartyDialogue("Nalia")
IfValidForPartyDialogue("Jan")
~ THEN EXTERN ~JANJ~ 172
  IF ~  !IfValidForPartyDialogue("Edwin")
!IfValidForPartyDialogue("Nalia")
!IfValidForPartyDialogue("Jan")
IfValidForPartyDialogue("Aerie")
~ THEN EXTERN ~AERIEJ~ 172
END

IF ~~ THEN BEGIN 27 // from:
  SAY #89463 /* ~Zaviak's great, but I think he got knocked on the head a few too many times in the Black Pits. He's our resident alchemist. We only use his potions as a last resort. His magic tends to make them go a little funny.~ [OH89463] */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 28 // from:
  SAY #87793 /* ~I—I'm in shock. I can't believe this. Oh, this isn't real. This CAN'T be real. Where did they go? We have to find them! We have to!~ [OH87793] */
  IF ~~ THEN REPLY #87794 /* ~I am so, so sorry, Neera. I will do what I can to make this right. You have my word.~ */ GOTO 29
  IF ~~ THEN REPLY #87795 /* ~We will, Neera. But let us hear the full story.~ */ GOTO 30
  IF ~~ THEN REPLY #87796 /* ~This place was a deathtrap. You should have seen it coming.~ */ GOTO 31
END

IF ~~ THEN BEGIN 29 // from: 28.0
  SAY #87797 /* ~Tha-thank you. But you can't make it right. Nothing can. I will kill those who did this. Telana, tell us what happened.~ [OH87797] */
  IF ~~ THEN EXTERN ~OHNTELAN~ 5
END

IF ~~ THEN BEGIN 30 // from: 28.1
  SAY #87798 /* ~Yes. Tell us what happened, Telana. I will kill whoever did this.~ [OH87798] */
  IF ~~ THEN EXTERN ~OHNTELAN~ 5
END

IF ~~ THEN BEGIN 31 // from: 28.2
  SAY #87799 /* ~WHAT?! You say that to me in the face of—of THIS? What is wrong with you? Why... wh-why would you even say that?~ [OH87799] */
  IF ~~ THEN EXTERN ~OHNTELAN~ 4
END

IF ~~ THEN BEGIN 32 // from:
  SAY #87804 /* ~What about Hayes? Was he here for the assault?~ [OH87804] */
  IF ~~ THEN EXTERN ~OHNTELAN~ 8
END

IF ~~ THEN BEGIN 33 // from:
  SAY #100258 /* ~If the others are alive, we will save them!~ */
  IF ~~ THEN EXTERN ~OHNTELAN~ 9
END

IF ~~ THEN BEGIN 34 // from:
  SAY #87806 /* ~I am so, so sorry, Telana. If he's alive, we'll save him.~ [OH87806] */
  IF ~~ THEN EXTERN ~OHNTELAN~ 9
END

IF ~~ THEN BEGIN 35 // from:
  SAY #87826 /* ~We need to go to Athkatla, find the Red Wizard lair, and burn it to the ground. We need to rescue everyone and make the Thayans pay with their lives.~ [OH87826] */
  IF ~~ THEN REPLY #87827 /* ~I agree, Neera, but we also need to think clearly.~ */ GOTO 36
  IF ~~ THEN REPLY #87828 /* ~That's all? What are we waiting for?~ */ GOTO 37
  IF ~~ THEN REPLY #87829 /* ~"We"? If I decide to do this, I don't want you tagging along.~ */ DO ~SetGlobal("NeeraRomanceActive","GLOBAL",3)
~ GOTO 40
END

IF ~~ THEN BEGIN 36 // from: 35.0
  SAY #87830 /* ~I'm thinking plenty clearly. I clearly think the Red Wizards must die hot, itchy deaths!~ [OH87830] */
  IF ~~ THEN GOTO 37
END

IF ~~ THEN BEGIN 37 // from: 35.1 36.0
  SAY #87831 /* ~What else can you tell us, Telana? What else do we need to know? Be quick!~ [OH87831] */
  IF ~~ THEN EXTERN ~OHNTELAN~ 14
END

IF ~~ THEN BEGIN 38 // from:
  SAY #87839 /* ~In time? How about NOW?~ [OH87839] */
  IF ~~ THEN REPLY #87840 /* ~You're right. We'll head there immediately.~ */ GOTO 39
  IF ~~ THEN REPLY #87841 /* ~We must marshal our resources. The Red Wizards are not to be taken lightly.~ */ GOTO 39
  IF ~~ THEN REPLY #87842 /* ~I call the shots, Neera. Remember that.~ */ GOTO 39
END

IF ~~ THEN BEGIN 39 // from: 38.0 38.1 38.2
  SAY #87843 /* ~I... I'm glad you're helping. Let's go. Even if they're protected against my magic, I will find a way to kill them. I'll strangle them with my bare hands if that's what it takes.~ [OH87843] */
  IF ~~ THEN EXIT
  IF ~  IfValidForPartyDialogue("Valygar")
~ THEN EXTERN ~VALYGARJ~ 132
  IF ~  IfValidForPartyDialogue("Dorn")
~ THEN EXTERN ~DORNJ~ 828
  IF ~  IfValidForPartyDialogue("Mazzy")
~ THEN EXTERN ~MAZZYJ~ 210
  IF ~  IfValidForPartyDialogue("Keldorn")
~ THEN EXTERN ~KELDORJ~ 287
  IF ~  IfValidForPartyDialogue("JAHEIRA")
~ THEN EXTERN ~JAHEIRAJ~ 550
END

IF ~~ THEN BEGIN 40 // from: 35.2
  SAY #87848 /* ~I don't need you, <CHARNAME>! I'll do this myself! ~ [OH87848] */
  IF ~~ THEN EXTERN ~OHNTELAN~ 16
END

IF ~~ THEN BEGIN 41 // from:
  SAY #88527 /* ~Fine!~ [OH88527] */
  IF ~~ THEN DO ~SetGlobal("KickedOut","LOCALS",1)
LeaveParty()
SetLeavePartyDialogueFile()
ChangeAIScript("",DEFAULT)
MoveToPointNoInterrupt([1384.1085])
Face(SW)
~ EXIT
END

IF ~~ THEN BEGIN 42 // from:
  SAY #87687 /* ~SOMEWHAT contagious? Thanks for the ringing endorsement, Telana.~ [OH87687] */
  IF ~~ THEN EXTERN ~OHNTELAN~ 34
END

IF ~~ THEN BEGIN 43 // from:
  SAY #87689 /* ~Hold it! You never told me you were gonna ask for references, <CHARNAME>!~ [OH87689] */
  IF ~~ THEN EXTERN ~OHNTELAN~ 35
END

IF ~~ THEN BEGIN 44 // from:
  SAY #87691 /* ~See?~ [OH87691] */
  IF ~~ THEN EXTERN ~OHNTELAN~ 36
END

IF ~~ THEN BEGIN 45 // from:
  SAY #93666 /* ~Pretty good, huh?~ [OH93666] */
  IF ~~ THEN EXTERN ~OHNTELAN~ 31
END

IF ~~ THEN BEGIN 46 // from:
  SAY #90306 /* ~It is. For now, anyway.~ [OH90306] */
  IF ~~ THEN EXTERN ~OHNTELAN~ 40
END

IF ~~ THEN BEGIN 47 // from:
  SAY #90314 /* ~It's true. I don't know what we would've done without you. Sorry if I seemed—different, before. I was just—SO angry.~ [OH90314] */
  IF ~~ THEN EXTERN ~OHNTELAN~ 42
END

IF ~~ THEN BEGIN 48 // from:
  SAY #90316 /* ~Right! And it's probably best we go our separate ways—those of us who can, anyway. No more herding wild mages. So much… so much for my brilliant plan. I guess that means I'm coming with you, <CHARNAME>.~ [OH90316] */
  IF ~~ THEN REPLY #90317 /* ~I wouldn't have it any other way.~ */ GOTO 49
  IF ~~ THEN REPLY #90318 /* ~In the future, perhaps, but not right now.~ */ GOTO 52
  IF ~~ THEN REPLY #90319 /* ~Not a chance, Neera. I've done enough for you already.~ */ DO ~SetGlobal("NeeraRomanceActive","GLOBAL",3)
~ GOTO 53
END

IF ~~ THEN BEGIN 49 // from: 48.0
  SAY #90320 /* ~Great! I—I have something for you. It's not much, but you might appreciate it.~ [OH90320] */
  IF ~~ THEN REPLY #90321 /* ~A mechanical bird. How marvelous. What does it do?~ */ DO ~GiveItemCreate("OHNMBIRD",Player1,1,0,0)
~ GOTO 50
  IF ~~ THEN REPLY #90322 /* ~What is this?!~ */ DO ~GiveItemCreate("OHNMBIRD",Player1,1,0,0)
~ GOTO 54
  IF ~~ THEN REPLY #90323 /* ~This claptrap pile of brass is a reward?~ */ DO ~GiveItemCreate("OHNMBIRD",Player1,1,0,0)
~ GOTO 55
END

IF ~~ THEN BEGIN 50 // from: 49.0 54.0 55.0
  SAY #90324 /* ~It's not the most useful gift. It sings—sometimes—if you can call it singing. ~ [OH90324] */
  IF ~~ THEN GOTO 51
END

IF ~~ THEN BEGIN 51 // from: 50.0
  SAY #90325 /* ~Knocktor helped me make it, so there may be some wild magic in there somewhere. Who knows how it works? But it's a gift. Think of it as gratitude with tiny brass wings!~ [OH90325] */
  IF ~~ THEN REPLY #90326 /* ~Thank you, Neera. It's great.~ */ GOTO 56
  IF ~~ THEN REPLY #90327 /* ~Hmm. Thanks, I guess.~ */ GOTO 56
  IF ~~ THEN REPLY #90328 /* ~In that case, I'll pawn it the first chance I get.~ */ GOTO 57
END

IF ~~ THEN BEGIN 52 // from: 48.1
  SAY #90333 /* ~Well, that's nice to hear, I guess. Not as nice as "Neera, you're great! What would I ever do without you?!" But it'll do for now. The others may head out soon, but... I think I'll stay here for a while.~ [OH90333] */
  IF ~~ THEN DO ~SetGlobal("KickedOut","LOCALS",1)
LeaveParty()
SetLeavePartyDialogueFile()
ChangeAIScript("",DEFAULT)
MoveToPointNoInterrupt([1384.1085])
Face(SW)
~ EXTERN ~OHNTELAN~ 43
END

IF ~~ THEN BEGIN 53 // from: 48.2
  SAY #90334 /* ~I should have expected you to say something like that. Well, jerk, if you change your mind, I'll be here in the camp for a while.~ [OH90334] */
  IF ~~ THEN DO ~SetGlobal("KickedOut","LOCALS",1)
LeaveParty()
SetLeavePartyDialogueFile()
ChangeAIScript("",DEFAULT)
MoveToPointNoInterrupt([1384.1085])
Face(SW)
~ EXTERN ~OHNTELAN~ 43
END

IF ~~ THEN BEGIN 54 // from: 49.1
  SAY #90335 /* ~A mechanical bird, obviously!~ [OH90335] */
  IF ~~ THEN GOTO 50
END

IF ~~ THEN BEGIN 55 // from: 49.2
  SAY #90336 /* ~Claptrap? Do you know what it took to make that thing? Well, I guess if you were expecting a magic sword or something, this could be seen as a letdown.~ [OH90336] */
  IF ~~ THEN GOTO 50
END

IF ~~ THEN BEGIN 56 // from: 51.0 51.1
  SAY #90337 /* ~You're welcome!~ [OH90337] */
  IF ~~ THEN EXTERN ~OHNTELAN~ 43
END

IF ~~ THEN BEGIN 57 // from: 51.2
  SAY #90338 /* ~Are you kidding? It's gratitude! You can't put a price on gratitude. Oh well. I won't tell you what to do with it. You shouldn't pawn it, though.~ [OH90338] */
  IF ~~ THEN EXTERN ~OHNTELAN~ 43
END

IF ~~ THEN BEGIN 58 // from:
  SAY #93410 /* ~If I were her, I'd hunt him down. Not that I'd say that to her face.~ [OH93410] */
  IF ~~ THEN EXIT
  IF ~  IfValidForPartyDialogue("Viconia")
~ THEN EXTERN ~VICONIJ~ 428
END

IF ~~ THEN BEGIN 59 // from:
  SAY #93412 /* ~Note to self: Viconia agrees with me. Hm. I'm probably wrong about something.~ [OH93412] */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 60 // from: 62.9
  SAY #88974 /* ~That's the spirit!~ [OH88974] */
  IF ~~ THEN DO ~ActionOverride("OHNRWBOU",Enemy())
~ EXIT
END

IF ~~ THEN BEGIN 61 // from:
  SAY #88975 /* ~Let us in. Now.~ [OH88975] */
  IF ~~ THEN EXTERN ~OHNRWBOU~ 3
END

IF ~~ THEN BEGIN 62 // from:
  SAY #88977 /* ~Say another word and I'll turn your insides into outsides. Please. Say another word.~ [OH88977] */
  IF ~  CheckStatGT(Player1,13,CHR)
~ THEN REPLY #88978 /* ~Listen to her. Run away now. This place is about to become a hole in the ground.~ */ DO ~SetGlobal("OHN_RWE_ENTRANCE","AR0700",1)
~ EXTERN ~OHNRWBOU~ 4
  IF ~  CheckStatLT(Player1,14,CHR)
~ THEN REPLY #88978 /* ~Listen to her. Run away now. This place is about to become a hole in the ground.~ */ EXTERN ~OHNRWBOU~ 5
  IF ~~ THEN REPLY #88979 /* ~Calm down, Neera... Listen. Let us in and we won't hurt you.~ */ EXTERN ~OHNRWBOU~ 5
  IF ~~ THEN REPLY #88980 /* ~Let me handle this, Neera. Now, you seem like a reasonable man. How much will it take to get us inside?~ */ EXTERN ~OHNRWBOU~ 6
  IF ~  Range(Player1,30)
OR(4)
Class(Player1,MAGE_ALL)
Class(Player1,BARD_ALL)
Class(Player1,CLERIC_ALL)
Class(Player1,DRUID_ALL)
HaveSpellParty(WIZARD_CHARM_PERSON)
~ THEN REPLY #88981 /* ~I've got this one, Neera. I'll charm him.~ */ DO ~RemoveSpell(WIZARD_CHARM_PERSON)
ClearAllActions()
StartCutSceneMode()
StartCutScene("OHNCUT08")
~ EXIT
  IF ~  Range(Player1,30)
OR(4)
Class(Player1,MAGE_ALL)
Class(Player1,BARD_ALL)
Class(Player1,CLERIC_ALL)
Class(Player1,DRUID_ALL)
HaveSpellParty(WIZARD_DIRE_CHARM)
!HaveSpellParty(WIZARD_CHARM_PERSON)
~ THEN REPLY #88981 /* ~I've got this one, Neera. I'll charm him.~ */ DO ~RemoveSpell(WIZARD_DIRE_CHARM)
ClearAllActions()
StartCutSceneMode()
StartCutScene("OHNCUT08")
~ EXIT
  IF ~  Range(Player1,30)
OR(4)
Class(Player1,MAGE_ALL)
Class(Player1,BARD_ALL)
Class(Player1,CLERIC_ALL)
Class(Player1,DRUID_ALL)
HaveSpellParty(WIZARD_DOMINATION)
!HaveSpellParty(WIZARD_DIRE_CHARM)
!HaveSpellParty(WIZARD_CHARM_PERSON)
~ THEN REPLY #88981 /* ~I've got this one, Neera. I'll charm him.~ */ DO ~RemoveSpell(WIZARD_DOMINATION)
ClearAllActions()
StartCutSceneMode()
StartCutScene("OHNCUT08")
~ EXIT
  IF ~  Range(Player1,30)
OR(4)
Class(Player1,MAGE_ALL)
Class(Player1,BARD_ALL)
Class(Player1,CLERIC_ALL)
Class(Player1,DRUID_ALL)
HaveSpellParty(CLERIC_CHARM_PERSON)
!HaveSpellParty(WIZARD_DOMINATION)
!HaveSpellParty(WIZARD_DIRE_CHARM)
!HaveSpellParty(WIZARD_CHARM_PERSON)
~ THEN REPLY #88981 /* ~I've got this one, Neera. I'll charm him.~ */ DO ~RemoveSpell(CLERIC_CHARM_PERSON)
ClearAllActions()
StartCutSceneMode()
StartCutScene("OHNCUT08")
~ EXIT
  IF ~  Range(Player1,30)
OR(4)
Class(Player1,MAGE_ALL)
Class(Player1,BARD_ALL)
Class(Player1,CLERIC_ALL)
Class(Player1,DRUID_ALL)
HaveSpellParty(CLERIC_MENTAL_DOMINATION)
!HaveSpellParty(CLERIC_CHARM_PERSON)
!HaveSpellParty(WIZARD_DOMINATION)
!HaveSpellParty(WIZARD_DIRE_CHARM)
!HaveSpellParty(WIZARD_CHARM_PERSON)
~ THEN REPLY #88981 /* ~I've got this one, Neera. I'll charm him.~ */ DO ~RemoveSpell(CLERIC_MENTAL_DOMINATION)
ClearAllActions()
StartCutSceneMode()
StartCutScene("OHNCUT08")
~ EXIT
  IF ~~ THEN REPLY #88982 /* ~He's said more than enough already.~ */ GOTO 60
END

IF WEIGHT #6 /* Triggers after states #: 140 139 137 even though they appear after this state */
~  Global("OHN_RWB_NAHAL","AR0700",1)
~ THEN BEGIN 63 // from:
  SAY #88984 /* ~I told him not to say another word.~ [OH88984] */
  IF ~~ THEN GOTO 64
END

IF ~~ THEN BEGIN 64 // from: 63.0 70.0
  SAY #93674 /* ~I didn't quite mean for THAT to happen, but... oh well.~ [OH93674] */
  IF ~~ THEN REPLY #88985 /* ~How did you do that?~ */ DO ~SetGlobal("OHN_RWB_NAHAL","AR0700",4)
~ GOTO 65
  IF ~~ THEN REPLY #88986 /* ~Neera! What—what were you thinking?~ */ DO ~SetGlobal("OHN_RWB_NAHAL","AR0700",4)
~ GOTO 67
  IF ~~ THEN REPLY #88987 /* ~I'm impressed. Onward.~ */ DO ~SetGlobal("OHN_RWB_NAHAL","AR0700",4)
~ EXIT
END

IF ~~ THEN BEGIN 65 // from: 64.0 68.1
  SAY #88988 /* ~Wild surge, duh. In we go.~ [OH88988] */
  IF ~~ THEN EXIT
END

IF WEIGHT #7 /* Triggers after states #: 140 139 137 even though they appear after this state */
~  Global("OHN_RWB_NAHAL","AR0700",2)
~ THEN BEGIN 66 // from:
  SAY #93675 /* ~I told him not to say another word.~ */
  IF ~~ THEN REPLY #93676 /* ~ I had him charmed! What in the Nine Hells are you thinking, Neera?~ */ DO ~SetGlobal("OHN_RWB_NAHAL","AR0700",4)
~ GOTO 67
  IF ~~ THEN REPLY #93677 /* ~He should have listened. Let's go.~ */ DO ~SetGlobal("OHN_RWB_NAHAL","AR0700",4)
~ EXIT
END

IF ~~ THEN BEGIN 67 // from: 64.1 66.0
  SAY #93678 /* ~I was thinking about Mironda, and Zaviak, and King Gramm. I was thinking about Abby, Connie, Alter, Divine, Chanticleer, Eevo, Lucy, and Nector and how they've no one to feed them now.~ [OH93678] */
  IF ~~ THEN GOTO 68
END

IF ~~ THEN BEGIN 68 // from: 67.0
  SAY #93679 /* ~I was THINKING I don't want these people charmed—I want them PUNISHED.~ [OH93679] */
  IF ~~ THEN REPLY #93680 /* ~I understand. But—try and save your energy for the wizards. We're going to need it.~ */ EXIT
  IF ~~ THEN REPLY #93681 /* ~Well, you're off to a good start. How did you do... that?~ */ GOTO 65
  IF ~~ THEN REPLY #93682 /* ~Fair enough. Let's go punish some people.~ */ EXIT
END

IF ~~ THEN BEGIN 69 // from:
  SAY #88992 /* ~Yeah, we really, REALLY don't care.~ [OH88992] */
  IF ~~ THEN DO ~SetGlobal("OHN_RWB_NAHAL","AR0700",3)
ClearAllActions()
StartCutSceneMode()
StartCutScene("OHNCUT07")
~ EXIT
END

IF WEIGHT #8 /* Triggers after states #: 140 139 137 even though they appear after this state */
~  Global("OHN_RWB_NAHAL","AR0700",3)
~ THEN BEGIN 70 // from:
  SAY #93683 /* ~Huh.~ [OH93683] */
  IF ~~ THEN GOTO 64
END

IF ~~ THEN BEGIN 71 // from:
  SAY #88222 /* ~Reggie and I have bonded over being banished. Watch it, though. He's got a bit of a temper.~ [OH88222] */
  IF ~~ THEN EXTERN ~OHNREGI~ 3
END

IF ~~ THEN BEGIN 72 // from:
  SAY #88226 /* ~Reginald gets angry very easily. Hayes didn't want him here at all on account of his temper. I thought changing his name from Ruglurr to Reginald would help, but—well, you can take the name out of the half-orc tribesman, but you can't take the half-orc tribesman out of the... uh... half-orc tribesman.~ [OH88226] */
  IF ~~ THEN EXTERN ~OHNREGI~ 8
END

IF ~~ THEN BEGIN 73 // from:
  SAY #89530 /* ~Huh. That's a new one.~ [OH89530] */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 74 // from:
  SAY #89547 /* ~AAAHHH!~ [OH89547] */
  IF ~~ THEN REPLY #89548 /* ~What's wrong, Neera? You startled me.~ */ GOTO 75
  IF ~~ THEN REPLY #89549 /* ~What?! What is it?~ */ GOTO 75
  IF ~~ THEN REPLY #89550 /* ~What in the Nine Hells are you screaming about?~ */ GOTO 75
END

IF ~~ THEN BEGIN 75 // from: 74.0 74.1 74.2
  SAY #89551 /* ~That snake just spoke like a man! Kill it! Kill it with knives!~ [OH89551] */
  IF ~  CheckStatGT(Player1,13,INT)
~ THEN REPLY #89552 /* ~Let's stay calm. You've probably seen dozens of animals speak. What if it's a polymorphed person?~ */ GOTO 77
  IF ~~ THEN REPLY #89553 /* ~Calm down, Neera. We shouldn't do anything rash.~ */ GOTO 76
  IF ~~ THEN REPLY #89554 /* ~Quiet. I want to hear what it has to say; it could be from the camp.~ */ GOTO 78
  IF ~~ THEN REPLY #89555 /* ~With gusto.~ */ DO ~AddJournalEntry(89598,INFO)
ActionOverride("ohnsnake",Enemy())
~ EXIT
END

IF ~~ THEN BEGIN 76 // from: 75.1
  SAY #89556 /* ~I... but... Snake! Snaaake!~ [OH89556] */
  IF ~~ THEN REPLY #89557 /* ~Right. But that's not an argument, just an observation.~ */ GOTO 78
  IF ~~ THEN REPLY #89558 /* ~I can't go around putting talking snakes to the sword just because you don't like them.~ */ GOTO 78
  IF ~~ THEN REPLY #89559 /* ~Well, I'm convinced. Die, serpent!~ */ DO ~AddJournalEntry(89598,INFO)
ActionOverride("ohnsnake",Enemy())
~ EXIT
END

IF ~~ THEN BEGIN 77 // from: 75.0 78.0
  SAY #89560 /* ~That's ridiculous! That's no polymorphed person. He's not screaming in terror about being unable to change himself back, for one thing.~ [OH89560] */
  IF ~~ THEN REPLY #89561 /* ~I think I'll speak with it all the same.~ */ GOTO 79
  IF ~~ THEN REPLY #89562 /* ~I'll make it scream for another reason, then. Die, serpent!~ */ DO ~AddJournalEntry(89598,INFO)
ActionOverride("ohnsnake",Enemy())
~ EXIT
END

IF ~~ THEN BEGIN 78 // from: 75.2 76.0 76.1
  SAY #89563 /* ~We have one rule at the refuge—no snakes! Actually, we have a lot of rules, but the "no snakes" one is pretty big. If this snake belongs to one of my people, I wasn't told about it.~ [OH89563] */
  IF ~  CheckStatGT(Player1,13,INT)
~ THEN REPLY #89564 /* ~This snake could be a polymorphed person, maybe even one of your own wild mages.~ */ GOTO 77
  IF ~~ THEN REPLY #89565 /* ~All the more reason to investigate.~ */ GOTO 79
  IF ~~ THEN REPLY #89566 /* ~Then you're right, it's probably dangerous. Let's kill it!~ */ DO ~AddJournalEntry(89598,INFO)
ActionOverride("ohnsnake",Enemy())
~ EXIT
END

IF ~~ THEN BEGIN 79 // from: 77.0 78.1
  SAY #89567 /* ~Suit yourself, but don't expect me to join you. I refuse to die just because you happen to be insanely curious about this talking snake.~ [OH89567] */
  IF ~~ THEN REPLY #89568 /* ~Why are you here, snake?~ */ EXTERN ~OHNSNAKE~ 2
  IF ~~ THEN REPLY #89569 /* ~Ho there, slither-britches! Are you human? Have you been transformed?~ */ EXTERN ~OHNSNAKE~ 1
  IF ~~ THEN REPLY #89570 /* ~You told me to stay out because death lay ahead, serpent. What did you mean?~ */ EXTERN ~OHNSNAKE~ 2
END

IF ~~ THEN BEGIN 80 // from:
  SAY #90260 /* ~Hey, I'm here too! Or at least I'm here right now. Do you remember me saving you from that witch?~ [OH90260] */
  IF ~~ THEN EXTERN ~OHNMERET~ 9
END

IF ~~ THEN BEGIN 81 // from:
  SAY #90280 /* ~I know we've got other things to deal with, but I feel responsible for her in a weird way. I'd really like to help her out.~ [OH90280] */
  IF ~~ THEN DO ~AddJournalEntry(94465,QUEST)
~ EXIT
  IF ~  IfValidForPartyDialogue("ANOMEN")
~ THEN EXTERN ~ANOMENJ~ 351
  IF ~  IfValidForPartyDialogue("VICONIA")
~ THEN EXTERN ~VICONIJ~ 429
  IF ~  IfValidForPartyDialogue("MINSC")
~ THEN EXTERN ~MINSCJ~ 258
  IF ~  IfValidForPartyDialogue("KELDORN")
~ THEN EXTERN ~KELDORJ~ 289
END

IF ~~ THEN BEGIN 82 // from:
  SAY #91749 /* ~We did a good thing, <CHARNAME>. Cute horse, too! Why didn't she want ME to wear the hairband, though?! Eh... I guess Telana's just better with kids than I am.~ [OH91749] */
  IF ~~ THEN DO ~EraseJournalEntry(94465)
EraseJournalEntry(94466)
AddJournalEntry(94467,QUEST_DONE)
~ EXIT
END

IF ~~ THEN BEGIN 83 // from:
  SAY #91702 /* ~Thanks, Mereth. I—I needed to hear that.~ [OH91702] */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 84 // from:
  SAY #93177 /* ~You wretched, eyeball-hurting, finger-smelling witch! Where are they? Why did you do it? Just tell me that. Why?~ [OH93177] */
  IF ~~ THEN EXTERN ~OHNLANNE~ 6
END

IF ~~ THEN BEGIN 85 // from:
  SAY #93180 /* ~I'm a half-elf, and you bloody well know it. You're avoiding my question.~ [OH93180] */
  IF ~~ THEN EXTERN ~OHNLANNE~ 7
END

IF ~~ THEN BEGIN 86 // from:
  SAY #93215 /* ~Gramm? No! Don't touch him, Lanneth. Don't hurt him, please! <CHARNAME>, listen to her.~ [OH93215] */
  IF ~~ THEN EXTERN ~OHNLANNE~ 24
END

IF ~~ THEN BEGIN 87 // from:
  SAY #93219 /* ~Gramm, STOP! STOP!! Your Majesty, I beg you, cease casting your spell! The cavalry has arrived. The castle has not fallen!~ [OH93219] */
  IF ~~ THEN EXTERN ~OHNKING~ 3
END

IF ~~ THEN BEGIN 88 // from:
  SAY #93221 /* ~Now's our chance, <CHARNAME>. Get the witch!~ [OH93221] */
  IF ~~ THEN DO ~ActionOverride("OHNLANNE",Enemy())
ActionOverride("OHNLANNE",Shout(151))
~ EXIT
END

IF ~~ THEN BEGIN 89 // from:
  SAY #93222 /* ~NOOO! Gramm! ~ [OH93222] */
  IF ~~ THEN EXTERN ~OHNLANNE~ 27
END

IF ~~ THEN BEGIN 90 // from:
  SAY #93110 /* ~Knocktor! I'm SO glad you're alive. What do we have to do to get you out of there?~ [OH93110] */
  IF ~~ THEN EXTERN ~OHNKNOCK~ 22
END

IF ~~ THEN BEGIN 91 // from:
  SAY #93112 /* ~You don't remember the sequence? Not at all? Come on, Knocktor, it's important!~ [OH93112] */
  IF ~~ THEN EXTERN ~OHNKNOCK~ 23
END

IF ~~ THEN BEGIN 92 // from:
  SAY #93116 /* ~It's so good to see you, Zaviak. I'm so glad you're alive and not—well, not in chunks. Can you help us figure out how to get you out?~ [OH93116] */
  IF ~~ THEN EXTERN ~OHNZAVIA~ 20
END

IF WEIGHT #9 /* Triggers after states #: 140 139 137 even though they appear after this state */
~  Global("OHN_FREE_MAGES_TALK","LOCALS",1)
~ THEN BEGIN 93 // from:
  SAY #98556 /* ~I know we've got other things to deal with, but I'd like to go back to the refuge for a bit. Obviously, we can't stay there, but I want to make sure everyone's all right before I decide my next move.~ */
  IF ~~ THEN DO ~SetGlobal("OHN_FREE_MAGES_TALK","LOCALS",2)
~ EXIT
END

IF ~~ THEN BEGIN 94 // from:
  SAY #88121 /* ~Poor "King" Gramm. He's a wild mage, all right, but he needs... other kinds of help. Telana and I saved him from a beating by some thugs at the Copper Coronet. That "we" stuff didn't go over well. Heh! Neither did the random color sprays.~ [OH88121] */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 95 // from:
  SAY #88202 /* ~What's gotten into Hayes? He's always been a little sullen, but the mage we were supposed to rescue just died! *sigh* I feel awful. For Daxus—for everything. I have a really bad feeling.~ [OH88202] */
  IF ~~ THEN REPLY #88203 /* ~He's probably upset and doesn't know what to say. I feel sorry for Daxus too, but we did all we could to save him.~ */ GOTO 96
  IF ~~ THEN REPLY #88204 /* ~Me too. If only we had come a few moments earlier.~ */ GOTO 96
  IF ~~ THEN REPLY #88205 /* ~Hayes is right. There's no use regretting things now.~ */ GOTO 96
END

IF WEIGHT #10 /* Triggers after states #: 140 139 137 even though they appear after this state */
~  Global("OHN_DAXUS_TALK","LOCALS",1)
Global("OHN_TELANA_PLOT","GLOBAL",5)
~ THEN BEGIN 96 // from: 95.0 95.1 95.2
  SAY #88206 /* ~I'm worried. The Order seemed to know we were here—did you hear the wizard at Delosar's say we were there "as promised"? Something's not right. We need to get back to Telana and tell her what happened.~ [OH88206] */
  IF ~~ THEN DO ~SetGlobal("OHN_DAXUS_TALK","LOCALS",2)
ActionOverride("OHNHAYES",EscapeAreaMove("AR2010",745,522,NE))
~ EXIT
END

IF ~~ THEN BEGIN 97 // from:
  SAY #87725 /* ~Don't mind Hayes. He plays the role of surly grandpa around here.~ [OH87725] */
  IF ~~ THEN EXTERN ~OHNHAYES~ 25
END

IF ~~ THEN BEGIN 98 // from:
  SAY #93255 /* ~We shouldn't waste our time with this. Let's kill Lanneth and free the wild mages. THEN we can figure out what to do with the slaves.~ [OH93255] */
  IF ~~ THEN REPLY #93256 /* ~These people need help just as much as the wild mages, Neera.~ */ GOTO 99
  IF ~~ THEN REPLY #93257 /* ~If we can clear this place of slaves and mercenaries, freeing the wild mages will be much easier. Besides, these people need help too.~ */ GOTO 101
  IF ~~ THEN REPLY #93258 /* ~I lead this group! Hush!~ */ GOTO 100
END

IF ~~ THEN BEGIN 99 // from: 98.0
  SAY #93259 /* ~THEY'RE not being dissected.~ [OH93259] */
  IF ~~ THEN REPLY #93260 /* ~Fine. Let's go.~ */ EXIT
  IF ~~ THEN REPLY #93261 /* ~Fine, but we still need to help them. Let's go.~ */ EXIT
END

IF ~~ THEN BEGIN 100 // from: 98.2
  SAY #93262 /* ~FINE.~ [OH93262] */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 101 // from: 98.1
  SAY #93263 /* ~You MIGHT be right. I mean, I GUESS you're right... Okay, you're right.~ [OH93263] */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 102 // from:
  SAY #91661 /* ~You're on a first-name basis with this guy? When did that happen? *sigh* You can consort with your shady contacts on your own time; I'll have no part of it.~ [OH91661] */
  IF ~~ THEN REPLY #91662 /* ~Very well, Neera. Let's go.~ */ EXIT
  IF ~~ THEN REPLY #91663 /* ~He may have some items that are of use to us, Neera.~ */ GOTO 103
  IF ~~ THEN REPLY #91664 /* ~I lead this group, Neera. I decide who we do business with.~ */ GOTO 104
END

IF ~~ THEN BEGIN 103 // from: 102.1
  SAY #91665 /* ~Like what? Slaves? Vials of wild mage blood? No thanks. If you insist on dealing with this hrasted scum, I'm done with you.~ [OH91665] */
  IF ~~ THEN REPLY #91666 /* ~You're right, Neera. I'm sorry. Let's go.~ */ EXIT
  IF ~~ THEN REPLY #91667 /* ~I lead this group, Neera.~ */ GOTO 104
END

IF ~~ THEN BEGIN 104 // from: 102.2 103.1
  SAY #91668 /* ~And I decide to leave this group on account of your terrible decisions. Goodbye!~ [OH91668] */
  IF ~~ THEN DO ~SetGlobal("KickedOut","LOCALS",1)
LeaveParty()
SetLeavePartyDialogueFile()
ChangeAIScript("",DEFAULT)
EscapeAreaMove("OH6200",1402,1151,SW)
~ EXIT
END

IF ~~ THEN BEGIN 105 // from:
  SAY #93684 /* ~No, we aren't!~ [OH93684] */
  IF ~~ THEN REPLY #93685 /* ~Yes. We are.~ */ GOTO 107
END

IF ~~ THEN BEGIN 106 // from:
  SAY #90289 /* ~You should have started with "neck" and ended with "navel," <CHARNAME>. Just something to consider next time you're making a dire threat.~ [OH90289] */
  IF ~~ THEN REPLY #93688 /* ~Thank you, Neera. I'll bear it in mind.~ */ EXTERN ~OHNGDUKE~ 24
END

IF ~~ THEN BEGIN 107 // from: 105.0
  SAY #90290 /* ~I thought we were here to shut this operation down!~ [OH90290] */
  IF ~~ THEN REPLY #90291 /* ~Hush, Neera. We can avoid more bloodshed this way.~ */ GOTO 109
  IF ~~ THEN REPLY #90292 /* ~You're right. Let's shut it down.~ */ GOTO 108
  IF ~~ THEN REPLY #90293 /* ~Be quiet, Neera! These merchants probably have items that would be of great use to me.~ */ GOTO 109
END

IF ~~ THEN BEGIN 108 // from: 107.1 111.0
  SAY #90294 /* ~Now we're talking. All right, everyone! It's time to fight.~ [OH90294] */
  IF ~~ THEN DO ~ActionOverride("OHNGDUKE",Enemy())
~ EXIT
END

IF ~~ THEN BEGIN 109 // from: 107.0 107.2
  SAY #90295 /* ~I have a better idea. Why don't we DONATE money to the Order of Eight Staves? That way we could avoid taxes and help the Red Wizards hunt wild mages all at once.~ [OH90295] */
  IF ~  CheckStatGT(Player1,15,CHR)
~ THEN REPLY #93689 /* ~Have some patience, Neera. We need to approach this strategically.~ */ DO ~SetGlobal("OHN_NEERA_VS_GUL","OH6300",1)
~ EXTERN ~OHNGDUKE~ 28
  IF ~  CheckStatLT(Player1,16,CHR)
~ THEN REPLY #93689 /* ~Have some patience, Neera. We need to approach this strategically.~ */ EXTERN ~OHNGDUKE~ 25
  IF ~~ THEN REPLY #93690 /* ~This man isn't one of the Order—and he may offer something we can use. Just—let me handle this.~ */ DO ~SetGlobal("OHN_NEERA_VS_GUL","OH6300",1)
~ EXTERN ~OHNGDUKE~ 25
  IF ~~ THEN REPLY #93691 /* ~There's one wild mage I'd like to hand over to them right now.~ */ EXTERN ~OHNGDUKE~ 25
END

IF ~~ THEN BEGIN 110 // from:
  SAY #90297 /* ~What are you, their secretary?~ [OH90297] */
  IF ~~ THEN EXTERN ~OHNGDUKE~ 27
END

IF ~~ THEN BEGIN 111 // from:
  SAY #90302 /* ~But he did. And now we get to kill the miserable blood merchant, right?~ [OH90302] */
  IF ~~ THEN GOTO 108
END

IF ~~ THEN BEGIN 112 // from:
  SAY #90303 /* ~They're right about that. All right, everyone. It's time to fight.~ [OH90303] */
  IF ~~ THEN EXTERN ~OHNGDUKE~ 24
END

IF ~~ THEN BEGIN 113 // from:
  SAY #98549 /* ~I have a better idea. It's time to fight!~ [OH98549] */
  IF ~~ THEN DO ~ActionOverride("OHNGDUKE",Enemy())
~ EXIT
END

IF ~~ THEN BEGIN 114 // from:
  SAY #98554 /* ~It's time to fight!~ [OH98554] */
  IF ~~ THEN DO ~ActionOverride("OHNGDUKE",Enemy())
~ EXIT
END

IF ~~ THEN BEGIN 115 // from:
  SAY #90738 /* ~No, we're—~ [OH90738] */
  IF ~~ THEN REPLY #90739 /* ~Let me handle this, Neera. I know you're angry, but these people aren't Red Wizards.~ */ EXTERN ~OHNFADEL~ 6
  IF ~~ THEN REPLY #90740 /* ~We're here to help—to help you to an early grave.~ */ EXTERN ~OHNFADEL~ 5
  IF ~~ THEN REPLY #90741 /* ~Must I remind you who leads this group, Neera? I will do the talking.~ */ EXTERN ~OHNFADEL~ 6
END

IF ~~ THEN BEGIN 116 // from:
  SAY #90829 /* ~Mironda! You're alive. Where are the others?! Are they alive too?~ [OH90829] */
  IF ~~ THEN EXTERN ~OHNMIRON~ 25
END

IF ~~ THEN BEGIN 117 // from:
  SAY #89535 /* ~Ha! One of our tricks worked. That ettin is just a scary illusion, but those gnolls don't know any better. They'll hightail it out of here and never come back!~ [OH89535] */
  IF ~~ THEN DO ~ClearAllActions()
StartCutSceneMode()
StartCutScene("OHNCUT41")
~ EXIT
END

IF ~~ THEN BEGIN 118 // from:
  SAY #88142 /* ~I know we're here on business, but can we watch a bit more?~ [OH88142] */
  IF ~~ THEN REPLY #88143 /* ~Why not?~ */ EXTERN ~OHNDAXUS~ 10
  IF ~~ THEN REPLY #88144 /* ~No. We have a task to do. Let's go.~ */ EXIT
END

IF ~~ THEN BEGIN 119 // from:
  SAY #88149 /* ~He's good! He is really good! Want to keep watching?~ [OH88149] */
  IF ~~ THEN REPLY #88150 /* ~We might as well.~ */ EXTERN ~OHNDAXUS~ 11
  IF ~~ THEN REPLY #88151 /* ~No, let's go talk to him.~ */ EXIT
END

IF ~~ THEN BEGIN 120 // from:
  SAY #88156 /* ~Hey! He's talking about the Hidden Refuge. In public, no less! That's our cue. Let's go get him.~ [OH88156] */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 121 // from:
  SAY #88169 /* ~Listen, we're trying to help you! Honest! You're in danger. The Red Wizards are rounding up the wild mages and doing terrible, awful, horrible... TERRIBLE things to us.~ [OH88169] */
  IF ~~ THEN EXTERN ~OHNDAXUS~ 15
END

IF WEIGHT #11 /* Triggers after states #: 140 139 137 even though they appear after this state */
~  Global("OHN_DAXUS_TALK","LOCALS",1)
Global("OHN_DAXUS_ESCAPES","GLOBAL",1)
~ THEN BEGIN 122 // from:
  SAY #98548 /* ~I'm worried. We need to get back to Telana and tell her what happened.~ [OH98548] */
  IF ~~ THEN DO ~SetGlobal("OHN_DAXUS_TALK","LOCALS",2)
~ EXIT
END

IF ~~ THEN BEGIN 123 // from:
  SAY #93382 /* ~Ha ha ha ha ha! Ha ha! Oh, Daxus! You are a blast to have along.~ [OH93382] */
  IF ~~ THEN REPLY #93383 /* ~I don't get it. What's so funny?~ */ GOTO 124
  IF ~~ THEN REPLY #93384 /* ~I agree. I suppose you've decided to stay with Telana, Daxus?~ */ EXTERN ~OHNDAXUS~ 20
END

IF ~~ THEN BEGIN 124 // from: 123.0
  SAY #93385 /* ~Really? You don't? It's just—Daxus is all blue, you know? Oh, so what's next, ya hilariously blue elf?~ [OH93385] */
  IF ~~ THEN EXTERN ~OHNDAXUS~ 21
END

IF ~~ THEN BEGIN 125 // from:
  SAY #87920 /* ~Wild magic wins again! ...If only it was always so good at winning.~ [OH87920] */
  IF ~~ THEN EXIT
  IF ~  IfValidForPartyDialogue("valygar")
~ THEN EXTERN ~VALYGARJ~ 134
END

IF ~~ THEN BEGIN 126 // from:
  SAY #93668 /* ~Hey! I'm standing RIGHT HERE, you know.~ [OH93668] */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 127 // from:
  SAY #87923 /* ~Nice shield, but you just gave Kirik good reason for a VERY rebellious adolescence.~ [OH87923] */
  IF ~~ THEN EXIT
  IF ~  IfValidForPartyDialogue("valygar")
~ THEN EXTERN ~VALYGARJ~ 134
END

IF ~~ THEN BEGIN 128 // from:
  SAY #102407 /* ~Uh, <CHARNAME>? Are you suuure you know what you're doing?~ */
  IF ~~ THEN EXTERN ~BODHI~ 2
  IF ~  IfValidForPartyDialogue("hexxat")
~ THEN EXTERN ~HEXXATJ~ 592
END

IF ~~ THEN BEGIN 129 // from:
  SAY #102312 /* ~That's a relief! Or... wait...~ */
  IF ~  !IfValidForPartyDialogue("Keldorn")
!IfValidForPartyDialogue("Yoshimo")
!IfValidForPartyDialogue("Jaheira")
!IfValidForPartyDialogue("Anomen")
!IfValidForPartyDialogue("Edwin")
~ THEN EXIT
  IF ~  IfValidForPartyDialogue("Keldorn")
~ THEN EXTERN ~KELDORJ~ 141
  IF ~  !IfValidForPartyDialogue("Keldorn")
IfValidForPartyDialogue("Yoshimo")
~ THEN EXTERN ~YOSHJ~ 61
  IF ~  !IfValidForPartyDialogue("Keldorn")
!IfValidForPartyDialogue("Yoshimo")
IfValidForPartyDialogue("Jaheira")
~ THEN EXTERN ~JAHEIRAJ~ 385
  IF ~  !IfValidForPartyDialogue("Keldorn")
!IfValidForPartyDialogue("Yoshimo")
!IfValidForPartyDialogue("Jaheira")
IfValidForPartyDialogue("Anomen")
~ THEN EXTERN ~ANOMENJ~ 212
  IF ~  !IfValidForPartyDialogue("Keldorn")
!IfValidForPartyDialogue("Yoshimo")
!IfValidForPartyDialogue("Jaheira")
!IfValidForPartyDialogue("Anomen")
IfValidForPartyDialogue("Edwin")
~ THEN EXTERN ~EDWINJ~ 64
END

IF ~~ THEN BEGIN 130 // from:
  SAY #102312 /* ~That's a relief! Or... wait...~ */
  IF ~  !IfValidForPartyDialogue("Keldorn")
!IfValidForPartyDialogue("Yoshimo")
!IfValidForPartyDialogue("Jaheira")
!IfValidForPartyDialogue("Anomen")
!IfValidForPartyDialogue("Edwin")
~ THEN EXIT
  IF ~  IfValidForPartyDialogue("Keldorn")
~ THEN EXTERN ~KELDORJ~ 141
  IF ~  !IfValidForPartyDialogue("Keldorn")
IfValidForPartyDialogue("Yoshimo")
~ THEN EXTERN ~YOSHJ~ 61
  IF ~  !IfValidForPartyDialogue("Keldorn")
!IfValidForPartyDialogue("Yoshimo")
IfValidForPartyDialogue("Jaheira")
~ THEN EXTERN ~JAHEIRAJ~ 385
  IF ~  !IfValidForPartyDialogue("Keldorn")
!IfValidForPartyDialogue("Yoshimo")
!IfValidForPartyDialogue("Jaheira")
IfValidForPartyDialogue("Anomen")
~ THEN EXTERN ~ANOMENJ~ 212
  IF ~  !IfValidForPartyDialogue("Keldorn")
!IfValidForPartyDialogue("Yoshimo")
!IfValidForPartyDialogue("Jaheira")
!IfValidForPartyDialogue("Anomen")
IfValidForPartyDialogue("Edwin")
~ THEN EXTERN ~EDWINJ~ 64
END

IF ~~ THEN BEGIN 131 // from:
  SAY #102312 /* ~That's a relief! Or... wait...~ */
  IF ~  !IfValidForPartyDialogue("Keldorn")
!IfValidForPartyDialogue("Yoshimo")
!IfValidForPartyDialogue("Jaheira")
!IfValidForPartyDialogue("Anomen")
!IfValidForPartyDialogue("Edwin")
~ THEN EXIT
  IF ~  IfValidForPartyDialogue("Keldorn")
~ THEN EXTERN ~KELDORJ~ 141
  IF ~  !IfValidForPartyDialogue("Keldorn")
IfValidForPartyDialogue("Yoshimo")
~ THEN EXTERN ~YOSHJ~ 61
  IF ~  !IfValidForPartyDialogue("Keldorn")
!IfValidForPartyDialogue("Yoshimo")
IfValidForPartyDialogue("Jaheira")
~ THEN EXTERN ~JAHEIRAJ~ 385
  IF ~  !IfValidForPartyDialogue("Keldorn")
!IfValidForPartyDialogue("Yoshimo")
!IfValidForPartyDialogue("Jaheira")
IfValidForPartyDialogue("Anomen")
~ THEN EXTERN ~ANOMENJ~ 212
  IF ~  !IfValidForPartyDialogue("Keldorn")
!IfValidForPartyDialogue("Yoshimo")
!IfValidForPartyDialogue("Jaheira")
!IfValidForPartyDialogue("Anomen")
IfValidForPartyDialogue("Edwin")
~ THEN EXTERN ~EDWINJ~ 64
END

IF ~~ THEN BEGIN 132 // from:
  SAY #102325 /* ~Suldanessellar is... gone? Just GONE?! How do you lose a city?!~ */
  IF ~  !IfValidForPartyDialogue("NALIA")
!IfValidForPartyDialogue("MINSC")
!IfValidForPartyDialogue("CERND")
~ THEN EXTERN ~C6ELHAN2~ 29
  IF ~  IfValidForPartyDialogue("NALIA")
~ THEN EXTERN ~NALIAJ~ 289
  IF ~  IfValidForPartyDialogue("MINSC")
!IfValidForPartyDialogue("NALIA")
~ THEN EXTERN ~MINSCJ~ 185
  IF ~  IfValidForPartyDialogue("CERND")
!IfValidForPartyDialogue("NALIA")
!IfValidForPartyDialogue("MINSC")
~ THEN EXTERN ~CERNDJ~ 122
  IF ~  IfValidForPartyDialogue("hexxat")
~ THEN EXTERN ~HEXXATJ~ 606
  IF ~  IfValidForPartyDialogue("rasaad")
~ THEN EXTERN ~RASAADJ~ 787
END

IF ~~ THEN BEGIN 133 // from:
  SAY #102325 /* ~Suldanessellar is... gone? Just GONE?! How do you lose a city?!~ */
  IF ~  !IfValidForPartyDialogue("NALIA")
!IfValidForPartyDialogue("MINSC")
!IfValidForPartyDialogue("CERND")
~ THEN EXTERN ~C6ELHAN2~ 29
  IF ~  IfValidForPartyDialogue("NALIA")
~ THEN EXTERN ~NALIAJ~ 289
  IF ~  IfValidForPartyDialogue("MINSC")
!IfValidForPartyDialogue("NALIA")
~ THEN EXTERN ~MINSCJ~ 185
  IF ~  IfValidForPartyDialogue("CERND")
!IfValidForPartyDialogue("NALIA")
!IfValidForPartyDialogue("MINSC")
~ THEN EXTERN ~CERNDJ~ 122
  IF ~  IfValidForPartyDialogue("hexxat")
~ THEN EXTERN ~HEXXATJ~ 607
  IF ~  IfValidForPartyDialogue("rasaad")
~ THEN EXTERN ~RASAADJ~ 788
END

IF ~~ THEN BEGIN 134 // from:
  SAY #102329 /* ~Even if you had, Bodhi, we'd have found you.~ */
  IF ~  !IfValidForPartyDialogue("Imoen2")
!IfValidForPartyDialogue("JAHEIRA")
!IfValidForPartyDialogue("ANOMEN")
!IfValidForPartyDialogue("HAERDALIS")
!IfValidForPartyDialogue("KORGAN")
!IfValidForPartyDialogue("MINSC")
~ THEN EXTERN ~C6BODHI~ 14
  IF ~  IfValidForPartyDialogue("JAHEIRA")
~ THEN EXTERN ~JAHEIRAJ~ 488
  IF ~  IfValidForPartyDialogue("ANOMEN")
!IfValidForPartyDialogue("JAHEIRA")
~ THEN EXTERN ~ANOMENJ~ 278
  IF ~  IfValidForPartyDialogue("HAERDALIS")
!IfValidForPartyDialogue("JAHEIRA")
!IfValidForPartyDialogue("ANOMEN")
~ THEN EXTERN ~HAERDAJ~ 128
  IF ~  IfValidForPartyDialogue("KORGAN")
!IfValidForPartyDialogue("JAHEIRA")
!IfValidForPartyDialogue("ANOMEN")
!IfValidForPartyDialogue("HAERDALIS")
~ THEN EXTERN ~KORGANJ~ 158
  IF ~  IfValidForPartyDialogue("MINSC")
!IfValidForPartyDialogue("JAHEIRA")
!IfValidForPartyDialogue("ANOMEN")
!IfValidForPartyDialogue("HAERDALIS")
!IfValidForPartyDialogue("KORGAN")
~ THEN EXTERN ~MINSCJ~ 184
  IF ~  IfValidForPartyDialogue("Imoen2")
!IfValidForPartyDialogue("MINSC")
!IfValidForPartyDialogue("JAHEIRA")
!IfValidForPartyDialogue("ANOMEN")
!IfValidForPartyDialogue("HAERDALIS")
!IfValidForPartyDialogue("KORGAN")
~ THEN EXTERN ~IMOEN2J~ 36
  IF ~  Global("OHR_rint_bodhi","GLOBAL",0)
InParty("rasaad")
IfValidForPartyDialogue("rasaad")
~ THEN DO ~SetGlobal("OHR_rint_bodhi","GLOBAL",1)
~ EXTERN ~RASAADJ~ 312
  IF ~  Global("OHD_dint_bodhi","GLOBAL",0)
InParty("Dorn")
IfValidForPartyDialogue("Dorn")
~ THEN DO ~SetGlobal("OHD_dint_bodhi","GLOBAL",1)
~ EXTERN ~DORNJ~ 16
  IF ~  Global("OHH_hint_bodhi","GLOBAL",0)
InParty("hexxat")
IfValidForPartyDialogue("hexxat")
~ THEN DO ~SetGlobal("OHH_hint_bodhi","GLOBAL",1)
~ EXTERN ~HEXXATJ~ 269
  IF ~  IfValidForPartyDialogue("hexxat")
~ THEN EXTERN ~HEXXATJ~ 610
  IF ~  IfValidForPartyDialogue("dorn")
~ THEN EXTERN ~DORNJ~ 839
END

IF ~~ THEN BEGIN 135 // from:
  SAY #102329 /* ~Even if you had, Bodhi, we'd have found you.~ */
  IF ~  !IfValidForPartyDialogue("Imoen2")
!IfValidForPartyDialogue("JAHEIRA")
!IfValidForPartyDialogue("ANOMEN")
!IfValidForPartyDialogue("HAERDALIS")
!IfValidForPartyDialogue("KORGAN")
!IfValidForPartyDialogue("MINSC")
~ THEN EXTERN ~C6BODHI~ 14
  IF ~  IfValidForPartyDialogue("JAHEIRA")
~ THEN EXTERN ~JAHEIRAJ~ 488
  IF ~  IfValidForPartyDialogue("ANOMEN")
!IfValidForPartyDialogue("JAHEIRA")
~ THEN EXTERN ~ANOMENJ~ 278
  IF ~  IfValidForPartyDialogue("HAERDALIS")
!IfValidForPartyDialogue("JAHEIRA")
!IfValidForPartyDialogue("ANOMEN")
~ THEN EXTERN ~HAERDAJ~ 128
  IF ~  IfValidForPartyDialogue("KORGAN")
!IfValidForPartyDialogue("JAHEIRA")
!IfValidForPartyDialogue("ANOMEN")
!IfValidForPartyDialogue("HAERDALIS")
~ THEN EXTERN ~KORGANJ~ 158
  IF ~  IfValidForPartyDialogue("MINSC")
!IfValidForPartyDialogue("JAHEIRA")
!IfValidForPartyDialogue("ANOMEN")
!IfValidForPartyDialogue("HAERDALIS")
!IfValidForPartyDialogue("KORGAN")
~ THEN EXTERN ~MINSCJ~ 184
  IF ~  IfValidForPartyDialogue("Imoen2")
!IfValidForPartyDialogue("MINSC")
!IfValidForPartyDialogue("JAHEIRA")
!IfValidForPartyDialogue("ANOMEN")
!IfValidForPartyDialogue("HAERDALIS")
!IfValidForPartyDialogue("KORGAN")
~ THEN EXTERN ~IMOEN2J~ 36
  IF ~  Global("OHR_rint_bodhi","GLOBAL",0)
InParty("rasaad")
IfValidForPartyDialogue("rasaad")
~ THEN DO ~SetGlobal("OHR_rint_bodhi","GLOBAL",1)
~ EXTERN ~RASAADJ~ 312
  IF ~  Global("OHD_dint_bodhi","GLOBAL",0)
InParty("Dorn")
IfValidForPartyDialogue("Dorn")
~ THEN DO ~SetGlobal("OHD_dint_bodhi","GLOBAL",1)
~ EXTERN ~DORNJ~ 16
  IF ~  Global("OHH_hint_bodhi","GLOBAL",0)
InParty("hexxat")
IfValidForPartyDialogue("hexxat")
~ THEN DO ~SetGlobal("OHH_hint_bodhi","GLOBAL",1)
~ EXTERN ~HEXXATJ~ 269
  IF ~  IfValidForPartyDialogue("hexxat")
~ THEN EXTERN ~HEXXATJ~ 611
  IF ~  IfValidForPartyDialogue("dorn")
~ THEN EXTERN ~DORNJ~ 840
END

IF ~~ THEN BEGIN 136 // from:
  SAY #102336 /* ~Ugh, I suppose we can't really let her smolder, right? Right?~ */
  IF ~~ THEN EXIT
  IF ~  IfValidForPartyDialogue("rasaad")
~ THEN EXTERN ~RASAADJ~ 792
  IF ~  IfValidForPartyDialogue("dorn")
~ THEN EXTERN ~DORNJ~ 842
END

IF WEIGHT #0 ~  Global("OH_UnderdarkComments","GLOBAL",1)
~ THEN BEGIN 137 // from:
  SAY #102298 /* ~Something tells me we're not in Brynnlaw anymore.~ */
  IF ~~ THEN DO ~SetGlobal("OH_UnderdarkComments","GLOBAL",2)
~ EXIT
  IF ~  IfValidForPartyDialogue("hexxat")
~ THEN EXTERN ~HEXXATJ~ 612
END

IF ~~ THEN BEGIN 138 // from:
  SAY #102300 /* ~Ooh, you won't have to wear your cloak! No daytime!~ */
  IF ~~ THEN EXIT
  IF ~  IfValidForPartyDialogue("neera")
~ THEN EXTERN ~HEXXATJ~ 613
END

IF WEIGHT #1 ~  Global("OH_tanner","AR0502",1)
~ THEN BEGIN 139 // from:
  SAY #102315 /* ~Ugh, the last time I smelled something that bad, I started telling a story I just realized is way more disgusting a story than I really want to tell. I hope it's just some dead bodies this time.~ */
  IF ~~ THEN DO ~SetGlobal("OH_tanner","AR0502",2)
~ EXIT
  IF ~  IfValidForPartyDialogue("hexxat")
~ THEN EXTERN ~HEXXATJ~ 614
END

IF WEIGHT #2 ~  Global("OH_Adalon","AR2102",1)
~ THEN BEGIN 140 // from:
  SAY #102332 /* ~<CHARNAME>!~ */
  IF ~~ THEN DO ~SetGlobal("OH_Adalon","AR2102",2)
~ EXIT
  IF ~  IfValidForPartyDialogue("dorn")
~ THEN EXTERN ~DORNJ~ 845
  IF ~  IfValidForPartyDialogue("hexxat")
~ THEN EXTERN ~HEXXATJ~ 615
  IF ~  IfValidForPartyDialogue("rasaad")
~ THEN EXTERN ~RASAADJ~ 795
END

IF WEIGHT #12 ~  Global("OHN_bgeeromance","GLOBAL",2)
~ THEN BEGIN 141 // from:
  SAY #90201 /* ~Can we talk a second, <CHARNAME>?~ [OH90201] */
  IF ~~ THEN REPLY #90202 /* ~What's on your mind?~ */ DO ~SetGlobal("OHN_bgeeromance","GLOBAL",3)
SetGlobal("NeeraLovetalks","GLOBAL",1)
RealSetGlobalTimer("NeeraLovetalksTimer","GLOBAL",5400)
~ GOTO 143
  IF ~~ THEN REPLY #90203 /* ~Of course, Neera. Talking to you is one of the great pleasures of my life.~ */ DO ~SetGlobal("OHN_bgeeromance","GLOBAL",3)
SetGlobal("NeeraLovetalks","GLOBAL",1)
RealSetGlobalTimer("NeeraLovetalksTimer","GLOBAL",5400)
~ GOTO 142
  IF ~~ THEN REPLY #90204 /* ~I have much to think about. Be quick with it.~ */ DO ~SetGlobal("OHN_bgeeromance","GLOBAL",3)
SetGlobal("NeeraLovetalks","GLOBAL",1)
RealSetGlobalTimer("NeeraLovetalksTimer","GLOBAL",5400)
~ GOTO 144
END

IF ~~ THEN BEGIN 142 // from: 141.1
  SAY #96077 /* ~I don't even know if you're joking.~ [OH96077] */
  IF ~~ THEN GOTO 143
END

IF ~~ THEN BEGIN 143 // from: 141.0 142.0 144.0
  SAY #90205 /* ~I—wanted to talk about the way we left things back on the Sword Coast.~ [OH90205] */
  IF ~~ THEN REPLY #90206 /* ~And how did we leave things?~ */ GOTO 145
  IF ~~ THEN REPLY #90207 /* ~Which things do you mean? I recall more than a few corpses, some piles of ash, and at least one empty barrel.~ */ GOTO 146
  IF ~~ THEN REPLY #90208 /* ~Oh. Let's not think too much about the past.~ */ GOTO 147
  IF ~~ THEN REPLY #90209 /* ~In that case, I don't think there's anything to discuss. Let's keep moving.~ */ DO ~SetGlobal("NeeraRomanceActive","GLOBAL",3)
~ GOTO 148
END

IF ~~ THEN BEGIN 144 // from: 141.2
  SAY #90210 /* ~I'll try not to take up too much of your oh-so-valuable time.~ [OH90210] */
  IF ~~ THEN GOTO 143
END

IF ~~ THEN BEGIN 145 // from: 143.0
  SAY #90211 /* ~I'm not sure; that's kind of why I brought it up.~ [OH90211] */
  IF ~~ THEN GOTO 150
END

IF ~~ THEN BEGIN 146 // from: 143.1
  SAY #90212 /* ~Ha! I remember that barrel. Not quite as rich as it once was, right? But that's not what I meant.~ [OH90212] */
  IF ~~ THEN REPLY #90213 /* ~Oh dear. This sounds serious.~ */ GOTO 150
  IF ~~ THEN REPLY #90214 /* ~What did you mean, then?~ */ GOTO 150
  IF ~~ THEN REPLY #90215 /* ~Oh. Let's not think too much about the past.~ */ GOTO 147
  IF ~~ THEN REPLY #90216 /* ~I know what you meant. Don't worry about it, Neera. Whatever was once between us is over.~ */ DO ~SetGlobal("NeeraRomanceActive","GLOBAL",3)
~ GOTO 148
END

IF ~~ THEN BEGIN 147 // from: 143.2 146.2
  SAY #90217 /* ~Right! I'm glad to be traveling with you again, but picking up where we left off would be hard... wherever that was.~ [OH90217] */
  IF ~~ THEN REPLY #90218 /* ~Then it's settled. A clean slate. Is there anything else?~ */ GOTO 151
  IF ~~ THEN REPLY #90219 /* ~Agreed. But you must have had a reason to bring this up.~ */ GOTO 151
  IF ~~ THEN REPLY #90220 /* ~I feel the same way. There is nothing between us.~ */ DO ~SetGlobal("NeeraRomanceActive","GLOBAL",3)
~ GOTO 149
END

IF ~~ THEN BEGIN 148 // from: 143.3 146.3 150.2 153.3
  SAY #90221 /* ~That's exactly what I was gonna say... Glad you said it first.~ [OH90221] */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 149 // from: 147.2 156.2
  SAY #90222 /* ~So we agree. Great. That's great. Glad we got that cleared up.~ [OH90222] */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 150 // from: 145.0 146.0 146.1
  SAY #90223 /* ~There's no easy way to say this. I just wanted you to know that... well, a lot's happened since the Sword Coast. For both of us.~ [OH90223] */
  IF ~~ THEN REPLY #90224 /* ~Yes. Did you have something particular in mind?~ */ GOTO 151
  IF ~~ THEN REPLY #90225 /* ~All right, who was he?!~ */ GOTO 152
  IF ~~ THEN REPLY #90226 /* ~Enough. Let's not waste more time on this.~ */ DO ~SetGlobal("NeeraRomanceActive","GLOBAL",3)
~ GOTO 148
END

IF ~~ THEN BEGIN 151 // from: 147.0 147.1 150.0
  SAY #90227 /* ~Actually, yes. I met someone.~ [OH90227] */
  IF ~~ THEN GOTO 153
END

IF ~~ THEN BEGIN 152 // from: 150.1
  SAY #90228 /* ~How did you know? Or—were you joking? Because it's true. I met someone.~ [OH90228] */
  IF ~~ THEN GOTO 153
END

IF ~~ THEN BEGIN 153 // from: 151.0 152.0
  SAY #90229 /* ~It's over now between me and him. Not that that means anything... I just thought you should know.~ [OH90229] */
  IF ~~ THEN REPLY #90230 /* ~I'm glad you told me, Neera. Really.~ */ GOTO 154
  IF ~~ THEN REPLY #90231 /* ~I don't really know what to say.~ */ GOTO 155
  IF ~~ THEN REPLY #90232 /* ~What?! Tell me about him. I need to know.~ */ GOTO 156
  IF ~~ THEN REPLY #90234 /* ~So that's it? Just one? Good thing I'm not keeping score.~ */ DO ~SetGlobal("NeeraRomanceActive","GLOBAL",3)
~ GOTO 148
  IF ~~ THEN REPLY #90233 /* ~You have to be joking. No? Then that's it. We won't discuss this—or anything like this—ever again.~ */ GOTO 157
END

IF ~~ THEN BEGIN 154 // from: 153.0 156.0
  SAY #90235 /* ~Really? Good. Let's get moving. Ah! And I thought my first wild surge was awkward. Ha ha!~ [OH90235] */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 155 // from: 153.1 156.1
  SAY #90236 /* ~Sorry for making this as awkward as possible. Don't worry. You don't need to say anything!~ [OH90236] */
  IF ~~ THEN REPLY #90237 /* ~Thank you for letting me know, Neera. Let's go.~ */ EXIT
  IF ~~ THEN REPLY #90238 /* ~Then I won't. Let's move on.~ */ EXIT
  IF ~~ THEN REPLY #90239 /* ~I won't. Don't ever expect a kind word from me again.~ */ DO ~SetGlobal("NeeraRomanceActive","GLOBAL",3)
~ GOTO 158
END

IF ~~ THEN BEGIN 156 // from: 153.2
  SAY #90240 /* ~What good would that do? Please, <CHARNAME>, just leave it alone. I'm sorry I mentioned it.~ [OH90240] */
  IF ~~ THEN REPLY #90241 /* ~Very well. I suppose I'm glad you told me.~ */ GOTO 154
  IF ~~ THEN REPLY #90242 /* ~What am I supposed to say?~ */ GOTO 155
  IF ~~ THEN REPLY #90243 /* ~That's it, then. This conversation is over.~ */ DO ~SetGlobal("NeeraRomanceActive","GLOBAL",3)
~ GOTO 149
END

IF ~~ THEN BEGIN 157 // from: 153.4
  SAY #90244 /* ~Yes, because you'd automatically lose ten points for being a terrible person. Look, I'm sorry I brought this up. Let's just get going.~ [OH90244] */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 158 // from: 155.2
  SAY #90245 /* ~I won't expect anything at all from you. Let's move on. This place is boring.~ [OH90245] */
  IF ~~ THEN EXIT
END

IF WEIGHT #13 ~  Global("NeeraLovetalks","GLOBAL",2)
~ THEN BEGIN 159 // from:
  SAY #89873 /* ~So... You arrived in Amn recently? This Jon Irenicus kidnapped you? That couldn't have been fun.~ [OH89873] */
  IF ~~ THEN REPLY #89874 /* ~It wasn't. But I'm free now. I'd rather not dwell on it.~ */ DO ~IncrementGlobal("NeeraLovetalks","GLOBAL",1)
RealSetGlobalTimer("NeeraLovetalksTimer","GLOBAL",5400)
~ GOTO 160
  IF ~~ THEN REPLY #89876 /* ~I was imprisoned and tortured. No, it wasn't fun.~ */ DO ~IncrementGlobal("NeeraLovetalks","GLOBAL",1)
RealSetGlobalTimer("NeeraLovetalksTimer","GLOBAL",5400)
~ GOTO 161
  IF ~~ THEN REPLY #89878 /* ~There was a bit of imprisonment and torture. I've endured worse.~ */ DO ~IncrementGlobal("NeeraLovetalks","GLOBAL",1)
RealSetGlobalTimer("NeeraLovetalksTimer","GLOBAL",5400)
~ GOTO 161
END

IF ~~ THEN BEGIN 160 // from: 159.0
  SAY #89880 /* ~Understandable! The thought of being imprisoned... brrr!~ [OH89880] */
  IF ~~ THEN GOTO 162
END

IF ~~ THEN BEGIN 161 // from: 159.1 159.2
  SAY #89881 /* ~Oh, gods. I'm so, so sorry.~ [OH89881] */
  IF ~~ THEN GOTO 162
END

IF ~~ THEN BEGIN 162 // from: 160.0 161.0
  SAY #89883 /* ~You've had a taste of what I'm most afraid of—being taken by a crazy wizard who wants to tear you apart because of what you are. Not even who you are. WHAT you are. Know what I mean?~ [OH89883] */
  IF ~~ THEN REPLY #89884 /* ~Intimately. It's a terrible thing, being treated as if what you think and feel is of no consequence.~ */ GOTO 166
  IF ~~ THEN REPLY #89886 /* ~You'd prefer evil wizards torture you because of your quick wit or troubled childhood?~ */ GOTO 167
  IF ~~ THEN REPLY #89887 /* ~Not really. Care to explain?~ */ GOTO 163
  IF ~~ THEN REPLY #89889 /* ~No. Nor do I care to.~ */ DO ~SetGlobal("NeeraRomanceActive","GLOBAL",3)
~ GOTO 164
END

IF ~~ THEN BEGIN 163 // from: 162.2 167.0
  SAY #89890 /* ~The Red Wizards don't even think of wild mages as people. We're more like books they think they'll just open up and then toss aside.~ [OH89890] */
  IF ~~ THEN GOTO 165
END

IF ~~ THEN BEGIN 164 // from: 162.3
  SAY #89892 /* ~Oh. Good. I don't care to tell you.~ [OH89892] */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 165 // from: 163.0 166.0
  SAY #89893 /* ~I want the world to know that I CAN'T be tossed aside. That I matter. Don't you?~ [OH89893] */
  IF ~~ THEN REPLY #89895 /* ~I don't think the whole world need know. I'd be happy to make my mark on some small corner of Faerûn.~ */ GOTO 168
  IF ~~ THEN REPLY #89897 /* ~Absolutely. I think I'd die if I didn't make my mark on the world.~ */ GOTO 169
  IF ~~ THEN REPLY #89898 /* ~No. I know that I matter. That is enough for me.~ */ GOTO 170
  IF ~~ THEN REPLY #89900 /* ~But you CAN be tossed aside. As can I. The world doesn't care about either of us.~ */ GOTO 171
END

IF ~~ THEN BEGIN 166 // from: 162.0
  SAY #89902 /* ~Exactly!~ [OH89902] */
  IF ~~ THEN GOTO 165
END

IF ~~ THEN BEGIN 167 // from: 162.1
  SAY #89904 /* ~Ha ha! That's it, in a way.~ [OH89904] */
  IF ~~ THEN GOTO 163
END

IF ~~ THEN BEGIN 168 // from: 165.0
  SAY #89905 /* ~You've already done that! You're right, though. That's all you really need.~ [OH89905] */
  IF ~~ THEN GOTO 173
END

IF ~~ THEN BEGIN 169 // from: 165.1
  SAY #89907 /* ~Usually, I'm pretty sure I'm gonna die no matter what. But I know exactly what you're saying.~ [OH89907] */
  IF ~~ THEN GOTO 173
END

IF ~~ THEN BEGIN 170 // from: 165.2
  SAY #89909 /* ~I know I matter, don't get me wrong. I just want—other people to know, too.~ [OH89909] */
  IF ~~ THEN GOTO 172
END

IF ~~ THEN BEGIN 171 // from: 165.3
  SAY #89910 /* ~There's a cheery thought. You're not big with the moral support, are you?~ [OH89910] */
  IF ~~ THEN GOTO 172
END

IF ~~ THEN BEGIN 172 // from: 170.0 171.0
  SAY #89911 /* ~But I get what you're saying. Maybe you're right. MAYBE. Enough chitchat, though. Let's move.~ [OH89911] */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 173 // from: 168.0 169.0
  SAY #89912 /* ~I guess that makes us peas in a pod—an enormous pod, obviously, with multiple bedrooms, an outhouse, and a wood-burning stove.~ [OH89912] */
  IF ~~ THEN REPLY #89913 /* ~I like the way you think. On we go, my fellow pod person.~ */ EXIT
  IF ~~ THEN REPLY #89914 /* ~How about just one bedroom?~ */ GOTO 174
  IF ~~ THEN REPLY #89915 /* ~That sounds lovely. Let's go find some seeds.~ */ EXIT
  IF ~~ THEN REPLY #89916 /* ~If you say so, Neera. Let's get going.~ */ EXIT
END

IF ~~ THEN BEGIN 174 // from: 173.1
  SAY #89917 /* ~I said we were peas in a pod, not rabbits in a... whatever rabbits live in! You're my friend, nothing more. Conversation over!~ [OH89917] */
  IF ~~ THEN EXIT
END

IF WEIGHT #14 ~  Global("NeeraLovetalks","GLOBAL",4)
~ THEN BEGIN 175 // from:
  SAY #89143 /* ~Look at all these buildings and people! Baldur's Gate was huge, but this place makes it look like my hamlet back in the High Forest.~ [OH89143] */
  IF ~~ THEN REPLY #89144 /* ~Impressive, isn't it?~ */ DO ~IncrementGlobal("NeeraLovetalks","GLOBAL",1)
RealSetGlobalTimer("NeeraLovetalksTimer","GLOBAL",5400)
~ GOTO 176
  IF ~~ THEN REPLY #89145 /* ~Imagine how it looks to me. I grew up in a library.~ */ DO ~IncrementGlobal("NeeraLovetalks","GLOBAL",1)
RealSetGlobalTimer("NeeraLovetalksTimer","GLOBAL",5400)
~ GOTO 179
  IF ~~ THEN REPLY #89146 /* ~It's not so impressive. Waterdeep and Calimport are bigger.~ */ DO ~IncrementGlobal("NeeraLovetalks","GLOBAL",1)
RealSetGlobalTimer("NeeraLovetalksTimer","GLOBAL",5400)
~ GOTO 178
END

IF ~~ THEN BEGIN 176 // from: 175.0
  SAY #89147 /* ~Very!~ [OH89147] */
  IF ~~ THEN GOTO 177
END

IF ~~ THEN BEGIN 177 // from: 176.0 178.0 179.0
  SAY #89148 /* ~There seems to be no end to the things you can do. Not like the High Forest. I mean, there WAS lots to do, but most of it was pretty dull. There weren't all these people milling around.~ [OH89148] */
  IF ~~ THEN REPLY #89149 /* ~I wonder if the city is really any less lonely.~ */ GOTO 181
  IF ~  OR(2)
Class(Player1,DRUID_ALL)
Class(Player1,RANGER_ALL)
~ THEN REPLY #89150 /* ~That doesn't sound too terrible. I'm very much at home in the wilds.~ */ GOTO 183
  IF ~~ THEN REPLY #89151 /* ~You don't talk much about the High Forest. It was lonely?~ */ GOTO 182
  IF ~~ THEN REPLY #89152 /* ~I'm sure that's true. But come, we have much to do.~ */ GOTO 180
END

IF ~~ THEN BEGIN 178 // from: 175.2
  SAY #89153 /* ~I forgot how cosmopolitan you are, what with all those maps the monks at Candlekeep made you study. I'm not saying Athkatla's the biggest city ever. But it's bigger than anything I've ever seen.~ [OH89153] */
  IF ~~ THEN GOTO 177
END

IF ~~ THEN BEGIN 179 // from: 175.1
  SAY #89154 /* ~I forgot you're from Candlekeep. Athkatla must look just as big to you, if not bigger.~ [OH89154] */
  IF ~~ THEN GOTO 177
END

IF ~~ THEN BEGIN 180 // from: 177.3 182.3 187.3
  SAY #89155 /* ~Sure, sure. On we go.~ [OH89155] */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 181 // from: 177.0
  SAY #89156 /* ~It would be if you weren't traveling with a bunch of powerful, amusing companions. But a different kind of lonely from what you feel in the High Forest.~ [OH89156] */
  IF ~~ THEN GOTO 182
END

IF ~~ THEN BEGIN 182 // from: 177.2 181.0 183.0
  SAY #89157 /* ~You could doze off there, wake up, and not know where you were or how long you'd been asleep. It was like the rest of the world had stopped. The trees and animals were still there, obviously. But they never paid much attention... until I started accidentally burning things down, of course. It was the purest kind of lonely.~ [OH89157] */
  IF ~~ THEN REPLY #89158 /* ~And was feeling that way good or bad?~ */ GOTO 185
  IF ~~ THEN REPLY #89159 /* ~That doesn't sound terrible. Except for the bit about burning things down.~ */ GOTO 186
  IF ~~ THEN REPLY #89160 /* ~I think I'd rather awake in a keep, with a loving spouse, a loyal hound, and some servants.~ */ GOTO 184
  IF ~~ THEN REPLY #89161 /* ~Of course. Well, we should get moving.~ */ GOTO 180
END

IF ~~ THEN BEGIN 183 // from: 177.1
  SAY #89162 /* ~You'd have loved the High Forest, then.~ [OH89162] */
  IF ~~ THEN GOTO 182
END

IF ~~ THEN BEGIN 184 // from: 182.2
  SAY #89163 /* ~Domestic bliss, eh? Not my cup of tea. I don't even like tea—and bliss is probably overrated. Let's go.~ [OH89163] */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 185 // from: 182.0
  SAY #89164 /* ~Neither entirely. More good than bad, I think.~ [OH89164] */
  IF ~~ THEN GOTO 187
END

IF ~~ THEN BEGIN 186 // from: 182.1
  SAY #89165 /* ~It wasn't too bad. More good than bad. I think.~ [OH89165] */
  IF ~~ THEN GOTO 187
END

IF ~~ THEN BEGIN 187 // from: 185.0 186.0
  SAY #89166 /* ~I was banished because I didn't fit in. Well, that and burning things. But I DID fit in, in a way. That pure kind of lonely, that solitude—I always think about that. Want it. Good or bad, it's who I am.~ [OH89166] */
  IF ~~ THEN REPLY #89167 /* ~Is it?~ */ GOTO 188
  IF ~~ THEN REPLY #89168 /* ~I think I understand. Part of me feels the same way. Only a part, though.~ */ GOTO 189
  IF ~~ THEN REPLY #89169 /* ~What if you were to fall in love?~ */ GOTO 190
  IF ~~ THEN REPLY #89170 /* ~Interesting. I'll have to think about that. Ready to move?~ */ GOTO 180
END

IF ~~ THEN BEGIN 188 // from: 187.0
  SAY #89171 /* ~It is right now. Who knows how the Neera of the future will think?~ [OH89171] */
  IF ~~ THEN REPLY #89172 /* ~We'll find out.~ */ EXIT
  IF ~~ THEN REPLY #89173 /* ~Indeed. Onward.~ */ EXIT
END

IF ~~ THEN BEGIN 189 // from: 187.1
  SAY #89174 /* ~Maybe it's only a part of me, too. Like my stomach, except it wants solitude and not a sandwich. Or maybe it wants solitude AND a sandwich. Oh, now I'm just making things up. Let's get moving, yes?~ [OH89174] */
  IF ~~ THEN REPLY #89175 /* ~Yes. We have much to do, oh child of the woods.~ */ EXIT
  IF ~~ THEN REPLY #89176 /* ~Indeed. Onward.~ */ EXIT
END

IF ~~ THEN BEGIN 190 // from: 187.2
  SAY #96079 /* ~IF it happened, I guess I wouldn't want solitude so much. Who knows what the Neera of tomorrow will think.~ [OH96079] */
  IF ~~ THEN REPLY #89172 /* ~We'll find out.~ */ EXIT
  IF ~~ THEN REPLY #89173 /* ~Indeed. Onward.~ */ EXIT
END

IF WEIGHT #15 ~  Global("NeeraLovetalks","GLOBAL",6)
~ THEN BEGIN 191 // from:
  SAY #97943 /* ~Life on the road is great, but it makes having friends harder. Before you came along, Telana and I were thick as thieves. Really fat thieves!~ [OH97943] */
  IF ~~ THEN REPLY #98079 /* ~I don't think you know the proper meaning of the phrase "thick as thieves."~ */ DO ~IncrementGlobal("NeeraLovetalks","GLOBAL",1)
RealSetGlobalTimer("NeeraLovetalksTimer","GLOBAL",5400)
~ GOTO 192
  IF ~~ THEN REPLY #98080 /* ~You aren't so close now?~ */ DO ~IncrementGlobal("NeeraLovetalks","GLOBAL",1)
RealSetGlobalTimer("NeeraLovetalksTimer","GLOBAL",5400)
~ GOTO 193
  IF ~~ THEN REPLY #98081 /* ~You miss her, I take it.~ */ DO ~IncrementGlobal("NeeraLovetalks","GLOBAL",1)
RealSetGlobalTimer("NeeraLovetalksTimer","GLOBAL",5400)
~ GOTO 194
END

IF ~~ THEN BEGIN 192 // from: 191.0
  SAY #97944 /* ~Do you know the proper meaning of "go fly a kite"? As I was saying…~ [OH97944] */
  IF ~~ THEN GOTO 195
END

IF ~~ THEN BEGIN 193 // from: 191.1
  SAY #97945 /* ~No. Even when we're together, it's... different. ~ [OH97945] */
  IF ~~ THEN GOTO 195
END

IF ~~ THEN BEGIN 194 // from: 191.2
  SAY #97946 /* ~I do sometimes. But not as much as I'd have thought.~ [OH97946] */
  IF ~~ THEN GOTO 195
END

IF ~~ THEN BEGIN 195 // from: 192.0 193.0 194.0
  SAY #97947 /* ~If I had to decide, I think I'm probably better at being on the road than I am at being a friend. I don't necessarily WANT it to be that way, but there you have it.~ [OH97947] */
  IF ~~ THEN REPLY #98082 /* ~I don't think friendship and adventuring are mutually exclusive, Neera.~ */ GOTO 196
  IF ~~ THEN REPLY #98083 /* ~Why do you feel that way?~ */ GOTO 197
  IF ~~ THEN REPLY #98084 /* ~Friendship is a sacrifice adventurers have to make.~ */ GOTO 198
END

IF ~~ THEN BEGIN 196 // from: 195.0
  SAY #97948 /* ~Aren't they? Maybe you're right. I mean, you're a friend—or at least friendly... ~ [OH97948] */
  IF ~~ THEN GOTO 200
END

IF ~~ THEN BEGIN 197 // from: 195.1
  SAY #97949 /* ~I've... never really had a lasting friendship. I've always driven my friends away. I'm pretty good at wandering about aimlessly, though. But hey, we're friends...~ [OH97949] */
  IF ~~ THEN GOTO 200
END

IF ~~ THEN BEGIN 198 // from: 195.2
  SAY #97950 /* ~Yeah. Friendship, frequent baths, and—well, other things, too.~ [OH97950] */
  IF ~~ THEN GOTO 199
END

IF ~~ THEN BEGIN 199 // from: 198.0 201.0 202.0 203.0
  SAY #97951 /* ~Anyway, the road calls. Off we go.~ [OH97951] */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 200 // from: 196.0 197.0
  SAY #97952 /* ~Right?~ [OH97952] */
  IF ~~ THEN REPLY #98085 /* ~Yes, of course!~ */ GOTO 201
  IF ~~ THEN REPLY #98086 /* ~Am I your friend? I like to think I'm... something like that.~ */ GOTO 202
  IF ~~ THEN REPLY #98087 /* ~No, Neera. We are companions. Friendship will come later, if at all.~ */ DO ~SetGlobal("NeeraRomanceActive","GLOBAL",3)
~ EXIT
END

IF ~~ THEN BEGIN 201 // from: 200.0
  SAY #97953 /* ~We're friends? Good! Glad to hear it, for the most part. I mean—yes, glad to hear it!~ [OH97953] */
  IF ~~ THEN GOTO 199
END

IF ~~ THEN BEGIN 202 // from: 200.1
  SAY #97954 /* ~Yes! SOMETHING like that. Glad to hear it.~ [OH97954] */
  IF ~~ THEN GOTO 199
END

IF ~~ THEN BEGIN 203 // from:
  SAY #97955 /* ~Fine! I knew you'd make a lousy Telana replacement.~ [OH97955] */
  IF ~~ THEN GOTO 199
END

IF WEIGHT #16 ~  Global("NeeraLovetalks","GLOBAL",8)
~ THEN BEGIN 204 // from:
  SAY #97956 /* ~Darn it! My last wild surge did something... odd to my dry rations.~ [OH97956] */
  IF ~~ THEN REPLY #98088 /* ~What did it do?~ */ DO ~IncrementGlobal("NeeraLovetalks","GLOBAL",1)
RealSetGlobalTimer("NeeraLovetalksTimer","GLOBAL",5400)
~ GOTO 205
  IF ~~ THEN REPLY #98089 /* ~Perhaps it was hungry?~ */ DO ~IncrementGlobal("NeeraLovetalks","GLOBAL",1)
RealSetGlobalTimer("NeeraLovetalksTimer","GLOBAL",5400)
~ GOTO 206
END

IF ~~ THEN BEGIN 205 // from: 204.0 206.0
  SAY #97957 /* ~Undried them. Look. The hardtack's a gooey mess, the apples look like they were just picked, and the fish is—oh! there he goes. Good luck finding a pond, little guy. I don't suppose you'd share some of your rations, would you, <CHARNAME>?~ [OH97957] */
  IF ~~ THEN REPLY #98090 /* ~Of course, Neera. Here you are—beef strips and more hardtack.~ */ GOTO 207
  IF ~~ THEN REPLY #98091 /* ~Sure, but don't eat all of them.~ */ GOTO 208
  IF ~~ THEN REPLY #98092 /* ~Buy some yourself next time we're in town.~ */ GOTO 209
END

IF ~~ THEN BEGIN 206 // from: 204.1
  SAY #97958 /* ~I don't think so. If it was hungry, they'd probably have just disappeared. Also: wild surges? Surprisingly small appetites.~ [OH97958] */
  IF ~~ THEN GOTO 205
END

IF ~~ THEN BEGIN 207 // from: 205.0
  SAY #97959 /* ~Hardtack, hardtack! Always hardtack. Have you noticed no one ever offers to reward us with a nice dinner?~ [OH97959] */
  IF ~~ THEN GOTO 210
END

IF ~~ THEN BEGIN 208 // from: 205.1
  SAY #97960 /* ~Unless they're a lot better than mine, I won't even be tempted.~ [OH97960] */
  IF ~~ THEN GOTO 210
END

IF ~~ THEN BEGIN 209 // from: 205.2
  SAY #97961 /* ~Seriously? Okay. But don't be surprised when I faint during our next battle. Let's get going—maybe I can scrape up some crumbs up ahead.~ [OH97961] */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 210 // from: 207.0 208.0
  SAY #97962 /* ~Thanks, <CHARNAME>... Wow! Not bad. You have really nice biscuits. Er... That sounded bad. Buns. No! Hard fruit. Ugh... ~ [OH97962] */
  IF ~~ THEN REPLY #98093 /* ~I like this list. Keep going with it.~ */ GOTO 211
  IF ~~ THEN REPLY #98094 /* ~Ha ha! You're very sly.~ */ GOTO 212
  IF ~~ THEN REPLY #98095 /* ~Don't be silly, Neera.~ */ GOTO 212
END

IF ~~ THEN BEGIN 211 // from: 210.0
  SAY #97963 /* ~No, no, I'm stopping while I'm ahead.~ [OH97963] */
  IF ~~ THEN GOTO 213
END

IF ~~ THEN BEGIN 212 // from: 210.1 210.2
  SAY #97964 /* ~It was an accident! I swear!~ [OH97964] */
  IF ~~ THEN GOTO 213
END

IF ~~ THEN BEGIN 213 // from: 211.0 212.0
  SAY #97965 /* ~Oh wow, I'm suddenly very full! High time we got moving, don't you think?!~ [OH97965] */
  IF ~~ THEN EXIT
END

IF WEIGHT #17 ~  Global("NeeraLovetalks","GLOBAL",10)
Global("OHN_bgeeromance","GLOBAL",3)
~ THEN BEGIN 214 // from:
  SAY #89177 /* ~Hey! Um... Remember when I said I was seeing someone back in Baldur's Gate, after you and I—uh, after we parted ways?~ [OH89177] */
  IF ~~ THEN REPLY #89178 /* ~I remember it very well.~ */ DO ~IncrementGlobal("NeeraLovetalks","GLOBAL",1)
RealSetGlobalTimer("NeeraLovetalksTimer","GLOBAL",5400)
~ GOTO 217
  IF ~~ THEN REPLY #89179 /* ~Mm-hm.~ */ DO ~IncrementGlobal("NeeraLovetalks","GLOBAL",1)
RealSetGlobalTimer("NeeraLovetalksTimer","GLOBAL",5400)
~ GOTO 217
  IF ~~ THEN REPLY #89180 /* ~That's something I'd rather not remember.~ */ DO ~IncrementGlobal("NeeraLovetalks","GLOBAL",1)
RealSetGlobalTimer("NeeraLovetalksTimer","GLOBAL",5400)
~ GOTO 216
END

IF WEIGHT #18 ~  Global("NeeraLovetalks","GLOBAL",10)
!Global("OHN_bgeeromance","GLOBAL",3)
~ THEN BEGIN 215 // from:
  SAY #89181 /* ~Hey! Uh... We've been getting to know each other pretty well, right? So... I thought I'd mention I was seeing someone. Recently. Before I came to Amn, back on the Sword Coast.~ [OH89181] */
  IF ~~ THEN REPLY #89182 /* ~Oh really? What happened?~ */ DO ~IncrementGlobal("NeeraLovetalks","GLOBAL",1)
RealSetGlobalTimer("NeeraLovetalksTimer","GLOBAL",5400)
~ GOTO 217
  IF ~~ THEN REPLY #89183 /* ~You've piqued my curiosity. My morbid curiosity.~ */ DO ~IncrementGlobal("NeeraLovetalks","GLOBAL",1)
RealSetGlobalTimer("NeeraLovetalksTimer","GLOBAL",5400)
~ GOTO 217
  IF ~~ THEN REPLY #89184 /* ~Interesting, but we don't have time for idle talk.~ */ DO ~IncrementGlobal("NeeraLovetalks","GLOBAL",1)
RealSetGlobalTimer("NeeraLovetalksTimer","GLOBAL",5400)
~ GOTO 216
END

IF ~~ THEN BEGIN 216 // from: 214.2 215.2 223.2 226.3 226.4 227.1 228.1
  SAY #89185 /* ~Right. Sorry. Forget I said anything.~ [OH89185] */
  IF ~~ THEN DO ~SetGlobal("NeeraRomanceActive","GLOBAL",3)
~ EXIT
END

IF ~~ THEN BEGIN 217 // from: 214.0 214.1 215.0 215.1
  SAY #89186 /* ~It's—it didn't end well. Actually, I'm not sure it really ended at all. It just—I sort of left.~ [OH89186] */
  IF ~~ THEN REPLY #89187 /* ~Really?~ */ GOTO 222
  IF ~~ THEN REPLY #89188 /* ~Did he mistreat you in some way?~ */ GOTO 218
  IF ~~ THEN REPLY #89189 /* ~Not the most graceful way to end a relationship.~ */ GOTO 220
END

IF ~~ THEN BEGIN 218 // from: 217.1
  SAY #89190 /* ~Mistreat me? Ha! No. Unless you count saying sweet things and giving me gifts as mistreatment. No, no: I mistreated him.~ [OH89190] */
  IF ~~ THEN GOTO 219
END

IF ~~ THEN BEGIN 219 // from: 218.0 220.0 222.0
  SAY #89191 /* ~This is what happened: I woke up one morning and saw him lying there, and I knew it couldn't go on. He didn't look bad or anything. I just—knew. So I got up, got my things together, and walked out.~ [OH89191] */
  IF ~~ THEN REPLY #89192 /* ~Why didn't you talk to him?~ */ GOTO 223
  IF ~~ THEN REPLY #89193 /* ~I'm not sure I understand. ~ */ GOTO 221
  IF ~~ THEN REPLY #89194 /* ~I would have done the same, in your shoes.~ */ GOTO 224
  IF ~~ THEN REPLY #89195 /* ~Cold.~ */ GOTO 225
END

IF ~~ THEN BEGIN 220 // from: 217.2
  SAY #89196 /* ~Ha. Ha ha. Right. Ha ha.~ [OH89196] */
  IF ~~ THEN GOTO 219
END

IF ~~ THEN BEGIN 221 // from: 219.1
  SAY #89197 /* ~We have something in common.~ [OH89197] */
  IF ~~ THEN GOTO 223
END

IF ~~ THEN BEGIN 222 // from: 217.0
  SAY #89198 /* ~I'm afraid so.~ [OH89198] */
  IF ~~ THEN GOTO 219
END

IF ~~ THEN BEGIN 223 // from: 219.0 221.0 224.0 225.0
  SAY #89199 /* ~I was afraid, I guess. Not of him, I just... I didn't want to see him hurt. I've hurt plenty of people, of course. Usually with magic, and usually by accident. It's happened again and again. But I couldn't bear to see... his face, to know I was responsible for how he felt.~ [OH89199] */
  IF ~~ THEN REPLY #89200 /* ~Why are you telling me this, Neera?~ */ GOTO 226
  IF ~~ THEN REPLY #89201 /* ~You clearly feel responsible, whether you see him or not.~ */ GOTO 226
  IF ~~ THEN REPLY #89202 /* ~If it makes you feel any better, there's no chance of you breaking MY heart. Can we get moving?~ */ GOTO 216
END

IF ~~ THEN BEGIN 224 // from: 219.2
  SAY #89203 /* ~Nice to know you're as bad a person as I am.~ [OH89203] */
  IF ~~ THEN GOTO 223
END

IF ~~ THEN BEGIN 225 // from: 219.3
  SAY #89204 /* ~Hey, not nice! Accurate, but really not nice. It was more than that, though—~ [OH89204] */
  IF ~~ THEN GOTO 223
END

IF ~~ THEN BEGIN 226 // from: 223.0 223.1
  SAY #89205 /* ~I just—thought you should know. I don't want to say, uh, "This is this!" or "That is that!" Because you'd have no idea what I was talking about. I just thought you should know what you're getting into in case—~ [OH89205] */
  IF ~~ THEN REPLY #89206 /* ~In case I start to have feelings for you?~ */ GOTO 227
  IF ~~ THEN REPLY #89207 /* ~In case I still have feelings for you?~ */ GOTO 227
  IF ~~ THEN REPLY #89208 /* ~In case of what?~ */ GOTO 228
  IF ~~ THEN REPLY #89209 /* ~If it makes you feel any better, you'll not break MY heart. Can we get moving?~ */ GOTO 216
  IF ~~ THEN REPLY #89210 /* ~I'm not getting into anything. We are friends, Neera—nothing more.~ */ GOTO 216
END

IF ~~ THEN BEGIN 227 // from: 226.0 226.1
  SAY #89211 /* ~Hey, maybe you could try being a little more loud and straightforward?! But yes, SOMETHING like that. I'm not saying you do. And I'm not saying I do. But—there it is.~ [OH89211] */
  IF ~~ THEN REPLY #89212 /* ~I see. Well, I'm not saying anything one way or the other, but... thank you. ~ */ GOTO 229
  IF ~~ THEN REPLY #89213 /* ~Neera... you're a good friend. And that's all you are.~ */ GOTO 216
END

IF ~~ THEN BEGIN 228 // from: 226.2
  SAY #89214 /* ~You know. Feelings. I'm not saying you have any. I mean, obviously you have feelings. But not about me. Uh, maybe. And I'm not saying I do—have feelings about you. But—there it is.~ [OH89214] */
  IF ~~ THEN REPLY #89215 /* ~I see. Well, I'm not saying anything one way or the other either, but... thank you. ~ */ GOTO 229
  IF ~~ THEN REPLY #89216 /* ~My feelings for you do not go beyond friendship, Neera.~ */ GOTO 216
END

IF ~~ THEN BEGIN 229 // from: 227.0 228.0
  SAY #89217 /* ~Boy, am I glad that's over. Can we get moving? Fast? I can jog on ahead and do some scouting...~ [OH89217] */
  IF ~~ THEN EXIT
END

IF WEIGHT #19 ~  Global("NeeraLovetalks","GLOBAL",12)
~ THEN BEGIN 230 // from:
  SAY #97966 /* ~What a crowd. This place beats most of the inns back in Baldur's Gate. And let's not even TALK about the High Forest. There, an inn is considered busy if there's more than one raccoon in the attic.~ [OH97966] */
  IF ~~ THEN REPLY #98096 /* ~It's a good place to rest between adventures—and for starting some.~ */ DO ~IncrementGlobal("NeeraLovetalks","GLOBAL",1)
RealSetGlobalTimer("NeeraLovetalksTimer","GLOBAL",5400)
~ GOTO 231
  IF ~~ THEN REPLY #98097 /* ~It's a bit of a dive.~ */ DO ~IncrementGlobal("NeeraLovetalks","GLOBAL",1)
RealSetGlobalTimer("NeeraLovetalksTimer","GLOBAL",5400)
~ GOTO 233
  IF ~~ THEN REPLY #100253 /* ~It's nice enough.~ */ DO ~IncrementGlobal("NeeraLovetalks","GLOBAL",1)
RealSetGlobalTimer("NeeraLovetalksTimer","GLOBAL",5400)
~ GOTO 237
  IF ~~ THEN REPLY #98098 /* ~I'd rather camp with raccoons than stay here.~ */ DO ~IncrementGlobal("NeeraLovetalks","GLOBAL",1)
RealSetGlobalTimer("NeeraLovetalksTimer","GLOBAL",5400)
~ GOTO 234
END

IF ~~ THEN BEGIN 231 // from: 230.0
  SAY #97967 /* ~Also, drinking!~ [OH97967] */
  IF ~~ THEN GOTO 232
END

IF ~~ THEN BEGIN 232 // from: 231.0 233.0 234.0
  SAY #97968 /* ~Speaking of which, I sure am thirsty... ~ [OH97968] */
  IF ~~ THEN REPLY #98099 /* ~Would you like a drink?~ */ GOTO 236
  IF ~~ THEN REPLY #98100 /* ~Subtle.~ */ GOTO 238
  IF ~~ THEN REPLY #98101 /* ~Why not get a drink, then?~ */ GOTO 235
END

IF ~~ THEN BEGIN 233 // from: 230.1
  SAY #97969 /* ~Exactly! Who doesn't love a dive? Drowning woes, downward spirals—ha! It's all here!~ [OH97969] */
  IF ~~ THEN GOTO 232
END

IF ~~ THEN BEGIN 234 // from: 230.3
  SAY #97970 /* ~I can already see you and your raccoon friends nodding grimly as you sip rainwater together and complain bitterly about the world.~ [OH97970] */
  IF ~~ THEN GOTO 232
END

IF ~~ THEN BEGIN 235 // from: 232.2
  SAY #97971 /* ~Because for some reason the adventure club elected YOU treasurer when I wasn't looking.~ [OH97971] */
  IF ~~ THEN GOTO 237
END

IF ~~ THEN BEGIN 236 // from: 232.0
  SAY #97972 /* ~Yes, please!~ [OH97972] */
  IF ~~ THEN GOTO 237
END

IF ~~ THEN BEGIN 237 // from: 230.2 235.0 236.0 238.0
  SAY #97973 /* ~I'll have a Shadowdark ale. Get one for yourself while you're at it.~ [OH97973] */
  IF ~~ THEN REPLY #98102 /* ~Very well. Try not to burn the place down while I'm gone.~ */ DO ~FadeToColor([30.0],0)
Wait(2)
FadeFromColor([30.0],0)
~ GOTO 239
  IF ~~ THEN REPLY #98103 /* ~Your generosity knows no bounds. I'll be back in a moment... ~ */ DO ~FadeToColor([30.0],0)
Wait(2)
FadeFromColor([30.0],0)
~ GOTO 239
  IF ~~ THEN REPLY #98104 /* ~Not now. It's not time to relax.~ */ DO ~FadeToColor([30.0],0)
Wait(2)
FadeFromColor([30.0],0)
~ GOTO 241
END

IF ~~ THEN BEGIN 238 // from: 232.1
  SAY #97974 /* ~There's something I almost never hear.~ [OH97974] */
  IF ~~ THEN GOTO 237
END

IF ~~ THEN BEGIN 239 // from: 237.0 237.1
  SAY #97975 /* ~Ah, that hits the spot. I could get used to this. Interesting people all around, music, an ale in my hand…~ [OH97975] */
  IF ~~ THEN REPLY #98105 /* ~My hand in your other hand…~ */ GOTO 243
  IF ~~ THEN REPLY #98106 /* ~I agree. This is nice. I could get used to it, too.~ */ GOTO 240
  IF ~~ THEN REPLY #98107 /* ~Wouldn't you prefer someplace... quieter?~ */ GOTO 242
END

IF ~~ THEN BEGIN 240 // from: 239.1 242.0
  SAY #97976 /* ~No one attacking us, no explosions, no crazy wizards (I don't count), no sudden deaths. Nope. This can't last.~ [OH97976] */
  IF ~~ THEN REPLY #98108 /* ~Let's enjoy it while we can.~ */ EXIT
END

IF ~~ THEN BEGIN 241 // from: 237.2
  SAY #97977 /* ~Will it ever be? Oh, all right. I won't force it.~ [OH97977] */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 242 // from: 239.2
  SAY #97978 /* ~Like what, a library? An ancient tomb? No thanks. Let's just enjoy this for a bit.~ [OH97978] */
  IF ~~ THEN GOTO 240
END

IF ~~ THEN BEGIN 243 // from: 239.0
  SAY #97979 /* ~What?! Whoa! What will people think?~ [OH97979] */
  IF ~~ THEN GOTO 244
END

IF ~~ THEN BEGIN 244 // from: 243.0
  SAY #97980 /* ~Like I care what people think of me at this point.~ [OH97980] */
  IF ~~ THEN EXIT
END

IF WEIGHT #20 ~  Global("NeeraLovetalks","GLOBAL",14)
Kit(Player1,Blackguard)
~ THEN BEGIN 245 // from:
  SAY #89226 /* ~Guess it serves me right to have to wander around Amn in the company of a no-good blackguard. I've got to admit, I feel a bit ashamed sticking with someone of your crazy beliefs. I guess I just don't believe you're completely irredeemable. Yet.~ [OH89226] */
  IF ~~ THEN GOTO 255
END

IF WEIGHT #21 ~  Global("NeeraLovetalks","GLOBAL",14)
Class(Player1,PALADIN_ALL)
~ THEN BEGIN 246 // from:
  SAY #89219 /* ~You know, I never thought I'd travel with a holy warrior so long. Gods, crusades—that's book stuff to me. You're interesting, though. ~ [OH89219] */
  IF ~~ THEN GOTO 255
END

IF WEIGHT #22 ~  Global("NeeraLovetalks","GLOBAL",14)
OR(2)
Class(Player1,RANGER_ALL)
Class(Player1,DRUID_ALL)
!Class(Player1,SHAMAN)
~ THEN BEGIN 247 // from:
  SAY #89220 /* ~You know, <CHARNAME>, I never thought I'd travel so long with someone so at home in nature. When I left the High Forest, I thought I was leaving all that behind.~ [OH89220] */
  IF ~~ THEN GOTO 255
END

IF WEIGHT #23 ~  Global("NeeraLovetalks","GLOBAL",14)
Class(Player1,CLERIC_ALL)
~ THEN BEGIN 248 // from:
  SAY #89221 /* ~Who'd have thought I'd end up traveling with a priest? I mean, you guys are really good for healing, but I never thought—well, I enjoy your company.~ [OH89221] */
  IF ~~ THEN GOTO 255
END

IF WEIGHT #24 ~  Global("NeeraLovetalks","GLOBAL",14)
Class(Player1,MONK)
~ THEN BEGIN 249 // from:
  SAY #89222 /* ~You know, if you told me a few years ago I'd spend my days traveling around Amn with a monk, I'd have said you were crazy. I really don't get you guys—the praying and fasting and weird tenets.~ [OH89222] */
  IF ~~ THEN GOTO 255
END

IF WEIGHT #25 ~  Global("NeeraLovetalks","GLOBAL",14)
Class(Player1,MAGE_ALL)
~ THEN BEGIN 250 // from:
  SAY #89223 /* ~You know, it makes sense that I'm traveling with you. We both use magic. And pretty well, if I do say so myself. ~ [OH89223] */
  IF ~~ THEN GOTO 255
END

IF WEIGHT #26 ~  Global("NeeraLovetalks","GLOBAL",14)
Class(Player1,BARD_ALL)
~ THEN BEGIN 251 // from:
  SAY #89224 /* ~I love traveling with a bard. You don't sing or recite sonnets as much as I'd like, but I suppose there's a time and place for that.~ [OH89224] */
  IF ~~ THEN GOTO 255
END

IF WEIGHT #27 ~  Global("NeeraLovetalks","GLOBAL",14)
Class(Player1,THIEF_ALL)
~ THEN BEGIN 252 // from:
  SAY #89225 /* ~Somehow, I always knew I'd end up traveling around the countryside with a no-good thief. *sigh* I'm sure it's what everyone else expected too. But, of course, you're no common cutpurse.~ [OH89225] */
  IF ~~ THEN GOTO 255
END

IF WEIGHT #28 ~  Global("NeeraLovetalks","GLOBAL",14)
Class(Player1,FIGHTER_ALL)
~ THEN BEGIN 253 // from:
  SAY #89218 /* ~I never thought I'd travel so long with a fighter. Swords, armor—that stuff does nothing for me. You're interesting, though. More interesting than most warriors I've met.~ [OH89218] */
  IF ~~ THEN GOTO 255
END

IF WEIGHT #29 ~  Global("NeeraLovetalks","GLOBAL",14)
~ THEN BEGIN 254 // from:
  SAY #89227 /* ~Look at me, wandering through the countryside in the company of a mysterious orphan with a great destiny. It's almost—mythical, really. "The Legend of Neera and <CHARNAME>."~ [OH89227] */
  IF ~~ THEN GOTO 255
END

IF ~~ THEN BEGIN 255 // from: 245.0 246.0 247.0 248.0 249.0 250.0 251.0 252.0 253.0 254.0
  SAY #89228 /* ~To be fair, though—I have no idea how it is for you. Traveling around with me, I mean. Are you surprised to be hanging out with a headstrong wild mage?~ [OH89228] */
  IF ~~ THEN REPLY #89229 /* ~I never expected to end up in the company of a beautiful, headstrong wild mage.~ */ DO ~IncrementGlobal("NeeraLovetalks","GLOBAL",1)
RealSetGlobalTimer("NeeraLovetalksTimer","GLOBAL",5400)
~ GOTO 256
  IF ~~ THEN REPLY #89230 /* ~Not at all. The minute I left Candlekeep, I thought, "I wonder when I'll run into a pretty half-elven wild mage?"~ */ DO ~IncrementGlobal("NeeraLovetalks","GLOBAL",1)
RealSetGlobalTimer("NeeraLovetalksTimer","GLOBAL",5400)
~ GOTO 258
  IF ~~ THEN REPLY #89231 /* ~I expected almost none of the extraordinary things that have happened to me.~ */ DO ~IncrementGlobal("NeeraLovetalks","GLOBAL",1)
RealSetGlobalTimer("NeeraLovetalksTimer","GLOBAL",5400)
~ GOTO 259
  IF ~~ THEN REPLY #89232 /* ~Nothing surprises me.~ */ DO ~IncrementGlobal("NeeraLovetalks","GLOBAL",1)
RealSetGlobalTimer("NeeraLovetalksTimer","GLOBAL",5400)
~ GOTO 260
END

IF ~~ THEN BEGIN 256 // from: 255.0
  SAY #89233 /* ~Ugh. I'll try to forget you said that.~ [OH89233] */
  IF ~~ THEN GOTO 257
END

IF ~~ THEN BEGIN 257 // from: 256.0 258.0 259.0 260.0
  SAY #89234 /* ~Second question. "Headstrong." Is that accurate? Is that how you'd describe me? No right answer, I won't judge you—I just want to know what you really think.~ [OH89234] */
  IF ~~ THEN REPLY #89235 /* ~Headstrong? It's fair, I'd say. It's one of the things I like about you.~ */ GOTO 262
  IF ~~ THEN REPLY #89236 /* ~Second question? Does this mean there will be a third? If I'd known I'd be tested, I'd have studied harder.~ */ GOTO 264
  IF ~~ THEN REPLY #89237 /* ~No. You may be headstrong, but I wouldn't use that word to describe you. You're—you.~ */ GOTO 265
  IF ~~ THEN REPLY #89238 /* ~I think you only seem to be headstrong. Now that I know you better, I'd say you're a lot like other women.~ */ DO ~SetGlobal("NeeraRomanceActive","GLOBAL",3)
~ GOTO 261
END

IF ~~ THEN BEGIN 258 // from: 255.1
  SAY #89239 /* ~Pretty? You know what I like best about you, <CHARNAME>? Your keen skills of observation.~ [OH89239] */
  IF ~~ THEN GOTO 257
END

IF ~~ THEN BEGIN 259 // from: 255.2
  SAY #89240 /* ~So, I'm extraordinary? I can see that.~ [OH89240] */
  IF ~~ THEN GOTO 257
END

IF ~~ THEN BEGIN 260 // from: 255.3
  SAY #89241 /* ~Oooh. Never heard that before.~ [OH89241] */
  IF ~~ THEN GOTO 257
END

IF ~~ THEN BEGIN 261 // from: 257.3 264.2
  SAY #89242 /* ~I said there was no right answer, but... wrong answer. "A lot like other women?" Are all women the same? Do you think that's a compliment to me? To them? Well, guess what: You're a lot like other men.~ [OH89242] */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 262 // from: 257.0 264.0
  SAY #89243 /* ~You charmer, you.~ [OH89243] */
  IF ~~ THEN GOTO 266
END

IF ~~ THEN BEGIN 263 // from: 266.0
  SAY #89244 /* ~Whatever. We should get back to what we were doing. ~ [OH89244] */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 264 // from: 257.1
  SAY #89245 /* ~Nice try, <CHARNAME>. The class clown routine might have worked on the monks at Candlekeep, but I'm a bit more focused. You'll find I'm not so easily distracted. So: headstrong? Is that what I am?~ [OH89245] */
  IF ~~ THEN REPLY #89246 /* ~Sure. It's one of the things I like about you.~ */ GOTO 262
  IF ~~ THEN REPLY #89247 /* ~You may be headstrong, but I wouldn't use that word to describe you. You're—Neera.~ */ GOTO 265
  IF ~~ THEN REPLY #89248 /* ~You only seem headstrong. Now that I know you, I'd say you're a lot like other women.~ */ DO ~SetGlobal("NeeraRomanceActive","GLOBAL",3)
~ GOTO 261
END

IF ~~ THEN BEGIN 265 // from: 257.2 264.1
  SAY #89249 /* ~That's nice to hear. Really!~ [OH89249] */
  IF ~~ THEN GOTO 266
END

IF ~~ THEN BEGIN 266 // from: 262.0 265.0
  SAY #89250 /* ~I don't mind being called uncontrollable and unpredictable, really. It's just that—well, there's more to me than that. At least I hope there is. After a while, "She wild mage! She wild!" starts sounding a little... dismissive, you know?~ [OH89250] */
  IF ~~ THEN GOTO 263
END

IF WEIGHT #30 ~  Global("NeeraLovetalks","GLOBAL",16)
~ THEN BEGIN 267 // from:
  SAY #97981 /* ~Oh no! You just stepped in something, <CHARNAME>. Oh! This city needs to regulate dogs, not magic.~ [OH97981] */
  IF ~~ THEN REPLY #98109 /* ~I'll take care of it when we rest. We have more important things to worry about.~ */ DO ~IncrementGlobal("NeeraLovetalks","GLOBAL",1)
RealSetGlobalTimer("NeeraLovetalksTimer","GLOBAL",5400)
~ GOTO 270
  IF ~~ THEN REPLY #98110 /* ~Ack! Help me clean it up.~ */ DO ~IncrementGlobal("NeeraLovetalks","GLOBAL",1)
RealSetGlobalTimer("NeeraLovetalksTimer","GLOBAL",5400)
~ GOTO 269
  IF ~~ THEN REPLY #98111 /* ~Don't you have anything better to do than watch where I'm walking?!~ */ DO ~IncrementGlobal("NeeraLovetalks","GLOBAL",1)
RealSetGlobalTimer("NeeraLovetalksTimer","GLOBAL",5400)
~ GOTO 268
END

IF ~~ THEN BEGIN 268 // from: 267.2
  SAY #97982 /* ~You get so touchy when you're embarrassed. It's cute.~ [OH97982] */
  IF ~~ THEN GOTO 271
END

IF ~~ THEN BEGIN 269 // from: 267.1
  SAY #97983 /* ~I don't think so. You spill gallons of blood every day and you're squeamish about a little pile of digested meat?~ [OH97983] */
  IF ~~ THEN GOTO 271
END

IF ~~ THEN BEGIN 270 // from: 267.0
  SAY #97984 /* ~Those important things won't stop you from smelling.~ [OH97984] */
  IF ~~ THEN GOTO 271
END

IF ~~ THEN BEGIN 271 // from: 268.0 269.0 270.0
  SAY #97985 /* ~Luckily, I have some spare rags. Lift up your left boot. There, it'll just take a dab. Don't look at me, I'm not touching it—this is your duty. DUTY, get it? There! You cleaned it all up. Isn't that better?~ [OH97985] */
  IF ~~ THEN REPLY #98112 /* ~I don't know about "better." Mortifying, certainly.~ */ GOTO 273
  IF ~~ THEN REPLY #98113 /* ~I hope I get a reward for this.~ */ GOTO 274
  IF ~~ THEN REPLY #98114 /* ~Leave me be!~ */ GOTO 272
END

IF ~~ THEN BEGIN 272 // from: 271.2
  SAY #97986 /* ~Touchy! Let's move on, sourpuss. Just try and watch your step from now on.~ [OH97986] */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 273 // from: 271.0
  SAY #97987 /* ~Mortifying for you is fun for me.~ [OH97987] */
  IF ~~ THEN GOTO 275
END

IF ~~ THEN BEGIN 274 // from: 271.1
  SAY #97988 /* ~Not having that stuff on your boot is reward enough.~ [OH97988] */
  IF ~~ THEN GOTO 275
END

IF ~~ THEN BEGIN 275 // from: 273.0 274.0
  SAY #97989 /* ~Still, you were a good sport. Perhaps you do deserve something for all your hard work.~ [OH97989] */
  IF ~~ THEN REPLY #98115 /* ~Something from your lips?~ */ GOTO 276
  IF ~~ THEN REPLY #98116 /* ~What did you have in mind?~ */ GOTO 277
END

IF ~~ THEN BEGIN 276 // from: 275.0 277.0
  SAY #97990 /* ~A kiss? I don't see any harm in it.~ [OH97990] */
  IF ~~ THEN REPLY #98117 /* ~Then I will.~ */ GOTO 279
  IF ~~ THEN REPLY #98118 /* ~Not right now, Neera.~ */ GOTO 278
END

IF ~~ THEN BEGIN 277 // from: 275.1
  SAY #97991 /* ~Oh, I don't know. You're familiar with what's in in my pockets, so—why not a kiss?~ [OH97991] */
  IF ~~ THEN REPLY #98119 /* ~I can kiss you?~ */ GOTO 276
  IF ~~ THEN REPLY #98120 /* ~Not right now, Neera.~ */ GOTO 278
END

IF ~~ THEN BEGIN 278 // from: 276.1 277.1
  SAY #97992 /* ~Fine! I would've had to hold my nose anyway. Let's get moving—watch your step!~ [OH97992] */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 279 // from: 276.0
  SAY #97993 /* ~Mm! *sigh* That was... nice, <CHARNAME>. I'd like to find that dog and thank it for helping make that happen.~ [OH97993] */
  IF ~~ THEN EXIT
END

IF WEIGHT #31 ~  Global("NeeraLovetalks","GLOBAL",18)
~ THEN BEGIN 280 // from:
  SAY #97994 /* ~Phew! I'm glad that's over. But it really wasn't THAT hard. I feel like fighting is becoming second nature to me, like breathing or a persistent craving for cheese.~ [OH97994] */
  IF ~~ THEN REPLY #98121 /* ~How do you feel about that?~ */ DO ~IncrementGlobal("NeeraLovetalks","GLOBAL",1)
RealSetGlobalTimer("NeeraLovetalksTimer","GLOBAL",5400)
~ GOTO 281
  IF ~~ THEN REPLY #98122 /* ~It IS second nature to me, you know.~ */ DO ~IncrementGlobal("NeeraLovetalks","GLOBAL",1)
RealSetGlobalTimer("NeeraLovetalksTimer","GLOBAL",5400)
~ GOTO 282
  IF ~~ THEN REPLY #98123 /* ~Perhaps, but you're still you. Don't worry about it.~ */ DO ~IncrementGlobal("NeeraLovetalks","GLOBAL",1)
RealSetGlobalTimer("NeeraLovetalksTimer","GLOBAL",5400)
~ GOTO 283
END

IF ~~ THEN BEGIN 281 // from: 280.0 282.0 283.0
  SAY #97995 /* ~I'm not sure what to think. Who doesn't like feeling powerful? But sometimes I worry—nah. Never mind.~ [OH97995] */
  IF ~~ THEN REPLY #98124 /* ~Go ahead, I'm listening.~ */ GOTO 286
  IF ~~ THEN REPLY #98125 /* ~So be it. I don't think you should be concerned.~ */ GOTO 285
  IF ~~ THEN REPLY #98126 /* ~You don't have to worry about anything with me around.~ */ GOTO 284
END

IF ~~ THEN BEGIN 282 // from: 280.1
  SAY #97996 /* ~I guess it is. Son of Bhaal and all that. But me?~ [OH97996] */
  IF ~~ THEN GOTO 281
END

IF ~~ THEN BEGIN 283 // from: 280.2
  SAY #97997 /* ~Easy for you to say! Thanks for the vote of confidence. But honestly?~ [OH97997] */
  IF ~~ THEN GOTO 281
END

IF ~~ THEN BEGIN 284 // from: 281.2
  SAY #97998 /* ~Ha! That's a good one. It seems like having you around MAKES me worry about things.~ [OH97998] */
  IF ~~ THEN GOTO 286
END

IF ~~ THEN BEGIN 285 // from: 281.1
  SAY #97999 /* ~Is that so? Dismissive much?~ [OH97999] */
  IF ~~ THEN GOTO 286
END

IF ~~ THEN BEGIN 286 // from: 281.0 284.0 285.0
  SAY #98000 /* ~The truth is that I'm beginning to see things more clearly. When you're a wild mage, you kind of open yourself up to chaos. You look into it. As I get more powerful, I see it better and better each time I look.~ [OH98000] */
  IF ~~ THEN REPLY #98127 /* ~That sounds very troubling. Perhaps you should look away.~ */ GOTO 289
  IF ~~ THEN REPLY #98128 /* ~And that worries you?~ */ GOTO 288
  IF ~~ THEN REPLY #98129 /* ~Power is nothing to fear; do not look away from it.~ */ GOTO 287
END

IF ~~ THEN BEGIN 287 // from: 286.2
  SAY #98001 /* ~Whatever. Power is the ONLY thing to fear. Well, maybe not the only. Death and insanity are also pretty frightening. That chaos I see has both. ~ [OH98001] */
  IF ~~ THEN GOTO 290
END

IF ~~ THEN BEGIN 288 // from: 286.1
  SAY #98002 /* ~Well, yes. Clarity isn't all it's cracked up to be. When I look into that chaos, it's equal parts terror and ecstasy—and sometimes I can't tell them apart.~ [OH98002] */
  IF ~~ THEN GOTO 290
END

IF ~~ THEN BEGIN 289 // from: 286.0
  SAY #98003 /* ~That's not a choice I can make. It's part of being a wild mage, and I'm not giving that up, am I? But looking into that chaos CAN be troubling. It's equal parts terror and ecstasy—and sometimes I can't tell them apart.~ [OH98003] */
  IF ~~ THEN GOTO 290
END

IF ~~ THEN BEGIN 290 // from: 287.0 288.0 289.0
  SAY #98004 /* ~Okay, cheery thoughts! What's a good cheery thought?... Um, you smell—wow!—you smell really good!~ [OH98004] */
  IF ~~ THEN REPLY #98130 /* ~Impossible! I'm sure I smell like battle.~ */ GOTO 291
  IF ~~ THEN REPLY #98131 /* ~Oh, really? Like what?~ */ GOTO 292
  IF ~~ THEN REPLY #98132 /* ~No, Neera. Don't change the subject so fast.~ */ GOTO 293
END

IF ~~ THEN BEGIN 291 // from: 290.0
  SAY #98005 /* ~Not at all! Like I said, you smell really good... Okay, okay. I might be exaggerating a little bit. But go with it. Lean in and let me get a better whiff... ~ [OH98005] */
  IF ~~ THEN GOTO 294
END

IF ~~ THEN BEGIN 292 // from: 290.1
  SAY #98006 /* ~*sniff* Incense and... peppermint! Okay, not really. You actually smell more like oregano. Try to go with it, though. Lean in and let me get a better whiff... ~ [OH98006] */
  IF ~~ THEN GOTO 294
END

IF ~~ THEN BEGIN 293 // from: 290.2
  SAY #98007 /* ~Why not? Self-conscious about your scent? Embarrassed that it might do things to me? Don't worry. It's not having TOO much of an effect. Maybe lean in and let me get a better whiff…~ [OH98007] */
  IF ~~ THEN GOTO 294
END

IF ~~ THEN BEGIN 294 // from: 291.0 292.0 293.0
  SAY #98008 /* ~...Okay, enough smooching! We're lagging behind.~ [OH98008] */
  IF ~~ THEN EXIT
END

IF WEIGHT #32 ~  Global("NeeraLovetalks","GLOBAL",20)
~ THEN BEGIN 295 // from:
  SAY #98009 /* ~I feel really, really tired today. I hope I'm not getting ill.~ [OH98009] */
  IF ~~ THEN REPLY #98133 /* ~You should have said so earlier. Let's take a break.~ */ DO ~IncrementGlobal("NeeraLovetalks","GLOBAL",1)
SetGlobal("NeeraRomanceActive","GLOBAL",2)
RealSetGlobalTimer("NeeraLovetalksTimer","GLOBAL",5400)
~ GOTO 298
  IF ~~ THEN REPLY #98134 /* ~Anything I can do to help?~ */ DO ~IncrementGlobal("NeeraLovetalks","GLOBAL",1)
SetGlobal("NeeraRomanceActive","GLOBAL",2)
RealSetGlobalTimer("NeeraLovetalksTimer","GLOBAL",5400)
~ GOTO 298
  IF ~~ THEN REPLY #98135 /* ~You'll be fine. Let's keep moving.~ */ DO ~IncrementGlobal("NeeraLovetalks","GLOBAL",1)
SetGlobal("NeeraRomanceActive","GLOBAL",2)
RealSetGlobalTimer("NeeraLovetalksTimer","GLOBAL",5400)
~ GOTO 296
END

IF ~~ THEN BEGIN 296 // from: 295.2
  SAY #98010 /* ~You're right, it's probably nothing. But now that I have your attention, there's something I'd like to talk about.~ [OH98010] */
  IF ~~ THEN REPLY #98136 /* ~Go on.~ */ GOTO 301
  IF ~~ THEN REPLY #98137 /* ~Whatever it is can wait. We need to keep moving.~ */ DO ~SetGlobal("NeeraRomanceActive","GLOBAL",3)
~ GOTO 297
END

IF ~~ THEN BEGIN 297 // from: 296.1
  SAY #98011 /* ~Fine, forget it. I had a question, and you just answered it.~ [OH98011] */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 298 // from: 295.0 295.1
  SAY #98012 /* ~No, no. I'm just tired. I don't feel ill so much as... a little overwhelmed.~ [OH98012] */
  IF ~~ THEN REPLY #98138 /* ~Must be the constant danger and excitement.~ */ GOTO 300
  IF ~~ THEN REPLY #98139 /* ~What things do you mean?~ */ GOTO 301
  IF ~~ THEN REPLY #98140 /* ~Then let's keep moving.~ */ GOTO 299
END

IF ~~ THEN BEGIN 299 // from: 298.2
  SAY #98013 /* ~Yes. Let's. I had a question, but you just answered it.~ [OH98013] */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 300 // from: 298.0
  SAY #98014 /* ~That? No! Old hat.~ [OH98014] */
  IF ~~ THEN GOTO 301
END

IF ~~ THEN BEGIN 301 // from: 296.0 298.1 300.0
  SAY #98015 /* ~I'm worried. About Telana and the others, about your—issues, about—~ [OH98015] */
  IF ~~ THEN REPLY #98141 /* ~Yes?~ */ GOTO 303
  IF ~~ THEN REPLY #98142 /* ~Us. You're worried about us.~ */ GOTO 303
  IF ~~ THEN REPLY #98143 /* ~Don't worry, then.~ */ GOTO 302
END

IF ~~ THEN BEGIN 302 // from: 301.2
  SAY #98016 /* ~Oh yeah, when you put it that way, it's all so obvious. You think I LIKE being worried? Anyway, I'll make this short.~ [OH98016] */
  IF ~~ THEN GOTO 303
END

IF ~~ THEN BEGIN 303 // from: 301.0 301.1 302.0
  SAY #98017 /* ~I'm worried about you and me. We're getting really close, and I've been having fun. WE'VE been having fun. You and me—we've had fun together. And soon, you know, we'll probably want to have even MORE fun. When that happens—if it happens—I'm not sure how much fun things will be after that.~ [OH98017] */
  IF ~~ THEN REPLY #98144 /* ~I think I follow you. What should we do?~ */ GOTO 306
  IF ~~ THEN REPLY #98145 /* ~Only one way to find out.~ */ GOTO 307
  IF ~~ THEN REPLY #98146 /* ~Don't be troubled, Neera. We won't be having that kind of fun.~ */ DO ~SetGlobal("NeeraRomanceActive","GLOBAL",3)
~ GOTO 304
END

IF ~~ THEN BEGIN 304 // from: 303.2 306.2
  SAY #98018 /* ~I guess this is your way of telling me we should cool off, huh? *sigh* All right.~ [OH98018] */
  IF ~~ THEN GOTO 305
END

IF ~~ THEN BEGIN 305 // from: 304.0
  SAY #98019 /* ~Forget I said anything. A great weight has been lifted; off we go!~ [OH98019] */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 306 // from: 303.0
  SAY #98020 /* ~I haven't a clue. I... tend to learn things best by experiencing them.~ [OH98020] */
  IF ~~ THEN REPLY #98147 /* ~I'm ready whenever you are.~ */ GOTO 309
  IF ~~ THEN REPLY #98148 /* ~Me too!~ */ GOTO 311
  IF ~~ THEN REPLY #98149 /* ~I don't think we should. Perhaps later, after all this is over. But not now.~ */ GOTO 304
END

IF ~~ THEN BEGIN 307 // from: 303.1
  SAY #98021 /* ~I guess so.~ */
  IF ~~ THEN GOTO 310
END

IF ~~ THEN BEGIN 308 // from: 310.0
  SAY #98022 /* ~Soon. One of these nights.~ [OH98022] */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 309 // from: 306.0
  SAY #98023 /* ~You are? I'm... glad. Excited. ~ [OH98023] */
  IF ~~ THEN GOTO 310
END

IF ~~ THEN BEGIN 310 // from: 307.0 309.0 311.0
  SAY #98024 /* ~Not now, though. I wasn't lying about being tired, but…~ [OH98024] */
  IF ~~ THEN GOTO 308
END

IF ~~ THEN BEGIN 311 // from: 306.1
  SAY #98025 /* ~Ha ha! So suave.~ [OH98025] */
  IF ~~ THEN GOTO 310
END

IF WEIGHT #33 ~  Global("NeeraLovetalks","GLOBAL",22)
~ THEN BEGIN 312 // from:
  SAY #98063 /* ~Something on your mind, <CHARNAME>? You seem nervous, or anxious, or—well, maybe it's just me.~ */
  IF ~~ THEN REPLY #98198 /* ~I've been thinking about what you said earlier, Neera.~ */ DO ~IncrementGlobal("NeeraLovetalks","GLOBAL",1)
RealSetGlobalTimer("NeeraLovetalksTimer","GLOBAL",5400)
~ GOTO 315
  IF ~~ THEN REPLY #98199 /* ~No, nothing in particular. Did you want to say something, though?~ */ DO ~IncrementGlobal("NeeraLovetalks","GLOBAL",1)
RealSetGlobalTimer("NeeraLovetalksTimer","GLOBAL",5400)
~ GOTO 316
  IF ~~ THEN REPLY #98200 /* ~I think it's just you. Isn't it always?~ */ DO ~SetGlobal("NeeraRomanceActive","GLOBAL",3)
~ GOTO 313
END

IF ~~ THEN BEGIN 313 // from: 312.2
  SAY #98064 /* ~What? What's that supposed to mean?~ */
  IF ~~ THEN GOTO 314
END

IF ~~ THEN BEGIN 314 // from: 313.0
  SAY #98065 /* ~Forget it, then. Forget THIS.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 315 // from: 312.0
  SAY #98066 /* ~Oh? Me too. A lot. I find you kind of irresistible. KIND of.~ */
  IF ~~ THEN GOTO 317
END

IF ~~ THEN BEGIN 316 // from: 312.1
  SAY #98067 /* ~I suppose I do. What I brought up earlier—you, me, birds, bees—well, it's been on my mind. A lot. I find you kind of irresistible. KIND of.~ */
  IF ~~ THEN GOTO 317
END

IF ~~ THEN BEGIN 317 // from: 315.0 316.0
  SAY #98068 /* ~So I'm curious. How do you feel?~ */
  IF ~~ THEN REPLY #98201 /* ~I'm ready to take that next step.~ */ GOTO 320
  IF ~~ THEN REPLY #98202 /* ~I find you kind of irresistible too, and I feel like we should stop kind of resisting.~ */ GOTO 318
  IF ~~ THEN REPLY #98203 /* ~I think we really shouldn't do this. I care about you so much; it's just not in our best interest.~ */ GOTO 321
END

IF ~~ THEN BEGIN 318 // from: 317.1 320.0 321.1
  SAY #98069 /* ~I want this to happen, too. So much.~ */
  IF ~~ THEN REPLY #98204 /* ~Then I'll come to you the next time we rest.~ */ GOTO 319
  IF ~~ THEN REPLY #98205 /* ~Wait, Neera. Are you certain?~ */ GOTO 327
END

IF ~~ THEN BEGIN 319 // from: 318.0 327.0
  SAY #98070 /* ~Good. I'll wait up for you. I'm sure I'm blushing. I KNOW you are.~ */
  IF ~~ THEN GOTO 325
END

IF ~~ THEN BEGIN 320 // from: 317.0
  SAY #98071 /* ~Next step? I didn't know we were on a staircase—are we going up or down, I wonder? Anyway—~ */
  IF ~~ THEN GOTO 318
END

IF ~~ THEN BEGIN 321 // from: 317.2 327.1
  SAY #98072 /* ~What do you mean, "our" best interest? You say that like you have some claim to who I am, to what I want. It's not in your best interest? Fine, say so. Just don't include me.~ */
  IF ~~ THEN REPLY #98206 /* ~Neera, I'm sorry. I just want to do what's right. I didn't mean to say that I knew what was right for you.~ */ GOTO 322
  IF ~~ THEN REPLY #98207 /* ~All right, forget I said that. I do want this to happen.~ */ GOTO 318
  IF ~~ THEN REPLY #98208 /* ~You're not giving me any reason to regret what I just said. None at all.~ */ DO ~SetGlobal("NeeraRomanceActive","GLOBAL",3)
~ GOTO 323
END

IF ~~ THEN BEGIN 322 // from: 321.0
  SAY #98073 /* ~I understand, and I'm sorry I was so short with you. This is just... awkward, you know? It's just so hard to figure things out with you, and I thought—well, I thought a little such-and-such might help. Plus, I really wanted to. No hard feelings?~ */
  IF ~~ THEN REPLY #98209 /* ~No, Neera. ~ */ DO ~IncrementGlobal("NeeraLovetalks","GLOBAL",2)
~ GOTO 325
  IF ~~ THEN REPLY #98210 /* ~Well, none that I feel like I should mention at the moment.~ */ DO ~IncrementGlobal("NeeraLovetalks","GLOBAL",2)
~ GOTO 326
  IF ~~ THEN REPLY #98211 /* ~Listen, Neera. I think we should break this off.~ */ GOTO 323
END

IF ~~ THEN BEGIN 323 // from: 321.2 322.2
  SAY #98074 /* ~Really? Then it's over between us. Don't worry, I won't cry. This conversation just makes me realize how different we really are, how impossible it would be for anything between us to—come to anything. ~ */
  IF ~~ THEN GOTO 324
END

IF ~~ THEN BEGIN 324 // from: 323.0
  SAY #98075 /* ~But I'm not gonna be your groupie, "hero." Farewell.~ */
  IF ~~ THEN DO ~LeaveParty()
EscapeArea()
~ EXIT
END

IF ~~ THEN BEGIN 325 // from: 319.0 322.0 326.0
  SAY #98076 /* ~Let's get moving. If there's one thing I KNOW you're good for, it's awkward, distracting conversations.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 326 // from: 322.1
  SAY #98077 /* ~Ha ha! You rat. ~ */
  IF ~~ THEN GOTO 325
END

IF ~~ THEN BEGIN 327 // from: 318.1
  SAY #98078 /* ~Nothing's certain, is it? ~ */
  IF ~~ THEN REPLY #98212 /* ~True enough. I'll come to you next time we rest.~ */ GOTO 319
  IF ~~ THEN REPLY #98213 /* ~Actually, I'm rethinking this. Is it really in our best interest to do this right now?~ */ GOTO 321
END

IF WEIGHT #34 ~  Global("NeeraLovetalks","GLOBAL",24)
~ THEN BEGIN 328 // from:
  SAY #89278 /* ~So... I suppose we should talk about what happened last night. What we—uh, what you and I did.~ [OH89278] */
  IF ~~ THEN REPLY #89279 /* ~"What you and I did"?~ */ DO ~IncrementGlobal("NeeraLovetalks","GLOBAL",1)
RealSetGlobalTimer("NeeraLovetalksTimer","GLOBAL",5400)
~ GOTO 329
  IF ~~ THEN REPLY #89280 /* ~Yes, I think we should. What did it mean to you?~ */ DO ~IncrementGlobal("NeeraLovetalks","GLOBAL",1)
RealSetGlobalTimer("NeeraLovetalksTimer","GLOBAL",5400)
~ GOTO 331
  IF ~~ THEN REPLY #89281 /* ~My new favorite subject! I had a great time, did you?~ */ DO ~IncrementGlobal("NeeraLovetalks","GLOBAL",1)
RealSetGlobalTimer("NeeraLovetalksTimer","GLOBAL",5400)
~ GOTO 332
END

IF ~~ THEN BEGIN 329 // from: 328.0
  SAY #89282 /* ~Come on, do I really have to be explicit? It involved heavier breathing than normal.~ [OH89282] */
  IF ~~ THEN REPLY #89283 /* ~Oh right! Well, what did it mean to you?~ */ GOTO 331
  IF ~~ THEN REPLY #96080 /* ~Not ringing any bells, I'm afraid. What else did it involve?~ */ GOTO 330
  IF ~~ THEN REPLY #89284 /* ~My new favorite subject. I, for one, had a great time.~ */ GOTO 332
END

IF ~~ THEN BEGIN 330 // from: 329.1
  SAY #96081 /* ~Ha ha. I'm trying to be serious here.~ [OH96081] */
  IF ~~ THEN REPLY #96082 /* ~I can be serious, if I must. What did it mean to you?~ */ GOTO 331
  IF ~~ THEN REPLY #96083 /* ~All right then, seriously: I had a great time.~ */ GOTO 332
END

IF ~~ THEN BEGIN 331 // from: 328.1 329.0 330.0
  SAY #89285 /* ~What did it "mean"? Well—I don't know. Does it have to "mean" something? Not that it didn't mean anything. It's just—I'm not sure.~ [OH89285] */
  IF ~~ THEN GOTO 333
END

IF ~~ THEN BEGIN 332 // from: 328.2 329.2 330.1
  SAY #89286 /* ~Good! Me too. But I think you already knew that.~ [OH89286] */
  IF ~~ THEN GOTO 333
END

IF ~~ THEN BEGIN 333 // from: 331.0 332.0
  SAY #89287 /* ~Had you done that—before?~ [OH89287] */
  IF ~~ THEN REPLY #89288 /* ~Yes. Not long after defeating Sarevok, before I was kidnapped.~ */ GOTO 334
  IF ~~ THEN REPLY #89289 /* ~Uh, yes! Of... of course!~ */ GOTO 335
  IF ~~ THEN REPLY #89290 /* ~No. I grew up in a library filled with monks, remember?~ */ GOTO 336
  IF ~~ THEN REPLY #89291 /* ~Of course. You couldn't tell?~ */ GOTO 337
END

IF ~~ THEN BEGIN 334 // from: 333.0
  SAY #89292 /* ~So, you had your Sword Coast dalliances as well. ~ [OH89292] */
  IF ~~ THEN GOTO 338
END

IF ~~ THEN BEGIN 335 // from: 333.1
  SAY #89293 /* ~You say that SO convincingly. I'd say you were lying, but you didn't seem completely lost last night.~ [OH89293] */
  IF ~~ THEN GOTO 338
END

IF ~~ THEN BEGIN 336 // from: 333.2
  SAY #89294 /* ~And I grew up in a forest filled with treants. But we've both been away from home for a while. People find ways.~ [OH89294] */
  IF ~~ THEN GOTO 338
END

IF ~~ THEN BEGIN 337 // from: 333.3
  SAY #89295 /* ~I could. You certainly knew what you were about.~ [OH89295] */
  IF ~~ THEN GOTO 338
END

IF ~~ THEN BEGIN 338 // from: 334.0 335.0 336.0 337.0
  SAY #89296 /* ~I kind of already told you about Avrum, the man back in Baldur's Gate.~ [OH89296] */
  IF ~~ THEN REPLY #89297 /* ~So, he has a name, finally.~ */ GOTO 339
  IF ~~ THEN REPLY #89298 /* ~No, you didn't tell me that, not directly.~ */ GOTO 340
  IF ~~ THEN REPLY #89299 /* ~I'll not forget that name. I don't suppose you'll give me his last name, too? I'll have to pay him a visit when this is all over.~ */ GOTO 342
END

IF ~~ THEN BEGIN 339 // from: 338.0
  SAY #89300 /* ~Yes, Avrum. He was a scribe. Don't make that face! He was a tall, handsome scribe. Anyway—~ [OH89300] */
  IF ~~ THEN GOTO 341
END

IF ~~ THEN BEGIN 340 // from: 338.1
  SAY #89301 /* ~Ha, I guess you're right. I suppose I convinced myself I had, because I told you what happened next.~ [OH89301] */
  IF ~~ THEN GOTO 341
END

IF ~~ THEN BEGIN 341 // from: 339.0 340.0 342.0
  SAY #89302 /* ~It was the morning after we—uh, you know... that I decided to leave him.~ [OH89302] */
  IF ~~ THEN REPLY #89303 /* ~I see. Do you feel different about me, after last night?~ */ GOTO 345
  IF ~~ THEN REPLY #89304 /* ~He was no <CHARNAME>, I take it. Didn't measure up?~ */ GOTO 343
  IF ~~ THEN REPLY #89305 /* ~So now you pack your bags?~ */ GOTO 346
  IF ~~ THEN REPLY #89306 /* ~Don't even THINK about doing that to me, hear me?~ */ DO ~SetGlobal("NeeraRomanceActive","GLOBAL",3)
~ GOTO 344
END

IF ~~ THEN BEGIN 342 // from: 338.2
  SAY #89307 /* ~Are you serious? Please stop. If you think some half-baked manly rage is going to impress me, think again. Anyway—~ [OH89307] */
  IF ~~ THEN GOTO 341
END

IF ~~ THEN BEGIN 343 // from: 341.1
  SAY #89308 /* ~Why do men ask questions they really don't want the answers to?~ [OH89308] */
  IF ~~ THEN REPLY #89309 /* ~The male ego can be a delicate and fragile creature. Do you feel different about me now, after last night?~ */ GOTO 345
  IF ~~ THEN REPLY #89310 /* ~So now you pack your bags?~ */ GOTO 346
  IF ~~ THEN REPLY #89311 /* ~Don't even THINK about treating me like you did him. You hear me?~ */ DO ~SetGlobal("NeeraRomanceActive","GLOBAL",3)
~ GOTO 344
END

IF ~~ THEN BEGIN 344 // from: 341.3 343.2
  SAY #89312 /* ~Whoa! Really? Or what? Maybe Avrum isn't the one I should have left. Bye, <CHARNAME>. It was fun until you got—like THIS.~ [OH89312] */
  IF ~~ THEN DO ~LeaveParty()
EscapeArea()
~ EXIT
END

IF ~~ THEN BEGIN 345 // from: 341.0 343.0
  SAY #89313 /* ~I don't feel like leaving, if that's what you mean. Maybe I'm not the same person I was when I was with Avrum. Or maybe it's something about you. In any case, last night made me feel—I don't know, a little closer to you. It's scary. Kind of like getting a wild surge.~ [OH89313] */
  IF ~~ THEN REPLY #89314 /* ~What do you mean? ~ */ GOTO 348
  IF ~~ THEN REPLY #89315 /* ~I've gotten that before.~ */ GOTO 347
END

IF ~~ THEN BEGIN 346 // from: 341.2 343.1
  SAY #89316 /* ~Ha! No. I don't feel like leaving you. Maybe I'm not the same person I was when I left Avrum. Or maybe it's something about you. In any case, last night only made me feel—I don't know, a little closer to you. It's scary. Kind of like getting a wild surge.~ [OH89316] */
  IF ~~ THEN REPLY #89317 /* ~What do you mean? ~ */ GOTO 348
  IF ~~ THEN REPLY #89318 /* ~A wild surge, eh? I like the sound of that.~ */ GOTO 347
END

IF ~~ THEN BEGIN 347 // from: 345.1 346.1
  SAY #89319 /* ~Ha ha. Nice try. But that's not what I meant.~ [OH89319] */
  IF ~~ THEN GOTO 348
END

IF ~~ THEN BEGIN 348 // from: 345.0 346.0 347.0
  SAY #89320 /* ~When I get a wild surge, I see into chaos. It's full of terror and ecstasy. Sometimes I don't know which is which. That uncertainty is something like what I feel now.~ [OH89320] */
  IF ~~ THEN REPLY #89321 /* ~Some people call it love.~ */ GOTO 349
  IF ~~ THEN REPLY #89322 /* ~I think I know what you mean.~ */ GOTO 350
  IF ~~ THEN REPLY #89323 /* ~Maybe that's all it is—fear, uncertainty.~ */ GOTO 352
END

IF ~~ THEN BEGIN 349 // from: 348.0
  SAY #89324 /* ~Do they? Is love the same for all people? I don't know. ~ [OH89324] */
  IF ~~ THEN GOTO 351
END

IF ~~ THEN BEGIN 350 // from: 348.1
  SAY #89325 /* ~How can you, when I'm me and you're you? I don't know. I hear people talk about love, and they all seem to know what they mean.~ [OH89325] */
  IF ~~ THEN GOTO 351
END

IF ~~ THEN BEGIN 351 // from: 349.0 350.0 352.0
  SAY #89326 /* ~I'm not sure I know anything about what most people call love. But—whatever it is I'm feeling right now, it feels pretty good.~ [OH89326] */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 352 // from: 348.2
  SAY #89327 /* ~I think I'd know if it was fear. Everyone knows what fear is like; everyone's been afraid of something. It's funny. I hear people talk about love the same way, as though everyone knows what it means.~ [OH89327] */
  IF ~~ THEN GOTO 351
END

IF WEIGHT #35 ~  Global("NeeraLovetalks","GLOBAL",26)
~ THEN BEGIN 353 // from:
  SAY #89328 /* ~Something's been weighing on my mind since what happened at the Hidden Refuge.~ [OH89328] */
  IF ~~ THEN REPLY #89329 /* ~What's past is past, Neera.~ */ DO ~IncrementGlobal("NeeraLovetalks","GLOBAL",1)
RealSetGlobalTimer("NeeraLovetalksTimer","GLOBAL",5400)
~ GOTO 355
  IF ~~ THEN REPLY #89330 /* ~You feel guilty for what happened.~ */ DO ~IncrementGlobal("NeeraLovetalks","GLOBAL",1)
RealSetGlobalTimer("NeeraLovetalksTimer","GLOBAL",5400)
~ GOTO 354
  IF ~~ THEN REPLY #89331 /* ~Do you want to talk about it?~ */ DO ~IncrementGlobal("NeeraLovetalks","GLOBAL",1)
RealSetGlobalTimer("NeeraLovetalksTimer","GLOBAL",5400)
~ GOTO 356
END

IF ~~ THEN BEGIN 354 // from: 353.1
  SAY #89332 /* ~What, are you a mind flayer now? You just waltz into my brain and tell me what's what? Who do you think you are to just—say that?! But... Fine. You're right. Fortunately for you.~ [OH89332] */
  IF ~~ THEN GOTO 357
END

IF ~~ THEN BEGIN 355 // from: 353.0
  SAY #89333 /* ~"What's past is—?" You should write a book. "<CHARNAME>'s Memorable Sayings." It would sell zero copies because there'd be NOTHING inside. I— Listen, I'm sorry. It's just this is REALLY hard to talk about. And I need to talk about it, even if it's over.~ [OH89333] */
  IF ~~ THEN GOTO 357
END

IF ~~ THEN BEGIN 356 // from: 353.2
  SAY #89334 /* ~Well, yes, genius. I— Sorry. This is just REALLY hard to talk about.~ [OH89334] */
  IF ~~ THEN GOTO 357
END

IF ~~ THEN BEGIN 357 // from: 354.0 355.0 356.0
  SAY #89335 /* ~It all happened so fast. I wasn't even there. All that work, everything that I put into making the refuge happen—gone in a flash. You know, it was the first time I really felt—~ [OH89335] */
  IF ~~ THEN REPLY #89336 /* ~Useful?~ */ GOTO 358
  IF ~~ THEN REPLY #89337 /* ~In control?~ */ GOTO 359
  IF ~~ THEN REPLY #89338 /* ~Like yourself?~ */ GOTO 360
END

IF ~~ THEN BEGIN 358 // from: 357.0
  SAY #89339 /* ~Is that a joke? I know that you call me charming and everything, but if I weren't useful, I doubt I'd be traveling with the Bhaalspawn. No—~ [OH89339] */
  IF ~~ THEN GOTO 361
END

IF ~~ THEN BEGIN 359 // from: 357.1
  SAY #89340 /* ~Exactly!~ [OH89340] */
  IF ~~ THEN GOTO 361
END

IF ~~ THEN BEGIN 360 // from: 357.2
  SAY #89341 /* ~I generally feel like myself. Who else am I gonna feel like? Actually, it might have been just the opposite. Because I had it, for once.~ [OH89341] */
  IF ~~ THEN GOTO 361
END

IF ~~ THEN BEGIN 361 // from: 358.0 359.0 360.0
  SAY #89342 /* ~I had control. I was finally directing my powers toward a definite purpose, and they weren't betraying me for a change. I wanted the Hidden Refuge to be a place for wild mages, but I also wanted it to be exactly what wild magic isn't—safe, stable. And then along came the Red Wizards.~ [OH89342] */
  IF ~~ THEN REPLY #89343 /* ~That wasn't your fault.~ */ GOTO 362
  IF ~~ THEN REPLY #89344 /* ~Your plan backfired.~ */ GOTO 363
  IF ~~ THEN REPLY #89345 /* ~I think it's good you want to take responsibility for what occurred.~ */ GOTO 364
END

IF ~~ THEN BEGIN 362 // from: 361.0
  SAY #89346 /* ~No, it was the Wizards' fault, or Hayes, or a world Hells-bent on transforming whatever I try to do into a pile of steaming dung.~ [OH89346] */
  IF ~~ THEN GOTO 365
END

IF ~~ THEN BEGIN 363 // from: 361.1
  SAY #89347 /* ~What plan did I even really have? Gather up all the wild mages—then what? It doesn't matter. The world doesn't care for plans. It especially hates mine. It's Hells-bent on turning whatever I attempt into a pile of steaming dung.~ [OH89347] */
  IF ~~ THEN GOTO 365
END

IF ~~ THEN BEGIN 364 // from: 361.2
  SAY #89348 /* ~I DON'T want to take responsibility. Why does it have to be my fault? This gods-forsaken world is Hells-bent on turning whatever I do into a pile of steaming dung.~ [OH89348] */
  IF ~~ THEN GOTO 365
END

IF ~~ THEN BEGIN 365 // from: 362.0 363.0 364.0
  SAY #89349 /* ~It's fun when my magic does weird things. Heya, presto! You're a girl! You're a squirrel! You've got pink hair! But sometimes it seems like it's someone else's fun, not mine. I don't want any of that to happen. I just want things to go—the way I want them to go.~ [OH89349] */
  IF ~~ THEN REPLY #89350 /* ~But do you always know what you want?~ */ GOTO 368
  IF ~~ THEN REPLY #89351 /* ~I understand your frustration.~ */ GOTO 367
  IF ~~ THEN REPLY #89352 /* ~You should relax. Let the world decide for you.~ */ GOTO 366
END

IF ~~ THEN BEGIN 366 // from: 365.2
  SAY #89353 /* ~Oh, sure. Then I wake up, the party's over, and everyone's dead. No, I definitely want something. I'm just not always sure what.~ [OH89353] */
  IF ~~ THEN GOTO 369
END

IF ~~ THEN BEGIN 367 // from: 365.1
  SAY #89354 /* ~No, you don't. You have a destiny. My only destiny is to make everything a little messier than it should be. I wish I knew what I even wanted from the future.~ [OH89354] */
  IF ~~ THEN GOTO 369
END

IF ~~ THEN BEGIN 368 // from: 365.0
  SAY #89355 /* ~...No. I don't. I hardly EVER know. How can anyone know what they want all the time?~ [OH89355] */
  IF ~~ THEN GOTO 369
END

IF ~~ THEN BEGIN 369 // from: 366.0 367.0 368.0
  SAY #89356 /* ~But I know what I want right now. I want you. I... guess that's important.~ [OH89356] */
  IF ~~ THEN EXIT
END

IF WEIGHT #36 ~  Global("NeeraLovetalks","GLOBAL",28)
~ THEN BEGIN 370 // from:
  SAY #98026 /* ~You look down, <CHARNAME>.~ [OH98026] */
  IF ~~ THEN REPLY #98150 /* ~Do I? I'm fine, really.~ */ GOTO 372
  IF ~~ THEN REPLY #98151 /* ~The challenges I face just keep getting more difficult, it seems. It's wearing me out.~ */ GOTO 373
  IF ~~ THEN REPLY #98152 /* ~Sadness is a weakness I don't indulge.~ */ GOTO 371
END

IF ~~ THEN BEGIN 371 // from: 370.2
  SAY #98027 /* ~But being insufferably proud of yourself is a weakness you frequently indulge. I won't bother you, then.~ [OH98027] */
  IF ~~ THEN REPLY #98153 /* ~Go ahead. What were you going to say?~ */ GOTO 374
  IF ~~ THEN REPLY #98154 /* ~Good. Let's get moving.~ */ EXIT
END

IF ~~ THEN BEGIN 372 // from: 370.0
  SAY #98028 /* ~I don't believe you. Your quest isn't getting any easier.~ [OH98028] */
  IF ~~ THEN GOTO 374
END

IF ~~ THEN BEGIN 373 // from: 370.1
  SAY #98029 /* ~You look a little haggard. Cute! But haggard.~ [OH98029] */
  IF ~~ THEN GOTO 374
END

IF ~~ THEN BEGIN 374 // from: 371.0 372.0 373.0
  SAY #98030 /* ~I can tell you a little story if you want. Something to lift your spirits a bit.~ [OH98030] */
  IF ~  Class(Player1,BARD_ALL)
~ THEN REPLY #98155 /* ~A story? A story?! That's my territory. I'm the bard, remember?~ */ GOTO 375
  IF ~~ THEN REPLY #98156 /* ~You're welcome to try.~ */ GOTO 378
  IF ~~ THEN REPLY #98157 /* ~I'm trying really hard to hide my skepticism.~ */ GOTO 378
  IF ~~ THEN REPLY #98158 /* ~We don't have time for stories right now, Neera.~ */ GOTO 376
END

IF ~~ THEN BEGIN 375 // from: 374.0
  SAY #98031 /* ~Did you mean for that to rhyme? You're so clever. The offer still stands, though. I might surprise you.~ [OH98031] */
  IF ~~ THEN REPLY #98159 /* ~Anything's possible.~ */ GOTO 378
  IF ~~ THEN REPLY #98160 /* ~Sure... I'm trying really hard to hide my skepticism.~ */ GOTO 378
  IF ~~ THEN REPLY #98161 /* ~I don't think we have time for stories right now.~ */ GOTO 376
END

IF ~~ THEN BEGIN 376 // from: 374.3 375.2
  SAY #98032 /* ~It doesn't have to be right this second. Are you sure?~ [OH98032] */
  IF ~~ THEN REPLY #98162 /* ~You'll tell me later? Fine.~ */ GOTO 378
  IF ~~ THEN REPLY #98163 /* ~I'm positive.~ */ GOTO 377
END

IF ~~ THEN BEGIN 377 // from: 376.1 380.2
  SAY #98033 /* ~All right. I guess we'll just—walk on in silence, then.~ [OH98033] */
  IF ~~ THEN DO ~IncrementGlobal("NeeraLovetalks","GLOBAL",3)
~ EXIT
END

IF ~~ THEN BEGIN 378 // from: 374.1 374.2 375.0 375.1 376.0
  SAY #98034 /* ~Great. I have to look over my notes. I'll get back to you in a bit—tomorrow, maybe.~ [OH98034] */
  IF ~~ THEN REPLY #98164 /* ~Notes?!~ */ GOTO 379
  IF ~~ THEN REPLY #98165 /* ~Very well. I'll do my best to get by until you're ready.~ */ DO ~IncrementGlobal("NeeraLovetalks","GLOBAL",1)
RealSetGlobalTimer("NeeraLovetalksTimer","GLOBAL",5400)
~ EXIT
END

IF ~~ THEN BEGIN 379 // from: 378.0
  SAY #98035 /* ~Of course! Don't worry. It's not that long. Really.~ [OH98035] */
  IF ~~ THEN REPLY #98166 /* ~Very well. I'll do my best to get by until you're ready.~ */ DO ~IncrementGlobal("NeeraLovetalks","GLOBAL",1)
RealSetGlobalTimer("NeeraLovetalksTimer","GLOBAL",5400)
~ EXIT
END

IF WEIGHT #37 ~  Global("NeeraLovetalks","GLOBAL",30)
~ THEN BEGIN 380 // from:
  SAY #98036 /* ~Are you ready for your uplifting story?~ [OH98036] */
  IF ~~ THEN REPLY #98167 /* ~Yes.~ */ DO ~IncrementGlobal("NeeraLovetalks","GLOBAL",1)
RealSetGlobalTimer("NeeraLovetalksTimer","GLOBAL",5400)
~ GOTO 381
  IF ~~ THEN REPLY #98168 /* ~Not quite yet. Why don't you wait until tomorrow?~ */ DO ~IncrementGlobal("NeeraLovetalks","GLOBAL",-1)
RealSetGlobalTimer("NeeraLovetalksTimer","GLOBAL",ONE_DAY)
~ EXIT
  IF ~~ THEN REPLY #98169 /* ~Actually, I've reconsidered. I'd rather not hear this story of yours.~ */ DO ~IncrementGlobal("NeeraLovetalks","GLOBAL",1)
RealSetGlobalTimer("NeeraLovetalksTimer","GLOBAL",5400)
~ GOTO 377
END

IF ~~ THEN BEGIN 381 // from: 380.0
  SAY #98037 /* ~All right. Once upon a time, there was a mysterious, handsome orphan. He traveled all around the countryside, caring for those who needed care, killing those who needed killing, and helping many people find objects that would've otherwise been lost forever.~ [OH98037] */
  IF ~~ THEN REPLY #98170 /* ~This orphan doesn't sound very mysterious. But keep going.~ */ GOTO 384
  IF ~~ THEN REPLY #98171 /* ~Go on.~ */ GOTO 384
  IF ~~ THEN REPLY #98172 /* ~Enough.~ */ GOTO 382
END

IF ~~ THEN BEGIN 382 // from: 381.2 384.2 385.2
  SAY #98038 /* ~I've hardly started! Are you sure?~ [OH98038] */
  IF ~~ THEN REPLY #98173 /* ~Fine, tell me the whole story.~ */ GOTO 384
  IF ~~ THEN REPLY #98174 /* ~Yes, I'm sure.~ */ GOTO 383
END

IF ~~ THEN BEGIN 383 // from: 382.1
  SAY #98039 /* ~Let's get moving, then.~ [OH98039] */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 384 // from: 381.0 381.1 382.0
  SAY #98040 /* ~During his travels, he met a beautiful half-elven lady who captivated him with her quick wit and general usefulness. He also met a cast of secondary characters I won't bore you with.~ [OH98040] */
  IF ~~ THEN REPLY #98175 /* ~It's good that the others are out of earshot. Keep going.~ */ GOTO 385
  IF ~~ THEN REPLY #98176 /* ~Go on.~ */ GOTO 385
  IF ~~ THEN REPLY #98177 /* ~I've heard enough.~ */ GOTO 382
END

IF ~~ THEN BEGIN 385 // from: 384.0 384.1
  SAY #98041 /* ~He did a lot of killing. Kobolds, xvarts, ogres, wyverns. You name it, he's killed it. Then he was kidnapped. He escaped by killing a lot more things, and made money to save his sister killing even MORE things. Oh! He also killed his half-brother and his friends—but he had to; they were trying to kill him. That happened before the kidnapping, by the way.~ [OH98041] */
  IF ~~ THEN REPLY #98178 /* ~Is the uplifting part next?~ */ GOTO 386
  IF ~~ THEN REPLY #98176 /* ~Go on.~ */ GOTO 386
  IF ~~ THEN REPLY #98179 /* ~I've heard enough.~ */ GOTO 382
END

IF ~~ THEN BEGIN 386 // from: 385.0 385.1
  SAY #98042 /* ~Through it all, he was always himself. Some worried he would become a slave to the divine essence of the dead god within him, the god of... well, killing things. But his, uh, actions… and, uh, decisions... proved that... ~ [OH98042] */
  IF ~~ THEN GOTO 387
END

IF ~~ THEN BEGIN 387 // from: 386.0
  SAY #98043 /* ~Oh, Hells. I didn't think through the ending very well.~ [OH98043] */
  IF ~~ THEN REPLY #98180 /* ~I appreciate the effort, Neera.~ */ GOTO 390
  IF ~~ THEN REPLY #98181 /* ~Perhaps you should stick to wild surges.~ */ GOTO 389
  IF ~~ THEN REPLY #98182 /* ~I thought the ending was... quite appropriate.~ */ GOTO 388
END

IF ~~ THEN BEGIN 388 // from: 387.2
  SAY #98044 /* ~You did? THAT can't be good.~ [OH98044] */
  IF ~~ THEN GOTO 391
END

IF ~~ THEN BEGIN 389 // from: 387.1
  SAY #98045 /* ~I don't usually take unsolicited advice, but I might make an exception, just this once.~ [OH98045] */
  IF ~~ THEN GOTO 390
END

IF ~~ THEN BEGIN 390 // from: 387.0 389.0
  SAY #98046 /* ~I just made things like a million times worse, didn't I?~ [OH98046] */
  IF ~~ THEN REPLY #98183 /* ~No—an honest story can't ever make things worse than they really are.~ */ GOTO 392
  IF ~~ THEN REPLY #98184 /* ~Don't worry yourself about it.~ */ GOTO 391
END

IF ~~ THEN BEGIN 391 // from: 388.0 390.1 392.0
  SAY #98047 /* ~We should be on our way. If the whole wild mage thing doesn't work out, I'll make it a point not to pursue the calling of inspirational bard.~ [OH98047] */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 392 // from: 390.0
  SAY #98048 /* ~Hmm. Perhaps you're right.~ [OH98048] */
  IF ~~ THEN GOTO 391
END

IF WEIGHT #38 ~  Global("OHN_phaere","GLOBAL",1)
~ THEN BEGIN 393 // from:
  SAY #96087 /* ~Just so we're clear—I don't care what you did in there.~ [OH96087] */
  IF ~~ THEN REPLY #96088 /* ~But I didn't do—~ */ DO ~SetGlobal("OHN_phaere","GLOBAL",2)
~ GOTO 394
  IF ~~ THEN REPLY #96089 /* ~You don't? Why not?~ */ DO ~SetGlobal("OHN_phaere","GLOBAL",2)
~ GOTO 395
  IF ~~ THEN REPLY #96090 /* ~Good, because I—~ */ DO ~SetGlobal("OHN_phaere","GLOBAL",2)
~ GOTO 394
END

IF ~~ THEN BEGIN 394 // from: 393.0 393.2
  SAY #96091 /* ~Don't care! Don't want to hear another word about it.~ [OH96091] */
  IF ~~ THEN GOTO 395
END

IF ~~ THEN BEGIN 395 // from: 393.1 394.0
  SAY #96092 /* ~If I thought you were falling madly in love with the drow woman, it might be different. But until we—decide something else, we're free. Kind of free.~ [OH96092] */
  IF ~~ THEN REPLY #96093 /* ~I understand, but I didn't—~ */ GOTO 397
  IF ~~ THEN REPLY #96094 /* ~Kind of free? Can you clarify?~ */ GOTO 396
END

IF ~~ THEN BEGIN 396 // from: 395.1
  SAY #96095 /* ~Nope. Let's get moving.~ [OH96095] */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 397 // from: 395.0
  SAY #96096 /* ~LIKE I SAID, I don't want to know. Let's get moving.~ [OH96096] */
  IF ~~ THEN EXIT
END

IF WEIGHT #39 ~  Global("OHN_jaheiraconflict","GLOBAL",2)
~ THEN BEGIN 398 // from:
  SAY #89369 /* ~I take it Jaheira's having a hard time with Khalid's death?~ [OH89369] */
  IF ~~ THEN REPLY #89370 /* ~Yes. I've been trying to help her through it.~ */ DO ~SetGlobal("OHN_jaheiraconflict","GLOBAL",3)
~ GOTO 399
  IF ~~ THEN REPLY #89371 /* ~Uh... yes. Yes, she is.~ */ DO ~SetGlobal("OHN_jaheiraconflict","GLOBAL",3)
~ GOTO 399
  IF ~~ THEN REPLY #89372 /* ~Oh, I'd say she's learning to cope with it.~ */ DO ~SetGlobal("OHN_jaheiraconflict","GLOBAL",3)
~ GOTO 399
END

IF ~~ THEN BEGIN 399 // from: 398.0 398.1 398.2
  SAY #89373 /* ~Indeed. She seems to depend on you quite a bit these days.~ [OH89373] */
  IF ~~ THEN REPLY #89374 /* ~Why do you mention it?~ */ GOTO 400
  IF ~~ THEN REPLY #89375 /* ~Jaheira's strong. It isn't fair to say she depends on anyone.~ */ GOTO 403
  IF ~~ THEN REPLY #89376 /* ~Wouldn't you?~ */ GOTO 404
END

IF ~~ THEN BEGIN 400 // from: 399.0 403.0 404.0
  SAY #89377 /* ~Okay, let me be blunt. Jaheira really likes you. I do too. If you're not sure how you feel about her, or about me, that's fine—really! But I'm not going to wait around for you to decide. I just want to know, you know? If you like her, no hard feelings. I'll still follow you around and make cows fall from the sky.~ [OH89377] */
  IF ~~ THEN REPLY #89378 /* ~Jaheira is important to me, but she is just a friend. I like you.~ */ GOTO 401
  IF ~~ THEN REPLY #89379 /* ~I see. Well, the truth is, I think I'm falling in love with Jaheira.~ */ GOTO 405
END

IF ~~ THEN BEGIN 401 // from: 400.0
  SAY #89380 /* ~Really? That's—that's really interesting. Kiss?~ [OH89380] */
  IF ~~ THEN REPLY #89381 /* ~Gladly.~ */ GOTO 402
END

IF ~~ THEN BEGIN 402 // from: 401.0
  SAY #89382 /* ~You should probably make this clear to Jaheira, too.~ [OH89382] */
  IF ~~ THEN REPLY #89383 /* ~You're right. She and I will discuss it in private. Let's get moving.~ */ DO ~SetGlobal("JaheiraRomanceActive","GLOBAL",3)
~ EXIT
END

IF ~~ THEN BEGIN 403 // from: 399.1
  SAY #89384 /* ~You just say all the right things, don't you? I don't blame her for wanting to spend time with you.~ [OH89384] */
  IF ~~ THEN GOTO 400
END

IF ~~ THEN BEGIN 404 // from: 399.2
  SAY #89385 /* ~Given the caring sensitivity of that last statement... No.~ [OH89385] */
  IF ~~ THEN GOTO 400
END

IF ~~ THEN BEGIN 405 // from: 400.1
  SAY #89386 /* ~I see. Thanks for being honest. I wish I could say I don't get what you see in her, but I do. Jaheira's great. In the meantime, I guess I'm a free lady! It's kind of a relief, really. Should we get moving?~ [OH89386] */
  IF ~~ THEN REPLY #89387 /* ~Yes. On we go.~ */ DO ~SetGlobal("NeeraRomanceActive","GLOBAL",3)
~ EXIT
END

IF WEIGHT #40 ~  Global("OHN_viconiaconflict","GLOBAL",2)
~ THEN BEGIN 406 // from:
  SAY #89388 /* ~So you and Viconia are getting a little cozy.~ [OH89388] */
  IF ~~ THEN REPLY #89389 /* ~What do you mean?~ */ DO ~SetGlobal("OHN_viconiaconflict","GLOBAL",3)
~ GOTO 408
  IF ~~ THEN REPLY #89390 /* ~Cozy? The word doesn't even belong in the same sentence as "Viconia."~ */ DO ~SetGlobal("OHN_viconiaconflict","GLOBAL",3)
~ GOTO 408
  IF ~~ THEN REPLY #89391 /* ~I'm aiming for more than a little cozy.~ */ DO ~SetGlobal("OHN_viconiaconflict","GLOBAL",3)
~ GOTO 407
END

IF ~~ THEN BEGIN 407 // from: 406.2
  SAY #89392 /* ~Well, you've already passed more than a little sleazy. I was going to say—oh, never mind. You're not worth it. Be as cozy and sleazy as you want.~ [OH89392] */
  IF ~~ THEN DO ~SetGlobal("NeeraRomanceActive","GLOBAL",3)
~ EXIT
END

IF ~~ THEN BEGIN 408 // from: 406.0 406.1
  SAY #89393 /* ~I'm just saying you seem to be getting close. You're free to do what you want, obviously. But you should know I won't wait around while you two play cat-and-mouse with each other's hearts or—parts. If you like her, that's fine. I won't be hurt. I just need to know.~ [OH89393] */
  IF ~~ THEN REPLY #89394 /* ~Choose Viconia over you? Never.~ */ GOTO 409
  IF ~~ THEN REPLY #89395 /* ~Very well. I'm interested in Viconia. I guess you and I aren't meant to be—at least not for the moment.~ */ GOTO 411
END

IF ~~ THEN BEGIN 409 // from: 408.0
  SAY #89396 /* ~Well, that's good to know. Really good to know! Now you need to make sure she knows it, too.~ [OH89396] */
  IF ~~ THEN REPLY #89397 /* ~Don't worry, Neera. She and I will discuss it in private.~ */ GOTO 410
END

IF ~~ THEN BEGIN 410 // from: 409.0
  SAY #89398 /* ~Fine, as long as things don't get TOO private. Let's go!~ [OH89398] */
  IF ~~ THEN DO ~SetGlobal("ViconiaRomanceActive","GLOBAL",3)
~ EXIT
END

IF ~~ THEN BEGIN 411 // from: 408.1
  SAY #89399 /* ~Thanks for being straight with me. But... be careful. Viconia doesn't mind breaking hearts. I'm not saying I wouldn't have broken yours, but I wouldn't do it for fun. But hey, I guess this means I'm a free lady. That's kind of a relief. Let's move!~ [OH89399] */
  IF ~~ THEN DO ~SetGlobal("NeeraRomanceActive","GLOBAL",3)
~ EXIT
END

IF WEIGHT #41 ~  Global("OHN_aerieconflict","GLOBAL",2)
~ THEN BEGIN 412 // from:
  SAY #89400 /* ~Someone in our group has a little crush on you, <CHARNAME>!~ [OH89400] */
  IF ~~ THEN REPLY #89401 /* ~Is it you?~ */ DO ~SetGlobal("OHN_aerieconflict","GLOBAL",3)
~ GOTO 413
  IF ~~ THEN REPLY #89402 /* ~Get out. Who?~ */ DO ~SetGlobal("OHN_aerieconflict","GLOBAL",3)
~ GOTO 414
  IF ~~ THEN REPLY #89403 /* ~More than one person. I know at least three.~ */ DO ~SetGlobal("OHN_aerieconflict","GLOBAL",3)
~ GOTO 415
END

IF ~~ THEN BEGIN 413 // from: 412.0
  SAY #89404 /* ~Um... well, that's not who I was talking about.~ [OH89404] */
  IF ~~ THEN GOTO 414
END

IF ~~ THEN BEGIN 414 // from: 412.1 413.0 415.0
  SAY #89405 /* ~Aerie is quite taken with you. ~ [OH89405] */
  IF ~~ THEN REPLY #89406 /* ~She's had a hard time adjusting—first to being wingless, then to leaving the circus. I'm here for her.~ */ GOTO 416
  IF ~~ THEN REPLY #89407 /* ~You think so?~ */ GOTO 417
  IF ~~ THEN REPLY #89408 /* ~That makes two of you. What of it?~ */ GOTO 418
END

IF ~~ THEN BEGIN 415 // from: 412.2
  SAY #89409 /* ~Keep that up and you'll soon have one less.~ [OH89409] */
  IF ~~ THEN GOTO 414
END

IF ~~ THEN BEGIN 416 // from: 414.0
  SAY #89410 /* ~I think she wants you for more than talking. ~ [OH89410] */
  IF ~~ THEN GOTO 419
END

IF ~~ THEN BEGIN 417 // from: 414.1
  SAY #89411 /* ~I'm pretty sure she's smitten.~ [OH89411] */
  IF ~~ THEN GOTO 419
END

IF ~~ THEN BEGIN 418 // from: 414.2
  SAY #89412 /* ~You know what? Forget it. I hope Aerie knows what she's getting into. I'm ready to move on, literally AND figuratively.~ [OH89412] */
  IF ~~ THEN DO ~SetGlobal("NeeraRomanceActive","GLOBAL",3)
~ EXIT
END

IF ~~ THEN BEGIN 419 // from: 416.0 417.0
  SAY #89413 /* ~Look, the last thing I want is to get between you two if you feel something for her. But if you feel something for me, the sooner she knows, the better. Aerie's... delicate.~ [OH89413] */
  IF ~~ THEN REPLY #89414 /* ~I'll talk to her privately, let her know how I feel for you.~ */ GOTO 420
  IF ~~ THEN REPLY #89415 /* ~I do have feelings for Aerie.~ */ GOTO 421
END

IF ~~ THEN BEGIN 420 // from: 419.0
  SAY #89416 /* ~Be gentle, <CHARNAME>. You will, won't you? Seal the deal with a kiss... There! Get going.~ [OH89416] */
  IF ~~ THEN DO ~SetGlobal("AerieRomanceActive","GLOBAL",3)
~ EXIT
END

IF ~~ THEN BEGIN 421 // from: 419.1
  SAY #89417 /* ~You know what? I'm glad. It was hard to think about her heart getting broken. My heart—well, I'll survive. In the meantime, I guess I'm a free woman. Kind of a relief. Should we get moving?~ [OH89417] */
  IF ~~ THEN DO ~SetGlobal("NeeraRomanceActive","GLOBAL",3)
~ EXIT
END

IF WEIGHT #42 ~  Global("OHN_dornconflict","GLOBAL",2)
~ THEN BEGIN 422 // from:
  SAY #89430 /* ~Dorn really seems to admire you, in his own twisted and thoroughly disturbed way.~ [OH89430] */
  IF ~~ THEN REPLY #89431 /* ~Yes. I noticed that too.~ */ DO ~SetGlobal("OHN_dornconflict","GLOBAL",3)
~ GOTO 423
  IF ~~ THEN REPLY #89432 /* ~And I notice that you do not mind your own business.~ */ DO ~SetGlobal("OHN_dornconflict","GLOBAL",3)
~ GOTO 424
  IF ~~ THEN REPLY #89433 /* ~Admire me? Of course he does.~ */ DO ~SetGlobal("OHN_dornconflict","GLOBAL",3)
~ GOTO 425
END

IF ~~ THEN BEGIN 423 // from: 422.0
  SAY #89434 /* ~Do you feel the same way about him?~ [OH89434] */
  IF ~~ THEN GOTO 426
END

IF ~~ THEN BEGIN 424 // from: 422.1
  SAY #89435 /* ~Well, let's say that, at this point, I kind of consider it my business.~ [OH89435] */
  IF ~~ THEN GOTO 426
END

IF ~~ THEN BEGIN 425 // from: 422.2
  SAY #89436 /* ~And I'm reminded once again how much you two have in common.~ [OH89436] */
  IF ~~ THEN GOTO 426
END

IF ~~ THEN BEGIN 426 // from: 423.0 424.0 425.0
  SAY #89437 /* ~If you want him, I say go for it. But if you've feelings for me, you need to tell him. I do NOT want to fight him for your attention.~ [OH89437] */
  IF ~~ THEN REPLY #89438 /* ~I'll tell him how I feel about you. Wish me luck. This will be a... difficult conversation.~ */ GOTO 427
  IF ~~ THEN REPLY #89439 /* ~Then you should know that I want him.~ */ GOTO 428
END

IF ~~ THEN BEGIN 427 // from: 426.0
  SAY #89440 /* ~Tymora be with you, then. If things get ugly, I'm right here. And... thank you, <CHARNAME>.~ [OH89440] */
  IF ~~ THEN REPLY #89441 /* ~You're welcome. I hope you see me again in one piece.~ */ DO ~SetGlobal("DornRomanceActive","GLOBAL",3)
~ EXIT
END

IF ~~ THEN BEGIN 428 // from: 426.1
  SAY #89442 /* ~Well, I'd say he's a good guy, but I'd obviously be lying. Watch yourself and your heart, <CHARNAME>. I'm not saying I wouldn't have broken it myself, but I wouldn't have done it on purpose, and I certainly wouldn't tear it from your chest and eat it afterward. But hey! I'm a free woman now! That's kind of nice. Let's move.~ [OH89442] */
  IF ~~ THEN DO ~SetGlobal("NeeraRomanceActive","GLOBAL",3)
~ EXIT
END

IF ~~ THEN BEGIN 429 // from:
  SAY #98401 /* ~A new Neera? Better than being an old and decrepit Neera, I suppose. But what do you mean about lessons unlearned?~ */
  IF ~~ THEN EXTERN ~CELVAN~ 1
END

IF ~~ THEN BEGIN 430 // from:
  SAY #98417 /* ~I'm a half-that most vile of races.~ */
  IF ~~ THEN EXTERN ~BELMIN~ 22
END

IF ~~ THEN BEGIN 431 // from:
  SAY #98418 /* ~Well, you'd certainly know.~ */
  IF ~~ THEN EXTERN ~BELMIN~ 23
END

IF ~~ THEN BEGIN 432 // from:
  SAY #98419 /* ~I'll do that, because I suspect it's the only way to get thee gone from my hearing.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 433 // from:
  SAY #98423 /* ~I really hope you're talking about... anything other than me.~ */
  IF ~~ THEN EXTERN ~SALVANAS~ 36
END

IF ~~ THEN BEGIN 434 // from:
  SAY #98424 /* ~My hair entrances you?~ */
  IF ~~ THEN EXTERN ~SALVANAS~ 37
END

IF ~~ THEN BEGIN 435 // from:
  SAY #98425 /* ~I guess there are worse things to have scuzzy guys staring at. But keep your hands to yourself, pal!~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 436 // from:
  SAY #98427 /* ~Okayyyy... Thanks for deeply creeping me out? I guess?~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 437 // from:
  SAY #98434 /* ~So what, you want us to thank you, is that it?~ */
  IF ~  !IfValidForPartyDialogue("Imoen2")
!IfValidForPartyDialogue("JAHEIRA")
!IfValidForPartyDialogue("ANOMEN")
!IfValidForPartyDialogue("HAERDALIS")
!IfValidForPartyDialogue("KORGAN")
!IfValidForPartyDialogue("MINSC")
~ THEN EXTERN ~C6BODHI~ 14
  IF ~  IfValidForPartyDialogue("JAHEIRA")
~ THEN EXTERN ~JAHEIRAJ~ 488
  IF ~  IfValidForPartyDialogue("ANOMEN")
!IfValidForPartyDialogue("JAHEIRA")
~ THEN EXTERN ~ANOMENJ~ 278
  IF ~  IfValidForPartyDialogue("HAERDALIS")
!IfValidForPartyDialogue("JAHEIRA")
!IfValidForPartyDialogue("ANOMEN")
~ THEN EXTERN ~HAERDAJ~ 128
  IF ~  IfValidForPartyDialogue("KORGAN")
!IfValidForPartyDialogue("JAHEIRA")
!IfValidForPartyDialogue("ANOMEN")
!IfValidForPartyDialogue("HAERDALIS")
~ THEN EXTERN ~KORGANJ~ 158
  IF ~  IfValidForPartyDialogue("MINSC")
!IfValidForPartyDialogue("JAHEIRA")
!IfValidForPartyDialogue("ANOMEN")
!IfValidForPartyDialogue("HAERDALIS")
!IfValidForPartyDialogue("KORGAN")
~ THEN EXTERN ~MINSCJ~ 184
  IF ~  IfValidForPartyDialogue("Imoen2")
!IfValidForPartyDialogue("MINSC")
!IfValidForPartyDialogue("JAHEIRA")
!IfValidForPartyDialogue("ANOMEN")
!IfValidForPartyDialogue("HAERDALIS")
!IfValidForPartyDialogue("KORGAN")
~ THEN EXTERN ~IMOEN2J~ 36
  IF ~  Global("OHR_rint_bodhi","GLOBAL",0)
InParty("rasaad")
IfValidForPartyDialogue("rasaad")
~ THEN DO ~SetGlobal("OHR_rint_bodhi","GLOBAL",1)
~ EXTERN ~RASAADJ~ 312
  IF ~  Global("OHD_dint_bodhi","GLOBAL",0)
InParty("Dorn")
IfValidForPartyDialogue("Dorn")
~ THEN DO ~SetGlobal("OHD_dint_bodhi","GLOBAL",1)
~ EXTERN ~DORNJ~ 16
  IF ~  Global("OHH_hint_bodhi","GLOBAL",0)
InParty("hexxat")
IfValidForPartyDialogue("hexxat")
~ THEN DO ~SetGlobal("OHH_hint_bodhi","GLOBAL",1)
~ EXTERN ~HEXXATJ~ 269
END

IF ~~ THEN BEGIN 438 // from:
  SAY #98435 /* ~Oh, dung nuggets! What is this now?~ */
  IF ~  !IfValidForPartyDialogue("Imoen2")
!IfValidForPartyDialogue("Aerie")
!IfValidForPartyDialogue("Minsc")
!IfValidForPartyDialogue("Valygar")
!IfValidForPartyDialogue("Korgan")
!IfValidForPartyDialogue("Jan")
!IfValidForPartyDialogue("Viconia")
!IfValidForPartyDialogue("Yoshimo")
!IfValidForPartyDialogue("Jaheira")
!IfValidForPartyDialogue("Cernd")
!IfValidForPartyDialogue("Mazzy")
!IfValidForPartyDialogue("Anomen")
!IfValidForPartyDialogue("HaerDalis")
!IfValidForPartyDialogue("Keldorn")
!IfValidForPartyDialogue("Nalia")
!IfValidForPartyDialogue("Edwin")
~ THEN UNSOLVED_JOURNAL #23537 /* ~Finding Irenicus in Hell

Irenicus's death did not have the same effect as Bodhi's did, and my soul has not returned to me. Perhaps it was because of the power he gathered from the Tree of Life, or because Bodhi was undead. Regardless, Irenicus has fallen, dragging both my soul and me inexorably behind. And such was the power that my party members that had fallen or were near death were drawn with us as well! Together we are in Hell, and I am certain Irenicus is somewhere near. Somehow, through all this, I feel I must find him and battle him once and for all to get my soul back.~ */ EXIT
  IF ~  IfValidForPartyDialogue("Imoen2")
~ THEN UNSOLVED_JOURNAL #23537 /* ~Finding Irenicus in Hell

Irenicus's death did not have the same effect as Bodhi's did, and my soul has not returned to me. Perhaps it was because of the power he gathered from the Tree of Life, or because Bodhi was undead. Regardless, Irenicus has fallen, dragging both my soul and me inexorably behind. And such was the power that my party members that had fallen or were near death were drawn with us as well! Together we are in Hell, and I am certain Irenicus is somewhere near. Somehow, through all this, I feel I must find him and battle him once and for all to get my soul back.~ */ EXTERN ~IMOEN2J~ 10
  IF ~  !IfValidForPartyDialogue("Imoen2")
IfValidForPartyDialogue("Aerie")
~ THEN UNSOLVED_JOURNAL #23537 /* ~Finding Irenicus in Hell

Irenicus's death did not have the same effect as Bodhi's did, and my soul has not returned to me. Perhaps it was because of the power he gathered from the Tree of Life, or because Bodhi was undead. Regardless, Irenicus has fallen, dragging both my soul and me inexorably behind. And such was the power that my party members that had fallen or were near death were drawn with us as well! Together we are in Hell, and I am certain Irenicus is somewhere near. Somehow, through all this, I feel I must find him and battle him once and for all to get my soul back.~ */ EXTERN ~AERIEJ~ 131
  IF ~  !IfValidForPartyDialogue("Imoen2")
!IfValidForPartyDialogue("Aerie")
IfValidForPartyDialogue("Minsc")
~ THEN UNSOLVED_JOURNAL #23537 /* ~Finding Irenicus in Hell

Irenicus's death did not have the same effect as Bodhi's did, and my soul has not returned to me. Perhaps it was because of the power he gathered from the Tree of Life, or because Bodhi was undead. Regardless, Irenicus has fallen, dragging both my soul and me inexorably behind. And such was the power that my party members that had fallen or were near death were drawn with us as well! Together we are in Hell, and I am certain Irenicus is somewhere near. Somehow, through all this, I feel I must find him and battle him once and for all to get my soul back.~ */ EXTERN ~MINSCJ~ 155
  IF ~  !IfValidForPartyDialogue("Imoen2")
!IfValidForPartyDialogue("Aerie")
!IfValidForPartyDialogue("Minsc")
IfValidForPartyDialogue("Valygar")
~ THEN UNSOLVED_JOURNAL #23537 /* ~Finding Irenicus in Hell

Irenicus's death did not have the same effect as Bodhi's did, and my soul has not returned to me. Perhaps it was because of the power he gathered from the Tree of Life, or because Bodhi was undead. Regardless, Irenicus has fallen, dragging both my soul and me inexorably behind. And such was the power that my party members that had fallen or were near death were drawn with us as well! Together we are in Hell, and I am certain Irenicus is somewhere near. Somehow, through all this, I feel I must find him and battle him once and for all to get my soul back.~ */ EXTERN ~VALYGARJ~ 77
  IF ~  !IfValidForPartyDialogue("Imoen2")
!IfValidForPartyDialogue("Aerie")
!IfValidForPartyDialogue("Minsc")
!IfValidForPartyDialogue("Valygar")
IfValidForPartyDialogue("Korgan")
~ THEN UNSOLVED_JOURNAL #23537 /* ~Finding Irenicus in Hell

Irenicus's death did not have the same effect as Bodhi's did, and my soul has not returned to me. Perhaps it was because of the power he gathered from the Tree of Life, or because Bodhi was undead. Regardless, Irenicus has fallen, dragging both my soul and me inexorably behind. And such was the power that my party members that had fallen or were near death were drawn with us as well! Together we are in Hell, and I am certain Irenicus is somewhere near. Somehow, through all this, I feel I must find him and battle him once and for all to get my soul back.~ */ EXTERN ~KORGANJ~ 115
  IF ~  !IfValidForPartyDialogue("Imoen2")
!IfValidForPartyDialogue("Aerie")
!IfValidForPartyDialogue("Minsc")
!IfValidForPartyDialogue("Valygar")
!IfValidForPartyDialogue("Korgan")
IfValidForPartyDialogue("Jan")
~ THEN UNSOLVED_JOURNAL #23537 /* ~Finding Irenicus in Hell

Irenicus's death did not have the same effect as Bodhi's did, and my soul has not returned to me. Perhaps it was because of the power he gathered from the Tree of Life, or because Bodhi was undead. Regardless, Irenicus has fallen, dragging both my soul and me inexorably behind. And such was the power that my party members that had fallen or were near death were drawn with us as well! Together we are in Hell, and I am certain Irenicus is somewhere near. Somehow, through all this, I feel I must find him and battle him once and for all to get my soul back.~ */ EXTERN ~JANJ~ 147
  IF ~  !IfValidForPartyDialogue("Imoen2")
!IfValidForPartyDialogue("Aerie")
!IfValidForPartyDialogue("Minsc")
!IfValidForPartyDialogue("Valygar")
!IfValidForPartyDialogue("Korgan")
!IfValidForPartyDialogue("Jan")
IfValidForPartyDialogue("Viconia")
~ THEN UNSOLVED_JOURNAL #23537 /* ~Finding Irenicus in Hell

Irenicus's death did not have the same effect as Bodhi's did, and my soul has not returned to me. Perhaps it was because of the power he gathered from the Tree of Life, or because Bodhi was undead. Regardless, Irenicus has fallen, dragging both my soul and me inexorably behind. And such was the power that my party members that had fallen or were near death were drawn with us as well! Together we are in Hell, and I am certain Irenicus is somewhere near. Somehow, through all this, I feel I must find him and battle him once and for all to get my soul back.~ */ EXTERN ~VICONIJ~ 117
  IF ~  !IfValidForPartyDialogue("Imoen2")
!IfValidForPartyDialogue("Aerie")
!IfValidForPartyDialogue("Minsc")
!IfValidForPartyDialogue("Valygar")
!IfValidForPartyDialogue("Korgan")
!IfValidForPartyDialogue("Jan")
!IfValidForPartyDialogue("Viconia")
IfValidForPartyDialogue("Yoshimo")
~ THEN UNSOLVED_JOURNAL #23537 /* ~Finding Irenicus in Hell

Irenicus's death did not have the same effect as Bodhi's did, and my soul has not returned to me. Perhaps it was because of the power he gathered from the Tree of Life, or because Bodhi was undead. Regardless, Irenicus has fallen, dragging both my soul and me inexorably behind. And such was the power that my party members that had fallen or were near death were drawn with us as well! Together we are in Hell, and I am certain Irenicus is somewhere near. Somehow, through all this, I feel I must find him and battle him once and for all to get my soul back.~ */ EXTERN ~YOSHJ~ 90
  IF ~  !IfValidForPartyDialogue("Imoen2")
!IfValidForPartyDialogue("Aerie")
!IfValidForPartyDialogue("Minsc")
!IfValidForPartyDialogue("Valygar")
!IfValidForPartyDialogue("Korgan")
!IfValidForPartyDialogue("Jan")
!IfValidForPartyDialogue("Viconia")
!IfValidForPartyDialogue("Yoshimo")
IfValidForPartyDialogue("Jaheira")
~ THEN UNSOLVED_JOURNAL #23537 /* ~Finding Irenicus in Hell

Irenicus's death did not have the same effect as Bodhi's did, and my soul has not returned to me. Perhaps it was because of the power he gathered from the Tree of Life, or because Bodhi was undead. Regardless, Irenicus has fallen, dragging both my soul and me inexorably behind. And such was the power that my party members that had fallen or were near death were drawn with us as well! Together we are in Hell, and I am certain Irenicus is somewhere near. Somehow, through all this, I feel I must find him and battle him once and for all to get my soul back.~ */ EXTERN ~JAHEIRAJ~ 450
  IF ~  !IfValidForPartyDialogue("Imoen2")
!IfValidForPartyDialogue("Aerie")
!IfValidForPartyDialogue("Minsc")
!IfValidForPartyDialogue("Valygar")
!IfValidForPartyDialogue("Korgan")
!IfValidForPartyDialogue("Jan")
!IfValidForPartyDialogue("Viconia")
!IfValidForPartyDialogue("Yoshimo")
!IfValidForPartyDialogue("Jaheira")
IfValidForPartyDialogue("Cernd")
~ THEN UNSOLVED_JOURNAL #23537 /* ~Finding Irenicus in Hell

Irenicus's death did not have the same effect as Bodhi's did, and my soul has not returned to me. Perhaps it was because of the power he gathered from the Tree of Life, or because Bodhi was undead. Regardless, Irenicus has fallen, dragging both my soul and me inexorably behind. And such was the power that my party members that had fallen or were near death were drawn with us as well! Together we are in Hell, and I am certain Irenicus is somewhere near. Somehow, through all this, I feel I must find him and battle him once and for all to get my soul back.~ */ EXTERN ~CERNDJ~ 100
  IF ~  !IfValidForPartyDialogue("Imoen2")
!IfValidForPartyDialogue("Aerie")
!IfValidForPartyDialogue("Minsc")
!IfValidForPartyDialogue("Valygar")
!IfValidForPartyDialogue("Korgan")
!IfValidForPartyDialogue("Jan")
!IfValidForPartyDialogue("Viconia")
!IfValidForPartyDialogue("Yoshimo")
!IfValidForPartyDialogue("Jaheira")
!IfValidForPartyDialogue("Cernd")
IfValidForPartyDialogue("Mazzy")
~ THEN UNSOLVED_JOURNAL #23537 /* ~Finding Irenicus in Hell

Irenicus's death did not have the same effect as Bodhi's did, and my soul has not returned to me. Perhaps it was because of the power he gathered from the Tree of Life, or because Bodhi was undead. Regardless, Irenicus has fallen, dragging both my soul and me inexorably behind. And such was the power that my party members that had fallen or were near death were drawn with us as well! Together we are in Hell, and I am certain Irenicus is somewhere near. Somehow, through all this, I feel I must find him and battle him once and for all to get my soul back.~ */ EXTERN ~MAZZYJ~ 166
  IF ~  !IfValidForPartyDialogue("Imoen2")
!IfValidForPartyDialogue("Aerie")
!IfValidForPartyDialogue("Minsc")
!IfValidForPartyDialogue("Valygar")
!IfValidForPartyDialogue("Korgan")
!IfValidForPartyDialogue("Jan")
!IfValidForPartyDialogue("Viconia")
!IfValidForPartyDialogue("Yoshimo")
!IfValidForPartyDialogue("Jaheira")
!IfValidForPartyDialogue("Cernd")
!IfValidForPartyDialogue("Mazzy")
IfValidForPartyDialogue("Anomen")
~ THEN UNSOLVED_JOURNAL #23537 /* ~Finding Irenicus in Hell

Irenicus's death did not have the same effect as Bodhi's did, and my soul has not returned to me. Perhaps it was because of the power he gathered from the Tree of Life, or because Bodhi was undead. Regardless, Irenicus has fallen, dragging both my soul and me inexorably behind. And such was the power that my party members that had fallen or were near death were drawn with us as well! Together we are in Hell, and I am certain Irenicus is somewhere near. Somehow, through all this, I feel I must find him and battle him once and for all to get my soul back.~ */ EXTERN ~ANOMENJ~ 258
  IF ~  !IfValidForPartyDialogue("Imoen2")
!IfValidForPartyDialogue("Aerie")
!IfValidForPartyDialogue("Minsc")
!IfValidForPartyDialogue("Valygar")
!IfValidForPartyDialogue("Korgan")
!IfValidForPartyDialogue("Jan")
!IfValidForPartyDialogue("Viconia")
!IfValidForPartyDialogue("Yoshimo")
!IfValidForPartyDialogue("Jaheira")
!IfValidForPartyDialogue("Cernd")
!IfValidForPartyDialogue("Mazzy")
!IfValidForPartyDialogue("Anomen")
IfValidForPartyDialogue("HaerDalis")
~ THEN UNSOLVED_JOURNAL #23537 /* ~Finding Irenicus in Hell

Irenicus's death did not have the same effect as Bodhi's did, and my soul has not returned to me. Perhaps it was because of the power he gathered from the Tree of Life, or because Bodhi was undead. Regardless, Irenicus has fallen, dragging both my soul and me inexorably behind. And such was the power that my party members that had fallen or were near death were drawn with us as well! Together we are in Hell, and I am certain Irenicus is somewhere near. Somehow, through all this, I feel I must find him and battle him once and for all to get my soul back.~ */ EXTERN ~HAERDAJ~ 100
  IF ~  !IfValidForPartyDialogue("Imoen2")
!IfValidForPartyDialogue("Aerie")
!IfValidForPartyDialogue("Minsc")
!IfValidForPartyDialogue("Valygar")
!IfValidForPartyDialogue("Korgan")
!IfValidForPartyDialogue("Jan")
!IfValidForPartyDialogue("Viconia")
!IfValidForPartyDialogue("Yoshimo")
!IfValidForPartyDialogue("Jaheira")
!IfValidForPartyDialogue("Cernd")
!IfValidForPartyDialogue("Mazzy")
!IfValidForPartyDialogue("Anomen")
!IfValidForPartyDialogue("HaerDalis")
IfValidForPartyDialogue("Keldorn")
~ THEN UNSOLVED_JOURNAL #23537 /* ~Finding Irenicus in Hell

Irenicus's death did not have the same effect as Bodhi's did, and my soul has not returned to me. Perhaps it was because of the power he gathered from the Tree of Life, or because Bodhi was undead. Regardless, Irenicus has fallen, dragging both my soul and me inexorably behind. And such was the power that my party members that had fallen or were near death were drawn with us as well! Together we are in Hell, and I am certain Irenicus is somewhere near. Somehow, through all this, I feel I must find him and battle him once and for all to get my soul back.~ */ EXTERN ~KELDORJ~ 189
  IF ~  !IfValidForPartyDialogue("Imoen2")
!IfValidForPartyDialogue("Aerie")
!IfValidForPartyDialogue("Minsc")
!IfValidForPartyDialogue("Valygar")
!IfValidForPartyDialogue("Korgan")
!IfValidForPartyDialogue("Jan")
!IfValidForPartyDialogue("Viconia")
!IfValidForPartyDialogue("Yoshimo")
!IfValidForPartyDialogue("Jaheira")
!IfValidForPartyDialogue("Cernd")
!IfValidForPartyDialogue("Mazzy")
!IfValidForPartyDialogue("Anomen")
!IfValidForPartyDialogue("HaerDalis")
!IfValidForPartyDialogue("Keldorn")
IfValidForPartyDialogue("Nalia")
~ THEN UNSOLVED_JOURNAL #23537 /* ~Finding Irenicus in Hell

Irenicus's death did not have the same effect as Bodhi's did, and my soul has not returned to me. Perhaps it was because of the power he gathered from the Tree of Life, or because Bodhi was undead. Regardless, Irenicus has fallen, dragging both my soul and me inexorably behind. And such was the power that my party members that had fallen or were near death were drawn with us as well! Together we are in Hell, and I am certain Irenicus is somewhere near. Somehow, through all this, I feel I must find him and battle him once and for all to get my soul back.~ */ EXTERN ~NALIAJ~ 268
  IF ~  !IfValidForPartyDialogue("Imoen2")
!IfValidForPartyDialogue("Aerie")
!IfValidForPartyDialogue("Minsc")
!IfValidForPartyDialogue("Valygar")
!IfValidForPartyDialogue("Korgan")
!IfValidForPartyDialogue("Jan")
!IfValidForPartyDialogue("Viconia")
!IfValidForPartyDialogue("Yoshimo")
!IfValidForPartyDialogue("Jaheira")
!IfValidForPartyDialogue("Cernd")
!IfValidForPartyDialogue("Mazzy")
!IfValidForPartyDialogue("Anomen")
!IfValidForPartyDialogue("HaerDalis")
!IfValidForPartyDialogue("Keldorn")
!IfValidForPartyDialogue("Nalia")
IfValidForPartyDialogue("Edwin")
~ THEN JOURNAL #23537 /* ~Finding Irenicus in Hell

Irenicus's death did not have the same effect as Bodhi's did, and my soul has not returned to me. Perhaps it was because of the power he gathered from the Tree of Life, or because Bodhi was undead. Regardless, Irenicus has fallen, dragging both my soul and me inexorably behind. And such was the power that my party members that had fallen or were near death were drawn with us as well! Together we are in Hell, and I am certain Irenicus is somewhere near. Somehow, through all this, I feel I must find him and battle him once and for all to get my soul back.~ */ EXTERN ~EDWINJ~ 95
  IF ~  Global("OHR_rinthell","GLOBAL",0)
InParty("rasaad")
IfValidForPartyDialogue("rasaad")
~ THEN DO ~SetGlobal("OHR_rinthell","GLOBAL",1)
~ EXTERN ~RASAADJ~ 313
  IF ~  Global("OHD_dinthell","GLOBAL",0)
InParty("Dorn")
IfValidForPartyDialogue("Dorn")
~ THEN DO ~SetGlobal("OHD_dinthell","GLOBAL",1)
~ EXTERN ~DORNJ~ 17
  IF ~  Global("OHH_hinthell","GLOBAL",0)
InParty("hexxat")
IfValidForPartyDialogue("hexxat")
~ THEN DO ~SetGlobal("OHH_hinthell","GLOBAL",1)
~ EXTERN ~HEXXATJ~ 270
END

IF ~~ THEN BEGIN 439 // from:
  SAY #98436 /* ~Enough with the blah blah blah. Let's SEE already.~ */
  IF ~  !IfValidForPartyDialogue("Cernd")
!IfValidForPartyDialogue("Nalia")
!IfValidForPartyDialogue("Korgan")
!IfValidForPartyDialogue("Anomen")
!IfValidForPartyDialogue("Keldorn")
!IfValidForPartyDialogue("Aerie")
!IfValidForPartyDialogue("HaerDalis")
!IfValidForPartyDialogue("Viconia")
!IfValidForPartyDialogue("Edwin")
!IfValidForPartyDialogue("Jan")
!IfValidForPartyDialogue("Mazzy")
!IfValidForPartyDialogue("Valygar")
!IfValidForPartyDialogue("Jaheira")
!IfValidForPartyDialogue("Minsc")
!IfValidForPartyDialogue("Imoen2")
~ THEN DO ~ClearAllActions()
StartCutSceneMode()
StartCutScene("cut85c")
~ EXIT
  IF ~  IfValidForPartyDialogue("Cernd")
~ THEN EXTERN ~CERNDJ~ 119
  IF ~  !IfValidForPartyDialogue("Cernd")
IfValidForPartyDialogue("Nalia")
~ THEN EXTERN ~NALIAJ~ 287
  IF ~  !IfValidForPartyDialogue("Cernd")
!IfValidForPartyDialogue("Nalia")
IfValidForPartyDialogue("Korgan")
~ THEN EXTERN ~KORGANJ~ 150
  IF ~  !IfValidForPartyDialogue("Cernd")
!IfValidForPartyDialogue("Nalia")
!IfValidForPartyDialogue("Korgan")
IfValidForPartyDialogue("Anomen")
~ THEN EXTERN ~ANOMENJ~ 276
  IF ~  !IfValidForPartyDialogue("Cernd")
!IfValidForPartyDialogue("Nalia")
!IfValidForPartyDialogue("Korgan")
!IfValidForPartyDialogue("Anomen")
IfValidForPartyDialogue("Keldorn")
~ THEN EXTERN ~KELDORJ~ 214
  IF ~  !IfValidForPartyDialogue("Cernd")
!IfValidForPartyDialogue("Nalia")
!IfValidForPartyDialogue("Korgan")
!IfValidForPartyDialogue("Anomen")
!IfValidForPartyDialogue("Keldorn")
IfValidForPartyDialogue("Aerie")
~ THEN EXTERN ~AERIEJ~ 159
  IF ~  !IfValidForPartyDialogue("Cernd")
!IfValidForPartyDialogue("Nalia")
!IfValidForPartyDialogue("Korgan")
!IfValidForPartyDialogue("Anomen")
!IfValidForPartyDialogue("Keldorn")
!IfValidForPartyDialogue("Aerie")
IfValidForPartyDialogue("HaerDalis")
~ THEN EXTERN ~HAERDAJ~ 123
  IF ~  !IfValidForPartyDialogue("Cernd")
!IfValidForPartyDialogue("Nalia")
!IfValidForPartyDialogue("Korgan")
!IfValidForPartyDialogue("Anomen")
!IfValidForPartyDialogue("Keldorn")
!IfValidForPartyDialogue("Aerie")
!IfValidForPartyDialogue("HaerDalis")
IfValidForPartyDialogue("Viconia")
~ THEN EXTERN ~VICONIJ~ 159
  IF ~  !IfValidForPartyDialogue("Cernd")
!IfValidForPartyDialogue("Nalia")
!IfValidForPartyDialogue("Korgan")
!IfValidForPartyDialogue("Anomen")
!IfValidForPartyDialogue("Keldorn")
!IfValidForPartyDialogue("Aerie")
!IfValidForPartyDialogue("HaerDalis")
!IfValidForPartyDialogue("Viconia")
IfValidForPartyDialogue("Edwin")
~ THEN EXTERN ~EDWINJ~ 126
  IF ~  !IfValidForPartyDialogue("Cernd")
!IfValidForPartyDialogue("Nalia")
!IfValidForPartyDialogue("Korgan")
!IfValidForPartyDialogue("Anomen")
!IfValidForPartyDialogue("Keldorn")
!IfValidForPartyDialogue("Aerie")
!IfValidForPartyDialogue("HaerDalis")
!IfValidForPartyDialogue("Viconia")
!IfValidForPartyDialogue("Edwin")
IfValidForPartyDialogue("Jan")
~ THEN EXTERN ~JANJ~ 168
  IF ~  !IfValidForPartyDialogue("Cernd")
!IfValidForPartyDialogue("Nalia")
!IfValidForPartyDialogue("Korgan")
!IfValidForPartyDialogue("Anomen")
!IfValidForPartyDialogue("Keldorn")
!IfValidForPartyDialogue("Aerie")
!IfValidForPartyDialogue("HaerDalis")
!IfValidForPartyDialogue("Viconia")
!IfValidForPartyDialogue("Edwin")
!IfValidForPartyDialogue("Jan")
IfValidForPartyDialogue("Mazzy")
~ THEN EXTERN ~MAZZYJ~ 180
  IF ~  !IfValidForPartyDialogue("Cernd")
!IfValidForPartyDialogue("Nalia")
!IfValidForPartyDialogue("Korgan")
!IfValidForPartyDialogue("Anomen")
!IfValidForPartyDialogue("Keldorn")
!IfValidForPartyDialogue("Aerie")
!IfValidForPartyDialogue("HaerDalis")
!IfValidForPartyDialogue("Viconia")
!IfValidForPartyDialogue("Edwin")
!IfValidForPartyDialogue("Jan")
!IfValidForPartyDialogue("Mazzy")
IfValidForPartyDialogue("Valygar")
~ THEN EXTERN ~VALYGARJ~ 90
  IF ~  !IfValidForPartyDialogue("Cernd")
!IfValidForPartyDialogue("Nalia")
!IfValidForPartyDialogue("Korgan")
!IfValidForPartyDialogue("Anomen")
!IfValidForPartyDialogue("Keldorn")
!IfValidForPartyDialogue("Aerie")
!IfValidForPartyDialogue("HaerDalis")
!IfValidForPartyDialogue("Viconia")
!IfValidForPartyDialogue("Edwin")
!IfValidForPartyDialogue("Jan")
!IfValidForPartyDialogue("Mazzy")
!IfValidForPartyDialogue("Valygar")
IfValidForPartyDialogue("Jaheira")
~ THEN EXTERN ~JAHEIRAJ~ 482
  IF ~  !IfValidForPartyDialogue("Cernd")
!IfValidForPartyDialogue("Nalia")
!IfValidForPartyDialogue("Korgan")
!IfValidForPartyDialogue("Anomen")
!IfValidForPartyDialogue("Keldorn")
!IfValidForPartyDialogue("Aerie")
!IfValidForPartyDialogue("HaerDalis")
!IfValidForPartyDialogue("Viconia")
!IfValidForPartyDialogue("Edwin")
!IfValidForPartyDialogue("Jan")
!IfValidForPartyDialogue("Mazzy")
!IfValidForPartyDialogue("Valygar")
!IfValidForPartyDialogue("Jaheira")
IfValidForPartyDialogue("Minsc")
~ THEN EXTERN ~MINSCJ~ 179
  IF ~  Gender(Player1,MALE)
!IfValidForPartyDialogue("Cernd")
!IfValidForPartyDialogue("Nalia")
!IfValidForPartyDialogue("Korgan")
!IfValidForPartyDialogue("Anomen")
!IfValidForPartyDialogue("Keldorn")
!IfValidForPartyDialogue("Aerie")
!IfValidForPartyDialogue("HaerDalis")
!IfValidForPartyDialogue("Viconia")
!IfValidForPartyDialogue("Edwin")
!IfValidForPartyDialogue("Jan")
!IfValidForPartyDialogue("Mazzy")
!IfValidForPartyDialogue("Valygar")
!IfValidForPartyDialogue("Jaheira")
!IfValidForPartyDialogue("Minsc")
IfValidForPartyDialogue("Imoen2")
~ THEN EXTERN ~IMOEN2J~ 31
  IF ~  Gender(Player1,FEMALE)
!IfValidForPartyDialogue("Cernd")
!IfValidForPartyDialogue("Nalia")
!IfValidForPartyDialogue("Korgan")
!IfValidForPartyDialogue("Anomen")
!IfValidForPartyDialogue("Keldorn")
!IfValidForPartyDialogue("Aerie")
!IfValidForPartyDialogue("HaerDalis")
!IfValidForPartyDialogue("Viconia")
!IfValidForPartyDialogue("Edwin")
!IfValidForPartyDialogue("Jan")
!IfValidForPartyDialogue("Mazzy")
!IfValidForPartyDialogue("Valygar")
!IfValidForPartyDialogue("Jaheira")
!IfValidForPartyDialogue("Minsc")
IfValidForPartyDialogue("Imoen2")
~ THEN EXTERN ~IMOEN2J~ 39
  IF ~  Global("OHR_rintirenicushell","GLOBAL",0)
InParty("rasaad")
IfValidForPartyDialogue("rasaad")
~ THEN DO ~SetGlobal("OHR_rintirenicushell","GLOBAL",1)
~ EXTERN ~RASAADJ~ 314
  IF ~  Global("OHD_dintirenicushell","GLOBAL",0)
InParty("Dorn")
IfValidForPartyDialogue("Dorn")
~ THEN DO ~SetGlobal("OHD_dintirenicushell","GLOBAL",1)
~ EXTERN ~DORNJ~ 18
  IF ~  Global("OHH_hintirenicushell","GLOBAL",0)
InParty("hexxat")
IfValidForPartyDialogue("hexxat")
~ THEN DO ~SetGlobal("OHH_hintirenicushell","GLOBAL",1)
~ EXTERN ~HEXXATJ~ 271
END

IF ~~ THEN BEGIN 440 // from:
  SAY #98436 /* ~Enough with the blah blah blah. Let's SEE already.~ */
  IF ~  !IfValidForPartyDialogue("Cernd")
!IfValidForPartyDialogue("Nalia")
!IfValidForPartyDialogue("Korgan")
!IfValidForPartyDialogue("Anomen")
!IfValidForPartyDialogue("Keldorn")
!IfValidForPartyDialogue("Aerie")
!IfValidForPartyDialogue("HaerDalis")
!IfValidForPartyDialogue("Viconia")
!IfValidForPartyDialogue("Edwin")
!IfValidForPartyDialogue("Jan")
!IfValidForPartyDialogue("Mazzy")
!IfValidForPartyDialogue("Valygar")
!IfValidForPartyDialogue("Jaheira")
!IfValidForPartyDialogue("Minsc")
!IfValidForPartyDialogue("Imoen2")
~ THEN DO ~ClearAllActions()
StartCutSceneMode()
StartCutScene("cut85c")
~ EXIT
  IF ~  IfValidForPartyDialogue("Cernd")
~ THEN EXTERN ~CERNDJ~ 119
  IF ~  !IfValidForPartyDialogue("Cernd")
IfValidForPartyDialogue("Nalia")
~ THEN EXTERN ~NALIAJ~ 287
  IF ~  !IfValidForPartyDialogue("Cernd")
!IfValidForPartyDialogue("Nalia")
IfValidForPartyDialogue("Korgan")
~ THEN EXTERN ~KORGANJ~ 150
  IF ~  !IfValidForPartyDialogue("Cernd")
!IfValidForPartyDialogue("Nalia")
!IfValidForPartyDialogue("Korgan")
IfValidForPartyDialogue("Anomen")
~ THEN EXTERN ~ANOMENJ~ 276
  IF ~  !IfValidForPartyDialogue("Cernd")
!IfValidForPartyDialogue("Nalia")
!IfValidForPartyDialogue("Korgan")
!IfValidForPartyDialogue("Anomen")
IfValidForPartyDialogue("Keldorn")
~ THEN EXTERN ~KELDORJ~ 214
  IF ~  !IfValidForPartyDialogue("Cernd")
!IfValidForPartyDialogue("Nalia")
!IfValidForPartyDialogue("Korgan")
!IfValidForPartyDialogue("Anomen")
!IfValidForPartyDialogue("Keldorn")
IfValidForPartyDialogue("Aerie")
~ THEN EXTERN ~AERIEJ~ 159
  IF ~  !IfValidForPartyDialogue("Cernd")
!IfValidForPartyDialogue("Nalia")
!IfValidForPartyDialogue("Korgan")
!IfValidForPartyDialogue("Anomen")
!IfValidForPartyDialogue("Keldorn")
!IfValidForPartyDialogue("Aerie")
IfValidForPartyDialogue("HaerDalis")
~ THEN EXTERN ~HAERDAJ~ 123
  IF ~  !IfValidForPartyDialogue("Cernd")
!IfValidForPartyDialogue("Nalia")
!IfValidForPartyDialogue("Korgan")
!IfValidForPartyDialogue("Anomen")
!IfValidForPartyDialogue("Keldorn")
!IfValidForPartyDialogue("Aerie")
!IfValidForPartyDialogue("HaerDalis")
IfValidForPartyDialogue("Viconia")
~ THEN EXTERN ~VICONIJ~ 159
  IF ~  !IfValidForPartyDialogue("Cernd")
!IfValidForPartyDialogue("Nalia")
!IfValidForPartyDialogue("Korgan")
!IfValidForPartyDialogue("Anomen")
!IfValidForPartyDialogue("Keldorn")
!IfValidForPartyDialogue("Aerie")
!IfValidForPartyDialogue("HaerDalis")
!IfValidForPartyDialogue("Viconia")
IfValidForPartyDialogue("Edwin")
~ THEN EXTERN ~EDWINJ~ 126
  IF ~  !IfValidForPartyDialogue("Cernd")
!IfValidForPartyDialogue("Nalia")
!IfValidForPartyDialogue("Korgan")
!IfValidForPartyDialogue("Anomen")
!IfValidForPartyDialogue("Keldorn")
!IfValidForPartyDialogue("Aerie")
!IfValidForPartyDialogue("HaerDalis")
!IfValidForPartyDialogue("Viconia")
!IfValidForPartyDialogue("Edwin")
IfValidForPartyDialogue("Jan")
~ THEN EXTERN ~JANJ~ 168
  IF ~  !IfValidForPartyDialogue("Cernd")
!IfValidForPartyDialogue("Nalia")
!IfValidForPartyDialogue("Korgan")
!IfValidForPartyDialogue("Anomen")
!IfValidForPartyDialogue("Keldorn")
!IfValidForPartyDialogue("Aerie")
!IfValidForPartyDialogue("HaerDalis")
!IfValidForPartyDialogue("Viconia")
!IfValidForPartyDialogue("Edwin")
!IfValidForPartyDialogue("Jan")
IfValidForPartyDialogue("Mazzy")
~ THEN EXTERN ~MAZZYJ~ 180
  IF ~  !IfValidForPartyDialogue("Cernd")
!IfValidForPartyDialogue("Nalia")
!IfValidForPartyDialogue("Korgan")
!IfValidForPartyDialogue("Anomen")
!IfValidForPartyDialogue("Keldorn")
!IfValidForPartyDialogue("Aerie")
!IfValidForPartyDialogue("HaerDalis")
!IfValidForPartyDialogue("Viconia")
!IfValidForPartyDialogue("Edwin")
!IfValidForPartyDialogue("Jan")
!IfValidForPartyDialogue("Mazzy")
IfValidForPartyDialogue("Valygar")
~ THEN EXTERN ~VALYGARJ~ 90
  IF ~  !IfValidForPartyDialogue("Cernd")
!IfValidForPartyDialogue("Nalia")
!IfValidForPartyDialogue("Korgan")
!IfValidForPartyDialogue("Anomen")
!IfValidForPartyDialogue("Keldorn")
!IfValidForPartyDialogue("Aerie")
!IfValidForPartyDialogue("HaerDalis")
!IfValidForPartyDialogue("Viconia")
!IfValidForPartyDialogue("Edwin")
!IfValidForPartyDialogue("Jan")
!IfValidForPartyDialogue("Mazzy")
!IfValidForPartyDialogue("Valygar")
IfValidForPartyDialogue("Jaheira")
~ THEN EXTERN ~JAHEIRAJ~ 482
  IF ~  !IfValidForPartyDialogue("Cernd")
!IfValidForPartyDialogue("Nalia")
!IfValidForPartyDialogue("Korgan")
!IfValidForPartyDialogue("Anomen")
!IfValidForPartyDialogue("Keldorn")
!IfValidForPartyDialogue("Aerie")
!IfValidForPartyDialogue("HaerDalis")
!IfValidForPartyDialogue("Viconia")
!IfValidForPartyDialogue("Edwin")
!IfValidForPartyDialogue("Jan")
!IfValidForPartyDialogue("Mazzy")
!IfValidForPartyDialogue("Valygar")
!IfValidForPartyDialogue("Jaheira")
IfValidForPartyDialogue("Minsc")
~ THEN EXTERN ~MINSCJ~ 179
  IF ~  Gender(Player1,MALE)
!IfValidForPartyDialogue("Cernd")
!IfValidForPartyDialogue("Nalia")
!IfValidForPartyDialogue("Korgan")
!IfValidForPartyDialogue("Anomen")
!IfValidForPartyDialogue("Keldorn")
!IfValidForPartyDialogue("Aerie")
!IfValidForPartyDialogue("HaerDalis")
!IfValidForPartyDialogue("Viconia")
!IfValidForPartyDialogue("Edwin")
!IfValidForPartyDialogue("Jan")
!IfValidForPartyDialogue("Mazzy")
!IfValidForPartyDialogue("Valygar")
!IfValidForPartyDialogue("Jaheira")
!IfValidForPartyDialogue("Minsc")
IfValidForPartyDialogue("Imoen2")
~ THEN EXTERN ~IMOEN2J~ 31
  IF ~  Gender(Player1,FEMALE)
!IfValidForPartyDialogue("Cernd")
!IfValidForPartyDialogue("Nalia")
!IfValidForPartyDialogue("Korgan")
!IfValidForPartyDialogue("Anomen")
!IfValidForPartyDialogue("Keldorn")
!IfValidForPartyDialogue("Aerie")
!IfValidForPartyDialogue("HaerDalis")
!IfValidForPartyDialogue("Viconia")
!IfValidForPartyDialogue("Edwin")
!IfValidForPartyDialogue("Jan")
!IfValidForPartyDialogue("Mazzy")
!IfValidForPartyDialogue("Valygar")
!IfValidForPartyDialogue("Jaheira")
!IfValidForPartyDialogue("Minsc")
IfValidForPartyDialogue("Imoen2")
~ THEN EXTERN ~IMOEN2J~ 39
  IF ~  Global("OHR_rintirenicushell2","GLOBAL",0)
InParty("rasaad")
IfValidForPartyDialogue("rasaad")
~ THEN DO ~SetGlobal("OHR_rintirenicushell2","GLOBAL",1)
~ EXTERN ~RASAADJ~ 315
  IF ~  Global("OHD_dintirenicushell2","GLOBAL",0)
InParty("Dorn")
IfValidForPartyDialogue("Dorn")
~ THEN DO ~SetGlobal("OHD_dintirenicushell2","GLOBAL",1)
~ EXTERN ~DORNJ~ 19
  IF ~  Global("OHH_hintirenicushell2","GLOBAL",0)
InParty("hexxat")
IfValidForPartyDialogue("hexxat")
~ THEN DO ~SetGlobal("OHH_hintirenicushell2","GLOBAL",1)
~ EXTERN ~HEXXATJ~ 272
END

IF ~~ THEN BEGIN 441 // from:
  SAY #98436 /* ~Enough with the blah blah blah. Let's SEE already.~ */
  IF ~  !IfValidForPartyDialogue("Cernd")
!IfValidForPartyDialogue("Nalia")
!IfValidForPartyDialogue("Korgan")
!IfValidForPartyDialogue("Anomen")
!IfValidForPartyDialogue("Keldorn")
!IfValidForPartyDialogue("Aerie")
!IfValidForPartyDialogue("HaerDalis")
!IfValidForPartyDialogue("Viconia")
!IfValidForPartyDialogue("Edwin")
!IfValidForPartyDialogue("Jan")
!IfValidForPartyDialogue("Mazzy")
!IfValidForPartyDialogue("Valygar")
!IfValidForPartyDialogue("Jaheira")
!IfValidForPartyDialogue("Minsc")
!IfValidForPartyDialogue("Imoen2")
~ THEN DO ~ClearAllActions()
StartCutSceneMode()
StartCutScene("cut85c")
~ EXIT
  IF ~  IfValidForPartyDialogue("Cernd")
~ THEN EXTERN ~CERNDJ~ 119
  IF ~  !IfValidForPartyDialogue("Cernd")
IfValidForPartyDialogue("Nalia")
~ THEN EXTERN ~NALIAJ~ 287
  IF ~  !IfValidForPartyDialogue("Cernd")
!IfValidForPartyDialogue("Nalia")
IfValidForPartyDialogue("Korgan")
~ THEN EXTERN ~KORGANJ~ 150
  IF ~  !IfValidForPartyDialogue("Cernd")
!IfValidForPartyDialogue("Nalia")
!IfValidForPartyDialogue("Korgan")
IfValidForPartyDialogue("Anomen")
~ THEN EXTERN ~ANOMENJ~ 276
  IF ~  !IfValidForPartyDialogue("Cernd")
!IfValidForPartyDialogue("Nalia")
!IfValidForPartyDialogue("Korgan")
!IfValidForPartyDialogue("Anomen")
IfValidForPartyDialogue("Keldorn")
~ THEN EXTERN ~KELDORJ~ 214
  IF ~  !IfValidForPartyDialogue("Cernd")
!IfValidForPartyDialogue("Nalia")
!IfValidForPartyDialogue("Korgan")
!IfValidForPartyDialogue("Anomen")
!IfValidForPartyDialogue("Keldorn")
IfValidForPartyDialogue("Aerie")
~ THEN EXTERN ~AERIEJ~ 159
  IF ~  !IfValidForPartyDialogue("Cernd")
!IfValidForPartyDialogue("Nalia")
!IfValidForPartyDialogue("Korgan")
!IfValidForPartyDialogue("Anomen")
!IfValidForPartyDialogue("Keldorn")
!IfValidForPartyDialogue("Aerie")
IfValidForPartyDialogue("HaerDalis")
~ THEN EXTERN ~HAERDAJ~ 123
  IF ~  !IfValidForPartyDialogue("Cernd")
!IfValidForPartyDialogue("Nalia")
!IfValidForPartyDialogue("Korgan")
!IfValidForPartyDialogue("Anomen")
!IfValidForPartyDialogue("Keldorn")
!IfValidForPartyDialogue("Aerie")
!IfValidForPartyDialogue("HaerDalis")
IfValidForPartyDialogue("Viconia")
~ THEN EXTERN ~VICONIJ~ 159
  IF ~  !IfValidForPartyDialogue("Cernd")
!IfValidForPartyDialogue("Nalia")
!IfValidForPartyDialogue("Korgan")
!IfValidForPartyDialogue("Anomen")
!IfValidForPartyDialogue("Keldorn")
!IfValidForPartyDialogue("Aerie")
!IfValidForPartyDialogue("HaerDalis")
!IfValidForPartyDialogue("Viconia")
IfValidForPartyDialogue("Edwin")
~ THEN EXTERN ~EDWINJ~ 126
  IF ~  !IfValidForPartyDialogue("Cernd")
!IfValidForPartyDialogue("Nalia")
!IfValidForPartyDialogue("Korgan")
!IfValidForPartyDialogue("Anomen")
!IfValidForPartyDialogue("Keldorn")
!IfValidForPartyDialogue("Aerie")
!IfValidForPartyDialogue("HaerDalis")
!IfValidForPartyDialogue("Viconia")
!IfValidForPartyDialogue("Edwin")
IfValidForPartyDialogue("Jan")
~ THEN EXTERN ~JANJ~ 168
  IF ~  !IfValidForPartyDialogue("Cernd")
!IfValidForPartyDialogue("Nalia")
!IfValidForPartyDialogue("Korgan")
!IfValidForPartyDialogue("Anomen")
!IfValidForPartyDialogue("Keldorn")
!IfValidForPartyDialogue("Aerie")
!IfValidForPartyDialogue("HaerDalis")
!IfValidForPartyDialogue("Viconia")
!IfValidForPartyDialogue("Edwin")
!IfValidForPartyDialogue("Jan")
IfValidForPartyDialogue("Mazzy")
~ THEN EXTERN ~MAZZYJ~ 180
  IF ~  !IfValidForPartyDialogue("Cernd")
!IfValidForPartyDialogue("Nalia")
!IfValidForPartyDialogue("Korgan")
!IfValidForPartyDialogue("Anomen")
!IfValidForPartyDialogue("Keldorn")
!IfValidForPartyDialogue("Aerie")
!IfValidForPartyDialogue("HaerDalis")
!IfValidForPartyDialogue("Viconia")
!IfValidForPartyDialogue("Edwin")
!IfValidForPartyDialogue("Jan")
!IfValidForPartyDialogue("Mazzy")
IfValidForPartyDialogue("Valygar")
~ THEN EXTERN ~VALYGARJ~ 90
  IF ~  !IfValidForPartyDialogue("Cernd")
!IfValidForPartyDialogue("Nalia")
!IfValidForPartyDialogue("Korgan")
!IfValidForPartyDialogue("Anomen")
!IfValidForPartyDialogue("Keldorn")
!IfValidForPartyDialogue("Aerie")
!IfValidForPartyDialogue("HaerDalis")
!IfValidForPartyDialogue("Viconia")
!IfValidForPartyDialogue("Edwin")
!IfValidForPartyDialogue("Jan")
!IfValidForPartyDialogue("Mazzy")
!IfValidForPartyDialogue("Valygar")
IfValidForPartyDialogue("Jaheira")
~ THEN EXTERN ~JAHEIRAJ~ 482
  IF ~  !IfValidForPartyDialogue("Cernd")
!IfValidForPartyDialogue("Nalia")
!IfValidForPartyDialogue("Korgan")
!IfValidForPartyDialogue("Anomen")
!IfValidForPartyDialogue("Keldorn")
!IfValidForPartyDialogue("Aerie")
!IfValidForPartyDialogue("HaerDalis")
!IfValidForPartyDialogue("Viconia")
!IfValidForPartyDialogue("Edwin")
!IfValidForPartyDialogue("Jan")
!IfValidForPartyDialogue("Mazzy")
!IfValidForPartyDialogue("Valygar")
!IfValidForPartyDialogue("Jaheira")
IfValidForPartyDialogue("Minsc")
~ THEN EXTERN ~MINSCJ~ 179
  IF ~  Gender(Player1,MALE)
!IfValidForPartyDialogue("Cernd")
!IfValidForPartyDialogue("Nalia")
!IfValidForPartyDialogue("Korgan")
!IfValidForPartyDialogue("Anomen")
!IfValidForPartyDialogue("Keldorn")
!IfValidForPartyDialogue("Aerie")
!IfValidForPartyDialogue("HaerDalis")
!IfValidForPartyDialogue("Viconia")
!IfValidForPartyDialogue("Edwin")
!IfValidForPartyDialogue("Jan")
!IfValidForPartyDialogue("Mazzy")
!IfValidForPartyDialogue("Valygar")
!IfValidForPartyDialogue("Jaheira")
!IfValidForPartyDialogue("Minsc")
IfValidForPartyDialogue("Imoen2")
~ THEN EXTERN ~IMOEN2J~ 31
  IF ~  Gender(Player1,FEMALE)
!IfValidForPartyDialogue("Cernd")
!IfValidForPartyDialogue("Nalia")
!IfValidForPartyDialogue("Korgan")
!IfValidForPartyDialogue("Anomen")
!IfValidForPartyDialogue("Keldorn")
!IfValidForPartyDialogue("Aerie")
!IfValidForPartyDialogue("HaerDalis")
!IfValidForPartyDialogue("Viconia")
!IfValidForPartyDialogue("Edwin")
!IfValidForPartyDialogue("Jan")
!IfValidForPartyDialogue("Mazzy")
!IfValidForPartyDialogue("Valygar")
!IfValidForPartyDialogue("Jaheira")
!IfValidForPartyDialogue("Minsc")
IfValidForPartyDialogue("Imoen2")
~ THEN EXTERN ~IMOEN2J~ 39
  IF ~  Global("OHR_rintirenicushell3","GLOBAL",0)
InParty("rasaad")
IfValidForPartyDialogue("rasaad")
~ THEN DO ~SetGlobal("OHR_rintirenicushell3","GLOBAL",1)
~ EXTERN ~RASAADJ~ 316
  IF ~  Global("OHD_dintirenicushell3","GLOBAL",0)
InParty("Dorn")
IfValidForPartyDialogue("Dorn")
~ THEN DO ~SetGlobal("OHD_dintirenicushell3","GLOBAL",1)
~ EXTERN ~DORNJ~ 20
  IF ~  Global("OHH_hintirenicushell3","GLOBAL",0)
InParty("hexxat")
IfValidForPartyDialogue("hexxat")
~ THEN DO ~SetGlobal("OHH_hintirenicushell3","GLOBAL",1)
~ EXTERN ~HEXXATJ~ 273
END

IF ~~ THEN BEGIN 442 // from:
  SAY #98436 /* ~Enough with the blah blah blah. Let's SEE already.~ */
  IF ~  !IfValidForPartyDialogue("Cernd")
!IfValidForPartyDialogue("Nalia")
!IfValidForPartyDialogue("Korgan")
!IfValidForPartyDialogue("Anomen")
!IfValidForPartyDialogue("Keldorn")
!IfValidForPartyDialogue("Aerie")
!IfValidForPartyDialogue("HaerDalis")
!IfValidForPartyDialogue("Viconia")
!IfValidForPartyDialogue("Edwin")
!IfValidForPartyDialogue("Jan")
!IfValidForPartyDialogue("Mazzy")
!IfValidForPartyDialogue("Valygar")
!IfValidForPartyDialogue("Jaheira")
!IfValidForPartyDialogue("Minsc")
!IfValidForPartyDialogue("Imoen2")
~ THEN DO ~ClearAllActions()
StartCutSceneMode()
StartCutScene("cut85c")
~ EXIT
  IF ~  IfValidForPartyDialogue("Cernd")
~ THEN EXTERN ~CERNDJ~ 119
  IF ~  !IfValidForPartyDialogue("Cernd")
IfValidForPartyDialogue("Nalia")
~ THEN EXTERN ~NALIAJ~ 287
  IF ~  !IfValidForPartyDialogue("Cernd")
!IfValidForPartyDialogue("Nalia")
IfValidForPartyDialogue("Korgan")
~ THEN EXTERN ~KORGANJ~ 150
  IF ~  !IfValidForPartyDialogue("Cernd")
!IfValidForPartyDialogue("Nalia")
!IfValidForPartyDialogue("Korgan")
IfValidForPartyDialogue("Anomen")
~ THEN EXTERN ~ANOMENJ~ 276
  IF ~  !IfValidForPartyDialogue("Cernd")
!IfValidForPartyDialogue("Nalia")
!IfValidForPartyDialogue("Korgan")
!IfValidForPartyDialogue("Anomen")
IfValidForPartyDialogue("Keldorn")
~ THEN EXTERN ~KELDORJ~ 214
  IF ~  !IfValidForPartyDialogue("Cernd")
!IfValidForPartyDialogue("Nalia")
!IfValidForPartyDialogue("Korgan")
!IfValidForPartyDialogue("Anomen")
!IfValidForPartyDialogue("Keldorn")
IfValidForPartyDialogue("Aerie")
~ THEN EXTERN ~AERIEJ~ 159
  IF ~  !IfValidForPartyDialogue("Cernd")
!IfValidForPartyDialogue("Nalia")
!IfValidForPartyDialogue("Korgan")
!IfValidForPartyDialogue("Anomen")
!IfValidForPartyDialogue("Keldorn")
!IfValidForPartyDialogue("Aerie")
IfValidForPartyDialogue("HaerDalis")
~ THEN EXTERN ~HAERDAJ~ 123
  IF ~  !IfValidForPartyDialogue("Cernd")
!IfValidForPartyDialogue("Nalia")
!IfValidForPartyDialogue("Korgan")
!IfValidForPartyDialogue("Anomen")
!IfValidForPartyDialogue("Keldorn")
!IfValidForPartyDialogue("Aerie")
!IfValidForPartyDialogue("HaerDalis")
IfValidForPartyDialogue("Viconia")
~ THEN EXTERN ~VICONIJ~ 159
  IF ~  !IfValidForPartyDialogue("Cernd")
!IfValidForPartyDialogue("Nalia")
!IfValidForPartyDialogue("Korgan")
!IfValidForPartyDialogue("Anomen")
!IfValidForPartyDialogue("Keldorn")
!IfValidForPartyDialogue("Aerie")
!IfValidForPartyDialogue("HaerDalis")
!IfValidForPartyDialogue("Viconia")
IfValidForPartyDialogue("Edwin")
~ THEN EXTERN ~EDWINJ~ 126
  IF ~  !IfValidForPartyDialogue("Cernd")
!IfValidForPartyDialogue("Nalia")
!IfValidForPartyDialogue("Korgan")
!IfValidForPartyDialogue("Anomen")
!IfValidForPartyDialogue("Keldorn")
!IfValidForPartyDialogue("Aerie")
!IfValidForPartyDialogue("HaerDalis")
!IfValidForPartyDialogue("Viconia")
!IfValidForPartyDialogue("Edwin")
IfValidForPartyDialogue("Jan")
~ THEN EXTERN ~JANJ~ 168
  IF ~  !IfValidForPartyDialogue("Cernd")
!IfValidForPartyDialogue("Nalia")
!IfValidForPartyDialogue("Korgan")
!IfValidForPartyDialogue("Anomen")
!IfValidForPartyDialogue("Keldorn")
!IfValidForPartyDialogue("Aerie")
!IfValidForPartyDialogue("HaerDalis")
!IfValidForPartyDialogue("Viconia")
!IfValidForPartyDialogue("Edwin")
!IfValidForPartyDialogue("Jan")
IfValidForPartyDialogue("Mazzy")
~ THEN EXTERN ~MAZZYJ~ 180
  IF ~  !IfValidForPartyDialogue("Cernd")
!IfValidForPartyDialogue("Nalia")
!IfValidForPartyDialogue("Korgan")
!IfValidForPartyDialogue("Anomen")
!IfValidForPartyDialogue("Keldorn")
!IfValidForPartyDialogue("Aerie")
!IfValidForPartyDialogue("HaerDalis")
!IfValidForPartyDialogue("Viconia")
!IfValidForPartyDialogue("Edwin")
!IfValidForPartyDialogue("Jan")
!IfValidForPartyDialogue("Mazzy")
IfValidForPartyDialogue("Valygar")
~ THEN EXTERN ~VALYGARJ~ 90
  IF ~  !IfValidForPartyDialogue("Cernd")
!IfValidForPartyDialogue("Nalia")
!IfValidForPartyDialogue("Korgan")
!IfValidForPartyDialogue("Anomen")
!IfValidForPartyDialogue("Keldorn")
!IfValidForPartyDialogue("Aerie")
!IfValidForPartyDialogue("HaerDalis")
!IfValidForPartyDialogue("Viconia")
!IfValidForPartyDialogue("Edwin")
!IfValidForPartyDialogue("Jan")
!IfValidForPartyDialogue("Mazzy")
!IfValidForPartyDialogue("Valygar")
IfValidForPartyDialogue("Jaheira")
~ THEN EXTERN ~JAHEIRAJ~ 482
  IF ~  !IfValidForPartyDialogue("Cernd")
!IfValidForPartyDialogue("Nalia")
!IfValidForPartyDialogue("Korgan")
!IfValidForPartyDialogue("Anomen")
!IfValidForPartyDialogue("Keldorn")
!IfValidForPartyDialogue("Aerie")
!IfValidForPartyDialogue("HaerDalis")
!IfValidForPartyDialogue("Viconia")
!IfValidForPartyDialogue("Edwin")
!IfValidForPartyDialogue("Jan")
!IfValidForPartyDialogue("Mazzy")
!IfValidForPartyDialogue("Valygar")
!IfValidForPartyDialogue("Jaheira")
IfValidForPartyDialogue("Minsc")
~ THEN EXTERN ~MINSCJ~ 179
  IF ~  !IfValidForPartyDialogue("Cernd")
!IfValidForPartyDialogue("Nalia")
!IfValidForPartyDialogue("Korgan")
!IfValidForPartyDialogue("Anomen")
!IfValidForPartyDialogue("Keldorn")
!IfValidForPartyDialogue("Aerie")
!IfValidForPartyDialogue("HaerDalis")
!IfValidForPartyDialogue("Viconia")
!IfValidForPartyDialogue("Edwin")
!IfValidForPartyDialogue("Jan")
!IfValidForPartyDialogue("Mazzy")
!IfValidForPartyDialogue("Valygar")
!IfValidForPartyDialogue("Jaheira")
!IfValidForPartyDialogue("Minsc")
IfValidForPartyDialogue("Imoen2")
Gender(Player1,MALE)
~ THEN EXTERN ~IMOEN2J~ 31
  IF ~  !IfValidForPartyDialogue("Cernd")
!IfValidForPartyDialogue("Nalia")
!IfValidForPartyDialogue("Korgan")
!IfValidForPartyDialogue("Anomen")
!IfValidForPartyDialogue("Keldorn")
!IfValidForPartyDialogue("Aerie")
!IfValidForPartyDialogue("HaerDalis")
!IfValidForPartyDialogue("Viconia")
!IfValidForPartyDialogue("Edwin")
!IfValidForPartyDialogue("Jan")
!IfValidForPartyDialogue("Mazzy")
!IfValidForPartyDialogue("Valygar")
!IfValidForPartyDialogue("Jaheira")
!IfValidForPartyDialogue("Minsc")
IfValidForPartyDialogue("Imoen2")
Gender(Player1,FEMALE)
~ THEN EXTERN ~IMOEN2J~ 39
  IF ~  Global("OHR_rintirenicushell4","GLOBAL",0)
InParty("rasaad")
IfValidForPartyDialogue("rasaad")
~ THEN DO ~SetGlobal("OHR_rintirenicushell4","GLOBAL",1)
~ EXTERN ~RASAADJ~ 317
  IF ~  Global("OHD_dintirenicushell4","GLOBAL",0)
InParty("Dorn")
IfValidForPartyDialogue("Dorn")
~ THEN DO ~SetGlobal("OHD_dintirenicushell4","GLOBAL",1)
~ EXTERN ~DORNJ~ 21
  IF ~  Global("OHH_hintirenicushell4","GLOBAL",0)
InParty("hexxat")
IfValidForPartyDialogue("hexxat")
~ THEN DO ~SetGlobal("OHH_hintirenicushell4","GLOBAL",1)
~ EXTERN ~HEXXATJ~ 274
END

IF ~~ THEN BEGIN 443 // from:
  SAY #98447 /* ~You're wrong about that, <CHARNAME>. I need to do this, and I'm going to do it.~ */
  IF ~  True()
~ THEN EXTERN ~PLAYER1~ 53
  IF ~  IfValidForPartyDialogue("Anomen")
Global("AnomenRomanceActive","GLOBAL",2)
~ THEN EXTERN ~PLAYER1~ 52
  IF ~  IfValidForPartyDialogue("Aerie")
Global("AerieRomanceActive","GLOBAL",2)
~ THEN EXTERN ~PLAYER1~ 51
  IF ~  IfValidForPartyDialogue("Viconia")
Global("ViconiaRomanceActive","GLOBAL",2)
~ THEN EXTERN ~PLAYER1~ 50
  IF ~  IfValidForPartyDialogue("Jaheira")
Global("JaheiraRomanceActive","GLOBAL",2)
~ THEN EXTERN ~PLAYER1~ 49
  IF ~  IfValidForPartyDialogue("Anomen")
!Global("AnomenRomanceActive","GLOBAL",2)
~ THEN EXTERN ~PLAYER1~ 48
  IF ~  IfValidForPartyDialogue("Aerie")
!Global("AerieRomanceActive","GLOBAL",2)
~ THEN EXTERN ~PLAYER1~ 47
  IF ~  IfValidForPartyDialogue("Viconia")
!Global("ViconiaRomanceActive","GLOBAL",2)
~ THEN EXTERN ~PLAYER1~ 46
  IF ~  IfValidForPartyDialogue("Jaheira")
!Global("JaheiraRomanceActive","GLOBAL",2)
~ THEN EXTERN ~PLAYER1~ 45
  IF ~  IfValidForPartyDialogue("Cernd")
~ THEN EXTERN ~PLAYER1~ 44
  IF ~  IfValidForPartyDialogue("Nalia")
~ THEN EXTERN ~PLAYER1~ 43
  IF ~  IfValidForPartyDialogue("Korgan")
~ THEN EXTERN ~PLAYER1~ 42
  IF ~  IfValidForPartyDialogue("Keldorn")
~ THEN EXTERN ~PLAYER1~ 41
  IF ~  IfValidForPartyDialogue("HaerDalis")
~ THEN EXTERN ~PLAYER1~ 40
  IF ~  IfValidForPartyDialogue("Edwin")
~ THEN EXTERN ~PLAYER1~ 39
  IF ~  IfValidForPartyDialogue("Jan")
~ THEN EXTERN ~PLAYER1~ 38
  IF ~  IfValidForPartyDialogue("Mazzy")
~ THEN EXTERN ~PLAYER1~ 37
  IF ~  IfValidForPartyDialogue("Valygar")
~ THEN EXTERN ~PLAYER1~ 36
  IF ~  IfValidForPartyDialogue("Minsc")
~ THEN EXTERN ~PLAYER1~ 35
  IF ~  IfValidForPartyDialogue("Imoen2")
~ THEN EXTERN ~PLAYER1~ 34
  IF ~  InParty("rasaad")
IfValidForPartyDialogue("rasaad")
InMyArea("rasaad")
!Global("RasaadRomanceActive","GLOBAL",2)
Global("OHR_TreeofLife","GLOBAL",0)
~ THEN EXTERN ~PLAYER1~ 55
  IF ~  InParty("rasaad")
IfValidForPartyDialogue("rasaad")
InMyArea("rasaad")
Global("RasaadRomanceActive","GLOBAL",2)
Global("OHR_TreeofLife","GLOBAL",0)
~ THEN EXTERN ~PLAYER1~ 56
  IF ~  InParty("wilson")
IfValidForPartyDialogue("wilson")
InMyArea("wilson")
Global("OHR_WilsonTreeofLife","GLOBAL",0)
~ THEN EXTERN ~PLAYER1~ 57
  IF ~  InParty("Dorn")
IfValidForPartyDialogue("Dorn")
InMyArea("Dorn")
!Global("DornRomanceActive","GLOBAL",2)
Global("OHD_TreeofLife","GLOBAL",0)
~ THEN EXTERN ~PLAYER1~ 58
  IF ~  InParty("Dorn")
IfValidForPartyDialogue("Dorn")
InMyArea("Dorn")
Global("DornRomanceActive","GLOBAL",2)
Global("OHD_TreeofLife","GLOBAL",0)
~ THEN EXTERN ~PLAYER1~ 59
  IF ~  InParty("hexxat")
IfValidForPartyDialogue("hexxat")
InMyArea("hexxat")
!Global("hexxatRomanceActive","GLOBAL",2)
Global("OHH_TreeofLife","GLOBAL",0)
~ THEN EXTERN ~PLAYER1~ 60
  IF ~  InParty("hexxat")
IfValidForPartyDialogue("hexxat")
InMyArea("hexxat")
Global("hexxatRomanceActive","GLOBAL",2)
Global("OHH_TreeofLife","GLOBAL",0)
~ THEN EXTERN ~PLAYER1~ 61
END

IF ~~ THEN BEGIN 444 // from:
  SAY #98448 /* ~Well, it's a little late to tell me not to get involved in fights that aren't mine NOW, <CHARNAME>. Where were you, like, a year ago?~ */
  IF ~  True()
~ THEN EXTERN ~PLAYER1~ 53
  IF ~  IfValidForPartyDialogue("Anomen")
Global("AnomenRomanceActive","GLOBAL",2)
~ THEN EXTERN ~PLAYER1~ 52
  IF ~  IfValidForPartyDialogue("Aerie")
Global("AerieRomanceActive","GLOBAL",2)
~ THEN EXTERN ~PLAYER1~ 51
  IF ~  IfValidForPartyDialogue("Viconia")
Global("ViconiaRomanceActive","GLOBAL",2)
~ THEN EXTERN ~PLAYER1~ 50
  IF ~  IfValidForPartyDialogue("Jaheira")
Global("JaheiraRomanceActive","GLOBAL",2)
~ THEN EXTERN ~PLAYER1~ 49
  IF ~  IfValidForPartyDialogue("Anomen")
!Global("AnomenRomanceActive","GLOBAL",2)
~ THEN EXTERN ~PLAYER1~ 48
  IF ~  IfValidForPartyDialogue("Aerie")
!Global("AerieRomanceActive","GLOBAL",2)
~ THEN EXTERN ~PLAYER1~ 47
  IF ~  IfValidForPartyDialogue("Viconia")
!Global("ViconiaRomanceActive","GLOBAL",2)
~ THEN EXTERN ~PLAYER1~ 46
  IF ~  IfValidForPartyDialogue("Jaheira")
!Global("JaheiraRomanceActive","GLOBAL",2)
~ THEN EXTERN ~PLAYER1~ 45
  IF ~  IfValidForPartyDialogue("Cernd")
~ THEN EXTERN ~PLAYER1~ 44
  IF ~  IfValidForPartyDialogue("Nalia")
~ THEN EXTERN ~PLAYER1~ 43
  IF ~  IfValidForPartyDialogue("Korgan")
~ THEN EXTERN ~PLAYER1~ 42
  IF ~  IfValidForPartyDialogue("Keldorn")
~ THEN EXTERN ~PLAYER1~ 41
  IF ~  IfValidForPartyDialogue("HaerDalis")
~ THEN EXTERN ~PLAYER1~ 40
  IF ~  IfValidForPartyDialogue("Edwin")
~ THEN EXTERN ~PLAYER1~ 39
  IF ~  IfValidForPartyDialogue("Jan")
~ THEN EXTERN ~PLAYER1~ 38
  IF ~  IfValidForPartyDialogue("Mazzy")
~ THEN EXTERN ~PLAYER1~ 37
  IF ~  IfValidForPartyDialogue("Valygar")
~ THEN EXTERN ~PLAYER1~ 36
  IF ~  IfValidForPartyDialogue("Minsc")
~ THEN EXTERN ~PLAYER1~ 35
  IF ~  IfValidForPartyDialogue("Imoen2")
~ THEN EXTERN ~PLAYER1~ 34
  IF ~  InParty("rasaad")
IfValidForPartyDialogue("rasaad")
InMyArea("rasaad")
!Global("RasaadRomanceActive","GLOBAL",2)
Global("OHR_TreeofLife","GLOBAL",0)
~ THEN EXTERN ~PLAYER1~ 55
  IF ~  InParty("rasaad")
IfValidForPartyDialogue("rasaad")
InMyArea("rasaad")
Global("RasaadRomanceActive","GLOBAL",2)
Global("OHR_TreeofLife","GLOBAL",0)
~ THEN EXTERN ~PLAYER1~ 56
  IF ~  InParty("wilson")
IfValidForPartyDialogue("wilson")
InMyArea("wilson")
Global("OHR_WilsonTreeofLife","GLOBAL",0)
~ THEN EXTERN ~PLAYER1~ 57
  IF ~  InParty("Dorn")
IfValidForPartyDialogue("Dorn")
InMyArea("Dorn")
!Global("DornRomanceActive","GLOBAL",2)
Global("OHD_TreeofLife","GLOBAL",0)
~ THEN EXTERN ~PLAYER1~ 58
  IF ~  InParty("Dorn")
IfValidForPartyDialogue("Dorn")
InMyArea("Dorn")
Global("DornRomanceActive","GLOBAL",2)
Global("OHD_TreeofLife","GLOBAL",0)
~ THEN EXTERN ~PLAYER1~ 59
  IF ~  InParty("hexxat")
IfValidForPartyDialogue("hexxat")
InMyArea("hexxat")
!Global("hexxatRomanceActive","GLOBAL",2)
Global("OHH_TreeofLife","GLOBAL",0)
~ THEN EXTERN ~PLAYER1~ 60
  IF ~  InParty("hexxat")
IfValidForPartyDialogue("hexxat")
InMyArea("hexxat")
Global("hexxatRomanceActive","GLOBAL",2)
Global("OHH_TreeofLife","GLOBAL",0)
~ THEN EXTERN ~PLAYER1~ 61
END

IF ~~ THEN BEGIN 445 // from:
  SAY #98449 /* ~Oh no. I don't want this, not at all. Not even a teensy, tiny bit.~ */
  IF ~~ THEN GOTO 446
END

IF ~~ THEN BEGIN 446 // from: 445.0
  SAY #98450 /* ~But I'm going to do it all the same.~ */
  IF ~  True()
~ THEN EXTERN ~PLAYER1~ 53
  IF ~  IfValidForPartyDialogue("Anomen")
Global("AnomenRomanceActive","GLOBAL",2)
~ THEN EXTERN ~PLAYER1~ 52
  IF ~  IfValidForPartyDialogue("Aerie")
Global("AerieRomanceActive","GLOBAL",2)
~ THEN EXTERN ~PLAYER1~ 51
  IF ~  IfValidForPartyDialogue("Viconia")
Global("ViconiaRomanceActive","GLOBAL",2)
~ THEN EXTERN ~PLAYER1~ 50
  IF ~  IfValidForPartyDialogue("Jaheira")
Global("JaheiraRomanceActive","GLOBAL",2)
~ THEN EXTERN ~PLAYER1~ 49
  IF ~  IfValidForPartyDialogue("Anomen")
!Global("AnomenRomanceActive","GLOBAL",2)
~ THEN EXTERN ~PLAYER1~ 48
  IF ~  IfValidForPartyDialogue("Aerie")
!Global("AerieRomanceActive","GLOBAL",2)
~ THEN EXTERN ~PLAYER1~ 47
  IF ~  IfValidForPartyDialogue("Viconia")
!Global("ViconiaRomanceActive","GLOBAL",2)
~ THEN EXTERN ~PLAYER1~ 46
  IF ~  IfValidForPartyDialogue("Jaheira")
!Global("JaheiraRomanceActive","GLOBAL",2)
~ THEN EXTERN ~PLAYER1~ 45
  IF ~  IfValidForPartyDialogue("Cernd")
~ THEN EXTERN ~PLAYER1~ 44
  IF ~  IfValidForPartyDialogue("Nalia")
~ THEN EXTERN ~PLAYER1~ 43
  IF ~  IfValidForPartyDialogue("Korgan")
~ THEN EXTERN ~PLAYER1~ 42
  IF ~  IfValidForPartyDialogue("Keldorn")
~ THEN EXTERN ~PLAYER1~ 41
  IF ~  IfValidForPartyDialogue("HaerDalis")
~ THEN EXTERN ~PLAYER1~ 40
  IF ~  IfValidForPartyDialogue("Edwin")
~ THEN EXTERN ~PLAYER1~ 39
  IF ~  IfValidForPartyDialogue("Jan")
~ THEN EXTERN ~PLAYER1~ 38
  IF ~  IfValidForPartyDialogue("Mazzy")
~ THEN EXTERN ~PLAYER1~ 37
  IF ~  IfValidForPartyDialogue("Valygar")
~ THEN EXTERN ~PLAYER1~ 36
  IF ~  IfValidForPartyDialogue("Minsc")
~ THEN EXTERN ~PLAYER1~ 35
  IF ~  IfValidForPartyDialogue("Imoen2")
~ THEN EXTERN ~PLAYER1~ 34
  IF ~  InParty("rasaad")
IfValidForPartyDialogue("rasaad")
InMyArea("rasaad")
!Global("RasaadRomanceActive","GLOBAL",2)
Global("OHR_TreeofLife","GLOBAL",0)
~ THEN EXTERN ~PLAYER1~ 55
  IF ~  InParty("rasaad")
IfValidForPartyDialogue("rasaad")
InMyArea("rasaad")
Global("RasaadRomanceActive","GLOBAL",2)
Global("OHR_TreeofLife","GLOBAL",0)
~ THEN EXTERN ~PLAYER1~ 56
  IF ~  InParty("wilson")
IfValidForPartyDialogue("wilson")
InMyArea("wilson")
Global("OHR_WilsonTreeofLife","GLOBAL",0)
~ THEN EXTERN ~PLAYER1~ 57
  IF ~  InParty("Dorn")
IfValidForPartyDialogue("Dorn")
InMyArea("Dorn")
!Global("DornRomanceActive","GLOBAL",2)
Global("OHD_TreeofLife","GLOBAL",0)
~ THEN EXTERN ~PLAYER1~ 58
  IF ~  InParty("Dorn")
IfValidForPartyDialogue("Dorn")
InMyArea("Dorn")
Global("DornRomanceActive","GLOBAL",2)
Global("OHD_TreeofLife","GLOBAL",0)
~ THEN EXTERN ~PLAYER1~ 59
  IF ~  InParty("hexxat")
IfValidForPartyDialogue("hexxat")
InMyArea("hexxat")
!Global("hexxatRomanceActive","GLOBAL",2)
Global("OHH_TreeofLife","GLOBAL",0)
~ THEN EXTERN ~PLAYER1~ 60
  IF ~  InParty("hexxat")
IfValidForPartyDialogue("hexxat")
InMyArea("hexxat")
Global("hexxatRomanceActive","GLOBAL",2)
Global("OHH_TreeofLife","GLOBAL",0)
~ THEN EXTERN ~PLAYER1~ 61
END

IF ~~ THEN BEGIN 447 // from:
  SAY #98438 /* ~At a loss for words, <CHARNAME>? That isn't like you.~ */
  IF ~~ THEN GOTO 448
END

IF ~~ THEN BEGIN 448 // from: 447.0
  SAY #98439 /* ~But I'm glad. I've something I want to say to you.~ */
  IF ~~ THEN GOTO 449
END

IF ~~ THEN BEGIN 449 // from: 448.0
  SAY #98440 /* ~We both know what's coming next. We both know one of us might not make it out alive.~ */
  IF ~~ THEN GOTO 450
END

IF ~~ THEN BEGIN 450 // from: 449.0
  SAY #98441 /* ~I want— I need you to know that, if it comes to that... I hope you're the one who doesn't make it.~ */
  IF ~~ THEN GOTO 451
END

IF ~~ THEN BEGIN 451 // from: 450.0
  SAY #98442 /* ~Joking! I'm joking!~ */
  IF ~~ THEN GOTO 452
END

IF ~~ THEN BEGIN 452 // from: 451.0
  SAY #98443 /* ~Look, let's just—let's just do this all right? Together. With no regrets.~ */
  IF ~~ THEN GOTO 453
END

IF ~~ THEN BEGIN 453 // from: 452.0
  SAY #98444 /* ~Let's get your soul back, and then we'll go from there. Okay?~ */
  IF ~  True()
~ THEN EXTERN ~PLAYER1~ 53
  IF ~  IfValidForPartyDialogue("Anomen")
Global("AnomenRomanceActive","GLOBAL",2)
~ THEN EXTERN ~PLAYER1~ 52
  IF ~  IfValidForPartyDialogue("Aerie")
Global("AerieRomanceActive","GLOBAL",2)
~ THEN EXTERN ~PLAYER1~ 51
  IF ~  IfValidForPartyDialogue("Viconia")
Global("ViconiaRomanceActive","GLOBAL",2)
~ THEN EXTERN ~PLAYER1~ 50
  IF ~  IfValidForPartyDialogue("Jaheira")
Global("JaheiraRomanceActive","GLOBAL",2)
~ THEN EXTERN ~PLAYER1~ 49
  IF ~  IfValidForPartyDialogue("Anomen")
!Global("AnomenRomanceActive","GLOBAL",2)
~ THEN EXTERN ~PLAYER1~ 48
  IF ~  IfValidForPartyDialogue("Aerie")
!Global("AerieRomanceActive","GLOBAL",2)
~ THEN EXTERN ~PLAYER1~ 47
  IF ~  IfValidForPartyDialogue("Viconia")
!Global("ViconiaRomanceActive","GLOBAL",2)
~ THEN EXTERN ~PLAYER1~ 46
  IF ~  IfValidForPartyDialogue("Jaheira")
!Global("JaheiraRomanceActive","GLOBAL",2)
~ THEN EXTERN ~PLAYER1~ 45
  IF ~  IfValidForPartyDialogue("Cernd")
~ THEN EXTERN ~PLAYER1~ 44
  IF ~  IfValidForPartyDialogue("Nalia")
~ THEN EXTERN ~PLAYER1~ 43
  IF ~  IfValidForPartyDialogue("Korgan")
~ THEN EXTERN ~PLAYER1~ 42
  IF ~  IfValidForPartyDialogue("Keldorn")
~ THEN EXTERN ~PLAYER1~ 41
  IF ~  IfValidForPartyDialogue("HaerDalis")
~ THEN EXTERN ~PLAYER1~ 40
  IF ~  IfValidForPartyDialogue("Edwin")
~ THEN EXTERN ~PLAYER1~ 39
  IF ~  IfValidForPartyDialogue("Jan")
~ THEN EXTERN ~PLAYER1~ 38
  IF ~  IfValidForPartyDialogue("Mazzy")
~ THEN EXTERN ~PLAYER1~ 37
  IF ~  IfValidForPartyDialogue("Valygar")
~ THEN EXTERN ~PLAYER1~ 36
  IF ~  IfValidForPartyDialogue("Minsc")
~ THEN EXTERN ~PLAYER1~ 35
  IF ~  IfValidForPartyDialogue("Imoen2")
~ THEN EXTERN ~PLAYER1~ 34
  IF ~  InParty("rasaad")
IfValidForPartyDialogue("rasaad")
InMyArea("rasaad")
!Global("RasaadRomanceActive","GLOBAL",2)
Global("OHR_TreeofLife","GLOBAL",0)
~ THEN EXTERN ~PLAYER1~ 55
  IF ~  InParty("rasaad")
IfValidForPartyDialogue("rasaad")
InMyArea("rasaad")
Global("RasaadRomanceActive","GLOBAL",2)
Global("OHR_TreeofLife","GLOBAL",0)
~ THEN EXTERN ~PLAYER1~ 56
  IF ~  InParty("wilson")
IfValidForPartyDialogue("wilson")
InMyArea("wilson")
Global("OHR_WilsonTreeofLife","GLOBAL",0)
~ THEN EXTERN ~PLAYER1~ 57
  IF ~  InParty("Dorn")
IfValidForPartyDialogue("Dorn")
InMyArea("Dorn")
!Global("DornRomanceActive","GLOBAL",2)
Global("OHD_TreeofLife","GLOBAL",0)
~ THEN EXTERN ~PLAYER1~ 58
  IF ~  InParty("Dorn")
IfValidForPartyDialogue("Dorn")
InMyArea("Dorn")
Global("DornRomanceActive","GLOBAL",2)
Global("OHD_TreeofLife","GLOBAL",0)
~ THEN EXTERN ~PLAYER1~ 59
  IF ~  InParty("hexxat")
IfValidForPartyDialogue("hexxat")
InMyArea("hexxat")
!Global("hexxatRomanceActive","GLOBAL",2)
Global("OHH_TreeofLife","GLOBAL",0)
~ THEN EXTERN ~PLAYER1~ 60
  IF ~  InParty("hexxat")
IfValidForPartyDialogue("hexxat")
InMyArea("hexxat")
Global("hexxatRomanceActive","GLOBAL",2)
Global("OHH_TreeofLife","GLOBAL",0)
~ THEN EXTERN ~PLAYER1~ 61
END

IF ~~ THEN BEGIN 454 // from:
  SAY #98451 /* ~Well, that's that.~ */
  IF ~~ THEN GOTO 455
END

IF ~~ THEN BEGIN 455 // from: 454.0
  SAY #98452 /* ~That IS that, isn't it?~ */
  IF ~~ THEN GOTO 456
END

IF ~~ THEN BEGIN 456 // from: 455.0
  SAY #98453 /* ~<CHARNAME>?~ */
  IF ~~ THEN GOTO 457
END

IF ~~ THEN BEGIN 457 // from: 456.0
  SAY #98454 /* ~Please tell me that that is that.~ */
  IF ~~ THEN EXTERN ~PLAYER1~ 17
END

IF ~~ THEN BEGIN 458 // from:
  SAY #98455 /* ~<CHARNAME>, what's—are you okay?~ */
  IF ~~ THEN REPLY #98474 /* ~I'm fine.~ */ GOTO 459
  IF ~~ THEN REPLY #98475 /* ~Great. For a second, I felt like I wasn't in control. It was liberating.~ */ GOTO 460
  IF ~~ THEN REPLY #98476 /* ~For a moment, I felt strange—like I wasn't in control.~ */ GOTO 460
END

IF ~~ THEN BEGIN 459 // from: 458.0
  SAY #98456 /* ~Are you sure? You didn't LOOK fine. Are you sure the ritual didn't affect you more than you're letting on?~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 460 // from: 458.1 458.2
  SAY #98457 /* ~Oh, great. THAT's reassuring.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 461 // from:
  SAY #98458 /* ~<CHARNAME>? Are you... you?~ */
  IF ~~ THEN GOTO 462
END

IF ~~ THEN BEGIN 462 // from: 461.0
  SAY #98459 /* ~Yes? Good, good. Glad to hear it.~ */
  IF ~~ THEN GOTO 463
END

IF ~~ THEN BEGIN 463 // from: 462.0
  SAY #98460 /* ~Now WHAT IN THE NINE HELLS WAS THAT THING YOU JUST TURNED INTO?~ */
  IF ~~ THEN GOTO 464
END

IF ~~ THEN BEGIN 464 // from: 463.0
  SAY #98461 /* ~You know what, I don't think I want to know. No, I definitely do not want to know.~ */
  IF ~~ THEN GOTO 465
END

IF ~~ THEN BEGIN 465 // from: 464.0
  SAY #98462 /* ~Just don't do it again, please.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 466 // from:
  SAY #98463 /* ~Oh, thank the gods, you're awake. I was getting worried.~ */
  IF ~~ THEN GOTO 467
END

IF ~~ THEN BEGIN 467 // from: 466.0
  SAY #98464 /* ~Er.~ */
  IF ~~ THEN GOTO 468
END

IF ~~ THEN BEGIN 468 // from: 467.0
  SAY #98465 /* ~I was getting worried-er.~ */
  IF ~~ THEN REPLY #98477 /* ~Get away from me, Neera, quickly! It's happening again!~ */ DO ~SetGlobal("EndangerLovedOne","GLOBAL",91)
~ GOTO 469
  IF ~~ THEN REPLY #98478 /* ~Not worried-er enough. Move, get away from me, NOW! Something's happening!~ */ DO ~SetGlobal("EndangerLovedOne","GLOBAL",91)
~ GOTO 469
  IF ~~ THEN REPLY #98479 /* ~I'm transforming again; I can feel it. If you value your life, get away from me!~ */ DO ~SetGlobal("EndangerLovedOne","GLOBAL",91)
~ GOTO 469
END

IF ~~ THEN BEGIN 469 // from: 468.0 468.1 468.2
  SAY #98466 /* ~What's that? Your lips are moving, but you aren't saying anything... Speak up!~ */
  IF ~~ THEN DO ~ActionOverride(Player1,ReallyForceSpell(Myself,SLAYER_CHANGE))
~ EXIT
END

IF ~~ THEN BEGIN 470 // from:
  SAY #98467 /* ~Wow, <CHARNAME>. You've really got ISSUES, don't you?~ */
  IF ~~ THEN REPLY #98480 /* ~To put it mildly. This is going to happen again, Neera. I can't control it. ~ */ DO ~SetGlobal("DrowTalk","GLOBAL",5)
~ GOTO 472
  IF ~~ THEN REPLY #98481 /* ~I tried to warn you.~ */ DO ~SetGlobal("DrowTalk","GLOBAL",5)
~ GOTO 471
  IF ~~ THEN REPLY #98482 /* ~You think this is a joke?~ */ DO ~SetGlobal("DrowTalk","GLOBAL",5)
~ GOTO 473
END

IF ~~ THEN BEGIN 471 // from: 470.1
  SAY #98468 /* ~Next time, try HARDER.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 472 // from: 470.0
  SAY #98469 /* ~Yeah, I kinda noticed. We'll have to do something about it eventually. For now, we've got other things to worry about.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 473 // from: 470.2
  SAY #98470 /* ~No. No, no, no, no, no, no. Jokes are funny. This is the exact opposite of funny. But it's also something to worry about another time. Come on, we've got to get moving.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 474 // from:
  SAY #98402 /* ~Cowled Wizards are nearly as bad as Red ones, <CHARNAME>. You can't go along with this.~ */
  IF ~~ THEN EXTERN ~TOLGER~ 71
  IF ~  IfValidForPartyDialogue("neera")
~ THEN GOTO 475
END

IF ~~ THEN BEGIN 475 // from: 474.1
  SAY #98403 /* ~You're seriously considering this? I tell you they can't be trusted!~ */
  IF ~~ THEN EXTERN ~TOLGER~ 71
END

IF ~~ THEN BEGIN 476 // from:
  SAY #98404 /* ~I know what it's like to have wizards wanting to claim your body for their own. We've got to stop the Cowled Wizards from doing anything to Valygar.~ */
  IF ~  !IfValidForPartyDialogue("Keldorn")
!IfValidForPartyDialogue("Mazzy")
!IfValidForPartyDialogue("Minsc")
~ THEN EXTERN ~VALYGAR~ 2
  IF ~  IfValidForPartyDialogue("Keldorn")
~ THEN EXTERN ~KELDORJ~ 110
  IF ~  !IfValidForPartyDialogue("Keldorn")
IfValidForPartyDialogue("Mazzy")
~ THEN EXTERN ~MAZZYJ~ 128
  IF ~  !IfValidForPartyDialogue("Keldorn")
!IfValidForPartyDialogue("Mazzy")
IfValidForPartyDialogue("Minsc")
~ THEN EXTERN ~MINSCJ~ 101
END

IF ~~ THEN BEGIN 477 // from:
  SAY #98405 /* ~You can't do this, <CHARNAME>. It's not right. It's—it's WRONG.~ */
  IF ~  !IfValidForPartyDialogue("Keldorn")
!IfValidForPartyDialogue("Anomen")
!IfValidForPartyDialogue("Mazzy")
!IfValidForPartyDialogue("Minsc")
!IfValidForPartyDialogue("Aerie")
~ THEN UNSOLVED_JOURNAL #16343 /* ~The hunt for Valygar Corthala

I have discovered Valygar Corthala, a ranger hiding in his cabin in the Umar Hills from the Cowled Wizards. No doubt I shall be rewarded should I bring his body to them in Athkatla.~ */ EXIT
  IF ~  IfValidForPartyDialogue("Keldorn")
ReactionGT(Player1,13)
~ THEN JOURNAL #16343 /* ~The hunt for Valygar Corthala

I have discovered Valygar Corthala, a ranger hiding in his cabin in the Umar Hills from the Cowled Wizards. No doubt I shall be rewarded should I bring his body to them in Athkatla.~ */ EXTERN ~KELDORJ~ 111
  IF ~  IfValidForPartyDialogue("Keldorn")
ReactionLT(Player1,NEUTRAL_UPPER)
~ THEN UNSOLVED_JOURNAL #16343 /* ~The hunt for Valygar Corthala

I have discovered Valygar Corthala, a ranger hiding in his cabin in the Umar Hills from the Cowled Wizards. No doubt I shall be rewarded should I bring his body to them in Athkatla.~ */ EXTERN ~KELDORJ~ 112
  IF ~  !IfValidForPartyDialogue("Keldorn")
IfValidForPartyDialogue("Anomen")
~ THEN UNSOLVED_JOURNAL #16343 /* ~The hunt for Valygar Corthala

I have discovered Valygar Corthala, a ranger hiding in his cabin in the Umar Hills from the Cowled Wizards. No doubt I shall be rewarded should I bring his body to them in Athkatla.~ */ EXTERN ~ANOMENJ~ 185
  IF ~  !IfValidForPartyDialogue("Keldorn")
!IfValidForPartyDialogue("Anomen")
IfValidForPartyDialogue("Mazzy")
ReactionGT(Player1,13)
~ THEN UNSOLVED_JOURNAL #16343 /* ~The hunt for Valygar Corthala

I have discovered Valygar Corthala, a ranger hiding in his cabin in the Umar Hills from the Cowled Wizards. No doubt I shall be rewarded should I bring his body to them in Athkatla.~ */ EXTERN ~MAZZYJ~ 129
  IF ~  !IfValidForPartyDialogue("Keldorn")
!IfValidForPartyDialogue("Anomen")
IfValidForPartyDialogue("Mazzy")
ReactionLT(Player1,NEUTRAL_UPPER)
~ THEN UNSOLVED_JOURNAL #16343 /* ~The hunt for Valygar Corthala

I have discovered Valygar Corthala, a ranger hiding in his cabin in the Umar Hills from the Cowled Wizards. No doubt I shall be rewarded should I bring his body to them in Athkatla.~ */ EXTERN ~MAZZYJ~ 130
  IF ~  !IfValidForPartyDialogue("Keldorn")
!IfValidForPartyDialogue("Anomen")
!IfValidForPartyDialogue("Mazzy")
IfValidForPartyDialogue("Minsc")
ReactionGT(Player1,13)
~ THEN UNSOLVED_JOURNAL #16343 /* ~The hunt for Valygar Corthala

I have discovered Valygar Corthala, a ranger hiding in his cabin in the Umar Hills from the Cowled Wizards. No doubt I shall be rewarded should I bring his body to them in Athkatla.~ */ EXTERN ~MINSCJ~ 102
  IF ~  !IfValidForPartyDialogue("Keldorn")
!IfValidForPartyDialogue("Anomen")
!IfValidForPartyDialogue("Mazzy")
IfValidForPartyDialogue("Minsc")
ReactionLT(Player1,NEUTRAL_UPPER)
~ THEN UNSOLVED_JOURNAL #16343 /* ~The hunt for Valygar Corthala

I have discovered Valygar Corthala, a ranger hiding in his cabin in the Umar Hills from the Cowled Wizards. No doubt I shall be rewarded should I bring his body to them in Athkatla.~ */ EXTERN ~MINSCJ~ 103
  IF ~  !IfValidForPartyDialogue("Keldorn")
!IfValidForPartyDialogue("Anomen")
!IfValidForPartyDialogue("Mazzy")
!IfValidForPartyDialogue("Minsc")
IfValidForPartyDialogue("Aerie")
ReactionGT(Player1,10)
~ THEN UNSOLVED_JOURNAL #16343 /* ~The hunt for Valygar Corthala

I have discovered Valygar Corthala, a ranger hiding in his cabin in the Umar Hills from the Cowled Wizards. No doubt I shall be rewarded should I bring his body to them in Athkatla.~ */ EXTERN ~AERIEJ~ 61
  IF ~  !IfValidForPartyDialogue("Keldorn")
!IfValidForPartyDialogue("Anomen")
!IfValidForPartyDialogue("Mazzy")
!IfValidForPartyDialogue("Minsc")
IfValidForPartyDialogue("Aerie")
ReactionLT(Player1,11)
~ THEN UNSOLVED_JOURNAL #16343 /* ~The hunt for Valygar Corthala

I have discovered Valygar Corthala, a ranger hiding in his cabin in the Umar Hills from the Cowled Wizards. No doubt I shall be rewarded should I bring his body to them in Athkatla.~ */ EXTERN ~AERIEJ~ 60
END

IF ~~ THEN BEGIN 478 // from:
  SAY #98410 /* ~Are you calling me Pinky?~ */
  IF ~~ THEN EXTERN ~WAYLANE~ 27
END

IF ~~ THEN BEGIN 479 // from:
  SAY #98411 /* ~Give me 500 gold pieces and I'll forget you called me Pinky.~ */
  IF ~~ THEN EXTERN ~WAYLANE~ 28
END

IF ~~ THEN BEGIN 480 // from:
  SAY #98412 /* ~You really like my hair?~ */
  IF ~~ THEN EXTERN ~WAYLANE~ 29
END

IF ~~ THEN BEGIN 481 // from:
  SAY #98413 /* ~I say thanks for the compliment. Good <DAYNIGHTALL>.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 482 // from:
  SAY #98484 /* ~I've got a lot of things I'd like to refer you as. "Sir" isn't one of them.~ */
  IF ~~ THEN EXTERN ~EDWIN~ 74
END

IF ~~ THEN BEGIN 483 // from:
  SAY #98485 /* ~What's going on here, <CHARNAME>? You can't be working with this, this—THIS.~ */
  IF ~~ THEN EXTERN ~EDWIN~ 75
END

IF ~~ THEN BEGIN 484 // from:
  SAY #98486 /* ~Don't worry, it won't last long—~ */
  IF ~~ THEN EXTERN ~EDWIN~ 76
END

IF ~~ THEN BEGIN 485 // from:
  SAY #98487 /* ~...~ */
  IF ~~ THEN GOTO 486
END

IF ~~ THEN BEGIN 486 // from: 485.0
  SAY #98488 /* ~FINE.~ */
  IF ~~ THEN GOTO 487
END

IF ~~ THEN BEGIN 487 // from: 486.0
  SAY #98489 /* ~We'll sort this out when this other stuff is sorted out.~ */
  IF ~~ THEN EXTERN ~EDWIN~ 77
END

IF ~~ THEN BEGIN 488 // from:
  SAY #98490 /* ~Look, <CHARNAME>, I've no love for the Cowled Wizards, but this—this isn't right.~ */
  IF ~  !IfValidForPartyDialogue("Valygar")
!IfValidForPartyDialogue("Aerie")
!IfValidForPartyDialogue("Keldorn")
!IfValidForPartyDialogue("Yoshimo")
~ THEN UNSOLVED_JOURNAL #34211 /* ~Find proof of Mae'Var's treachery

Mae'Var's assistant has turned out to be none other than the Thayan wizard I met on the Sword Coast. He has set me a task to kill one Rayic Gethras, a Cowled Wizard who lives in a three-story gray building on the west end of the Docks District. I will know that Gethras is home if his door is open.~ */ EXIT
  IF ~  IfValidForPartyDialogue("Valygar")
~ THEN UNSOLVED_JOURNAL #34211 /* ~Find proof of Mae'Var's treachery

Mae'Var's assistant has turned out to be none other than the Thayan wizard I met on the Sword Coast. He has set me a task to kill one Rayic Gethras, a Cowled Wizard who lives in a three-story gray building on the west end of the Docks District. I will know that Gethras is home if his door is open.~ */ EXTERN ~VALYGARJ~ 57
  IF ~  !IfValidForPartyDialogue("Valygar")
IfValidForPartyDialogue("Aerie")
~ THEN UNSOLVED_JOURNAL #34211 /* ~Find proof of Mae'Var's treachery

Mae'Var's assistant has turned out to be none other than the Thayan wizard I met on the Sword Coast. He has set me a task to kill one Rayic Gethras, a Cowled Wizard who lives in a three-story gray building on the west end of the Docks District. I will know that Gethras is home if his door is open.~ */ EXTERN ~AERIEJ~ 84
  IF ~  !IfValidForPartyDialogue("Valygar")
!IfValidForPartyDialogue("Aerie")
IfValidForPartyDialogue("Keldorn")
~ THEN UNSOLVED_JOURNAL #34211 /* ~Find proof of Mae'Var's treachery

Mae'Var's assistant has turned out to be none other than the Thayan wizard I met on the Sword Coast. He has set me a task to kill one Rayic Gethras, a Cowled Wizard who lives in a three-story gray building on the west end of the Docks District. I will know that Gethras is home if his door is open.~ */ EXTERN ~KELDORJ~ 144
  IF ~  !IfValidForPartyDialogue("Valygar")
!IfValidForPartyDialogue("Aerie")
!IfValidForPartyDialogue("Keldorn")
IfValidForPartyDialogue("Yoshimo")
~ THEN UNSOLVED_JOURNAL #34211 /* ~Find proof of Mae'Var's treachery

Mae'Var's assistant has turned out to be none other than the Thayan wizard I met on the Sword Coast. He has set me a task to kill one Rayic Gethras, a Cowled Wizard who lives in a three-story gray building on the west end of the Docks District. I will know that Gethras is home if his door is open.~ */ EXTERN ~YOSHJ~ 70
END

IF ~~ THEN BEGIN 489 // from:
  SAY #98491 /* ~It figures you'd turn on your boss. How much longer do you think you've got before he turns on you too, <CHARNAME>?~ */
  IF ~  !IfValidForPartyDialogue("Jan")
!IfValidForPartyDialogue("Yoshimo")
!IfValidForPartyDialogue("Nalia")
~ THEN EXTERN ~EDWIN~ 27
  IF ~  IfValidForPartyDialogue("Jan")
~ THEN EXTERN ~JANJ~ 115
  IF ~  !IfValidForPartyDialogue("Jan")
IfValidForPartyDialogue("Yoshimo")
~ THEN EXTERN ~YOSHJ~ 71
  IF ~  !IfValidForPartyDialogue("Jan")
!IfValidForPartyDialogue("Yoshimo")
IfValidForPartyDialogue("Nalia")
~ THEN EXTERN ~NALIAJ~ 251
END

IF ~~ THEN BEGIN 490 // from:
  SAY #98492 /* ~We're taking him with us? Great. Fantastic. THAT won't come back to nibble on our posterior any time soon.~ */
  IF ~  !IfValidForPartyDialogue("Minsc")
!IfValidForPartyDialogue("Keldorn")
!IfValidForPartyDialogue("Valygar")
~ THEN UNSOLVED_JOURNAL #34237 /* ~Find proof of Mae'Var's treachery

Edwin knows of my deception in joining Mae'Var and has opted to join with me. He said there may be a letter contained in a strongbox in Mae'Var's quarters. This would be evidence enough for Renal, I am sure.~ */ EXIT
  IF ~  IfValidForPartyDialogue("Minsc")
~ THEN UNSOLVED_JOURNAL #34237 /* ~Find proof of Mae'Var's treachery

Edwin knows of my deception in joining Mae'Var and has opted to join with me. He said there may be a letter contained in a strongbox in Mae'Var's quarters. This would be evidence enough for Renal, I am sure.~ */ EXTERN ~MINSCJ~ 121
  IF ~  !IfValidForPartyDialogue("Minsc")
IfValidForPartyDialogue("Keldorn")
~ THEN UNSOLVED_JOURNAL #34237 /* ~Find proof of Mae'Var's treachery

Edwin knows of my deception in joining Mae'Var and has opted to join with me. He said there may be a letter contained in a strongbox in Mae'Var's quarters. This would be evidence enough for Renal, I am sure.~ */ EXTERN ~KELDORJ~ 145
  IF ~  !IfValidForPartyDialogue("Minsc")
!IfValidForPartyDialogue("Keldorn")
IfValidForPartyDialogue("Valygar")
~ THEN UNSOLVED_JOURNAL #34237 /* ~Find proof of Mae'Var's treachery

Edwin knows of my deception in joining Mae'Var and has opted to join with me. He said there may be a letter contained in a strongbox in Mae'Var's quarters. This would be evidence enough for Renal, I am sure.~ */ EXTERN ~VALYGARJ~ 58
END

IF ~~ THEN BEGIN 491 // from:
  SAY #96099 /* ~We're NOT a "couple." It's complicated.~ [OH96099] */
  IF ~~ THEN EXTERN ~BODHIAMB~ 36
END

IF ~~ THEN BEGIN 492 // from:
  SAY #96101 /* ~What? No way! You won't—~ [OH96101] */
  IF ~~ THEN DO ~ClearAllActions()
StartCutSceneMode()
StartCutScene("OHNBODHI")
~ EXIT
END

IF WEIGHT #43 ~  Global("OHN_bodhiamb","AR0800",3)
~ THEN BEGIN 493 // from:
  SAY #99883 /* ~—take me, you creepy— Wait. <CHARNAME>, she got you too?~ */
  IF ~~ THEN REPLY #99888 /* ~She didn't get you?~ */ DO ~SetGlobal("OHN_bodhiamb","AR0800",4)
~ GOTO 494
  IF ~~ THEN REPLY #99889 /* ~What's going on?~ */ DO ~SetGlobal("OHN_bodhiamb","AR0800",4)
~ GOTO 494
  IF ~~ THEN REPLY #99890 /* ~She got nothing.~ */ DO ~SetGlobal("OHN_bodhiamb","AR0800",4)
~ GOTO 494
END

IF ~~ THEN BEGIN 494 // from: 493.0 493.1 493.2
  SAY #99884 /* ~She tried to teleport me—I felt a surge come on. The next thing I know, I'm standing here with you and she... isn't.~ */
  IF ~~ THEN REPLY #99891 /* ~The surge must have interfered with her spell. Lucky for us.~ */ GOTO 495
  IF ~~ THEN REPLY #99892 /* ~There are times I love wild surges. Come on, let's get out of here.~ */ EXIT
  IF ~~ THEN REPLY #99893 /* ~Count yourself fortunate. I doubt you would have enjoyed your time with Bodhi.~ */ GOTO 495
END

IF ~~ THEN BEGIN 495 // from: 494.0 494.2
  SAY #99885 /* ~I hate relying on luck, but I'd hate being stuck with a vampire more.~ */
  IF ~~ THEN EXIT
  IF ~  IfValidForPartyDialogue("hexxat")
~ THEN GOTO 496
END

IF ~~ THEN BEGIN 496 // from: 495.1
  SAY #99886 /* ~Er, no offense, Hexxat.~ */
  IF ~~ THEN EXTERN ~HEXXATJ~ 616
END

IF WEIGHT #44 ~  Global("OHN_planarsphere","AR0411",1)
~ THEN BEGIN 497 // from:
  SAY #102394 /* ~Wow! <CHARNAME>, this place has some *serious* magic going on. My teeth are vibrating.~ */
  IF ~~ THEN DO ~SetGlobal("OHN_planarsphere","AR0411",2)
~ EXIT
END

IF ~~ THEN BEGIN 498 // from:
  SAY #102388 /* ~I'm not sure I like the sound of that. Nope, I'm really very sure I do NOT like the sound of that.~ */
  IF ~~ THEN REPLY #43058 /* ~Then it is a simple matter of retrieving Imoen from this place.~ */ EXTERN ~ARAN~ 40
  IF ~~ THEN REPLY #43059 /* ~What sort of place is this that no one knows of it?~ */ EXTERN ~ARAN~ 40
  IF ~~ THEN REPLY #43060 /* ~I shall storm its walls and break down its gates.~ */ EXTERN ~ARAN~ 40
  IF ~~ THEN REPLY #59462 /* ~I shall take what I need from Irenicus while he is incapacitated there!~ */ EXTERN ~ARAN~ 40
END

IF ~~ THEN BEGIN 499 // from:
  SAY #102389 /* ~Aaaand we're going to go there, aren't we? Great. I'll just go and pack my bags. For an EXTENDED STAY. Wild mage, remember? And we're walking INTO the asylum? Ugh.~ */
  IF ~  !IfValidForPartyDialogue("YOSHIMO")
!IfValidForPartyDialogue("JAHEIRA")
!IfValidForPartyDialogue("MINSC")
!IfValidForPartyDialogue("EDWIN")
!IfValidForPartyDialogue("KORGAN")
~ THEN EXTERN ~ARAN~ 41
  IF ~  IfValidForPartyDialogue("YOSHIMO")
~ THEN EXTERN ~YOSHJ~ 103
  IF ~  IfValidForPartyDialogue("JAHEIRA")
!IfValidForPartyDialogue("YOSHIMO")
~ THEN EXTERN ~JAHEIRAJ~ 518
  IF ~  IfValidForPartyDialogue("MINSC")
!IfValidForPartyDialogue("YOSHIMO")
!IfValidForPartyDialogue("JAHEIRA")
~ THEN EXTERN ~MINSCJ~ 208
  IF ~  IfValidForPartyDialogue("EDWIN")
!IfValidForPartyDialogue("YOSHIMO")
!IfValidForPartyDialogue("JAHEIRA")
!IfValidForPartyDialogue("MINSC")
~ THEN EXTERN ~EDWINJ~ 159
  IF ~  IfValidForPartyDialogue("KORGAN")
!IfValidForPartyDialogue("YOSHIMO")
!IfValidForPartyDialogue("JAHEIRA")
!IfValidForPartyDialogue("MINSC")
!IfValidForPartyDialogue("EDWIN")
~ THEN EXTERN ~KORGANJ~ 186
  IF ~  IfValidForPartyDialogue("neera")
~ THEN GOTO 500
END

IF ~~ THEN BEGIN 500 // from: 499.6
  SAY #102390 /* ~If it weren't Imoen, <CHARNAME>... Let's get this over with.~ */
  IF ~  !IfValidForPartyDialogue("YOSHIMO")
!IfValidForPartyDialogue("JAHEIRA")
!IfValidForPartyDialogue("MINSC")
!IfValidForPartyDialogue("EDWIN")
!IfValidForPartyDialogue("KORGAN")
~ THEN EXTERN ~ARAN~ 41
  IF ~  IfValidForPartyDialogue("YOSHIMO")
~ THEN EXTERN ~YOSHJ~ 103
  IF ~  IfValidForPartyDialogue("JAHEIRA")
!IfValidForPartyDialogue("YOSHIMO")
~ THEN EXTERN ~JAHEIRAJ~ 518
  IF ~  IfValidForPartyDialogue("MINSC")
!IfValidForPartyDialogue("YOSHIMO")
!IfValidForPartyDialogue("JAHEIRA")
~ THEN EXTERN ~MINSCJ~ 208
  IF ~  IfValidForPartyDialogue("EDWIN")
!IfValidForPartyDialogue("YOSHIMO")
!IfValidForPartyDialogue("JAHEIRA")
!IfValidForPartyDialogue("MINSC")
~ THEN EXTERN ~EDWINJ~ 159
  IF ~  IfValidForPartyDialogue("KORGAN")
!IfValidForPartyDialogue("YOSHIMO")
!IfValidForPartyDialogue("JAHEIRA")
!IfValidForPartyDialogue("MINSC")
!IfValidForPartyDialogue("EDWIN")
~ THEN EXTERN ~KORGANJ~ 186
END

IF ~~ THEN BEGIN 501 // from:
  SAY #102391 /* ~Oh gods. <CHARNAME>, this is a child. A CHILD. We've got to do something. Please. ~ */
  IF ~~ THEN REPLY #44187 /* ~What is your name, young one?~ */ EXTERN ~PPDILI~ 1
  IF ~~ THEN REPLY #44189 /* ~What do you mean by "change them"? What's wrong with my face?~ */ EXTERN ~PPDILI~ 3
END

IF ~~ THEN BEGIN 502 // from:
  SAY #102392 /* ~This is the Cowled Wizards we're talking about. The COWLED WIZARDS. Wizard-hating scum? Almost as bad as the Red Wizards? You can't seriously be considering this.~ */
  IF ~  !IfValidForPartyDialogue("Edwin")
!IfValidForPartyDialogue("Jaheira")
!IfValidForPartyDialogue("Yoshimo")
!IfValidForPartyDialogue("Korgan")
~ THEN EXTERN ~TOLGER~ 2
  IF ~  IfValidForPartyDialogue("Edwin")
~ THEN EXTERN ~EDWINJ~ 47
  IF ~  !IfValidForPartyDialogue("Edwin")
IfValidForPartyDialogue("Jaheira")
~ THEN EXTERN ~JAHEIRAJ~ 360
  IF ~  !IfValidForPartyDialogue("Edwin")
!IfValidForPartyDialogue("Jaheira")
IfValidForPartyDialogue("Yoshimo")
~ THEN EXTERN ~YOSHJ~ 46
  IF ~  !IfValidForPartyDialogue("Edwin")
!IfValidForPartyDialogue("Jaheira")
!IfValidForPartyDialogue("Yoshimo")
IfValidForPartyDialogue("Korgan")
~ THEN EXTERN ~KORGANJ~ 218
END

IF ~~ THEN BEGIN 503 // from:
  SAY #102393 /* ~I hope you know what you're doing, <CHARNAME>. It'd make for a pleasant change of pace...~ */
  IF ~~ THEN EXTERN ~TOLGER~ 10
END

IF ~~ THEN BEGIN 504 // from:
  SAY #102395 /* ~Is that what my nose really looks like? Jeez, why didn't anyone TELL me?~ */
  IF ~~ THEN DO ~SetGlobal("MakeStatue","GLOBAL",1)
~ EXTERN ~TRCUT01~ 0
END

IF ~~ THEN BEGIN 505 // from:
  SAY #102396 /* ~The trick is to see the spoon WITHIN the frogs, duh.~ */
  IF ~~ THEN EXTERN ~KRUIN~ 14
END

IF ~~ THEN BEGIN 506 // from:
  SAY #102398 /* ~I didn't even HAVE a mentor. Count yourself lucky, lizardman.~ */
  IF ~~ THEN EXTERN ~KRUIN~ 15
END

IF WEIGHT #45 ~  Global("OHN_REFUGE_SCENE","LOCALS",1)
~ THEN BEGIN 507 // from:
  SAY #87618 /* ~Hey, hey, Hayes! Gods, ha ha! That never gets old, does it? Oh, good to see you—and you too, Telana. Sorry it took me so long to get back. Long story short, I gave away my last talisman, teleporting didn't work, and I had to walk here from the city. This person helped clear a path through the woods.~ [OH87618] */
  IF ~~ THEN DO ~SetGlobal("OHN_ENTER_REFUGE","LOCALS",2)
SetGlobal("OHN_REFUGE_SCENE","LOCALS",2)
~ GOTO 508
  IF ~  Alignment(Player1,MASK_EVIL)
~ THEN DO ~SetGlobal("OHN_ENTER_REFUGE","LOCALS",2)
SetGlobal("OHN_REFUGE_SCENE","LOCALS",2)
~ GOTO 509
END

IF ~~ THEN BEGIN 508 // from: 507.0
  SAY #87619 /* ~Stop giving them dirty looks, Hayes. You have no reason to be suspicious. They're a good sort.~ [OH87619] */
  IF ~~ THEN EXTERN ~OHNHAYES~ 35
END

IF ~~ THEN BEGIN 509 // from: 507.1
  SAY #87620 /* ~I can see you giving them your best dirty looks, Hayes. Nice work, but no reason to be suspicious. They're a good sort. Well, maybe not "good," exactly. Good at getting things done.~ [OH87620] */
  IF ~~ THEN EXTERN ~OHNHAYES~ 35
END

IF ~~ THEN BEGIN 510 // from:
  SAY #87626 /* ~Great! I can really feel the bonhomie. Best get down to business quick, though.~ [OH87626] */
  IF ~~ THEN GOTO 511
END

IF ~~ THEN BEGIN 511 // from: 510.0
  SAY #87627 /* ~As you might have guessed, we need help against the Thayans. They have an organization that's kidnapping, studying, and doing who-knows-what-else to wild mages. They call it the Order of Eight Staves.~ [OH87627] */
  IF ~~ THEN GOTO 512
END

IF ~~ THEN BEGIN 512 // from: 511.0
  SAY #87628 /* ~Telana, Hayes, and I created the Hidden Refuge about a month ago. It's more than a sanctuary: It's our little way of organizing efforts against the Red Wizards. I haven't been back in a while, so Telana probably has some news—do you have any questions before she tells us what's been happening?~ [OH87628] */
  IF ~~ THEN REPLY #87629 /* ~How did you three meet?~ */ GOTO 513
  IF ~~ THEN REPLY #87630 /* ~Tell me more about the Order.~ */ GOTO 517
  IF ~~ THEN REPLY #87631 /* ~No. Tell us the latest news, Telana.~ */ EXTERN ~OHNTELAN~ 67
END

IF ~~ THEN BEGIN 513 // from: 512.0
  SAY #87632 /* ~I'd just come to Athkatla, and I saw these two in the Bridge District. There was something familiar about them. Wild magic users are pretty fascinating, turning heads wherever they go, you know? Or maybe the smell of singed hair tipped me off.~ [OH87632] */
  IF ~~ THEN EXTERN ~OHNTELAN~ 66
END

IF ~~ THEN BEGIN 514 // from:
  SAY #87634 /* ~Oh right, thanks. Warning, <CHARNAME>! Telana is SO literal-minded. If you tell her she needs to catch forty winks, the next thing you know she'll be pawing carefully at her eyes.~ [OH87634] */
  IF ~~ THEN REPLY #87635 /* ~Understood. Now where were you?~ */ GOTO 515
  IF ~~ THEN REPLY #87636 /* ~On second thought, I don't need to hear any more about this.~ */ GOTO 516
END

IF ~~ THEN BEGIN 515 // from: 514.0
  SAY #87637 /* ~Oh right. So Hayes and Telana noticed me following them and thought I was an agent of the Order. They cornered me, and we all let loose. The only reason we didn't fry each other was because the Cowled Wizards showed up. They gave us their little warning, the three of us started talking, and we realized what we had in common. The rest is history.~ [OH87637] */
  IF ~~ THEN GOTO 516
END

IF ~~ THEN BEGIN 516 // from: 514.1 515.0
  SAY #87638 /* ~Anything else you wanna know?~ [OH87638] */
  IF ~~ THEN REPLY #87630 /* ~Tell me more about the Order.~ */ GOTO 517
  IF ~~ THEN REPLY #87631 /* ~No. Tell us the latest news, Telana.~ */ EXTERN ~OHNTELAN~ 67
END

IF ~~ THEN BEGIN 517 // from: 512.1 516.0
  SAY #87640 /* ~Beyond their eagerness to hunt us down like stray kobolds... we don't know much. Their interest in wild magic certainly does seem extraordinary. I mean, I'm a wild mage, right? But I'm into other things, too. Really long walks, carrying lots of gems and crossbow bolts, men with beards... the list goes on. But the Order is obsessed.~ [OH87640] */
  IF ~~ THEN REPLY #87641 /* ~So it sounds.~ */ GOTO 518
  IF ~  Race(Player1,DWARF)
Gender(Player1,MALE)
~ THEN REPLY #87642 /* ~(Stroke your beard while nodding.)~ */ GOTO 518
END

IF ~~ THEN BEGIN 518 // from: 517.0 517.1
  SAY #87643 /* ~The woman you saw, Lanneth, seems to be their leader, at least in Amn. It seems like every Thayan I've ever met is another Thayan's puppet. Who knows who's really pulling her strings?~ [OH87643] */
  IF ~~ THEN REPLY #87639 /* ~Tell us the latest news, Telana.~ */ EXTERN ~OHNTELAN~ 67
END

IF ~~ THEN BEGIN 519 // from:
  SAY #87645 /* ~She got here safe, then? Oh, that's great! Mereth is the little girl I gave my talisman to in Athkatla, <CHARNAME>.~ [OH87645] */
  IF ~~ THEN EXTERN ~OHNTELAN~ 68
END

IF ~~ THEN BEGIN 520 // from:
  SAY #87647 /* ~Really? Did your husband give him a dirty look?~ [OH87647] */
  IF ~~ THEN EXTERN ~OHNTELAN~ 69
END

IF ~~ THEN BEGIN 521 // from:
  SAY #87649 /* ~I see. Well, <CHARNAME>, I'm glad you're here—sounds like we've got lots of work to do. Feel free to look around the camp and talk to people. If you do want to help out, Knocktor would be a good person to start with.~ [OH87649] */
  IF ~~ THEN REPLY #87650 /* ~Thank you, Neera. I am glad to help.~ */ EXTERN ~OHNTELAN~ 70
  IF ~~ THEN REPLY #81374 /* ~Very well.~ */ EXTERN ~OHNTELAN~ 70
  IF ~~ THEN REPLY #87651 /* ~I suppose I ought to look around. I still haven't decided if this is worth my time.~ */ EXTERN ~OHNTELAN~ 70
END

IF ~~ THEN BEGIN 522 // from:
  SAY #87652 /* ~I see. Well, <CHARNAME>, I'm glad you're here—sounds like we've got lots of work to do. Feel free to look around the camp and talk to people. If you do want to help out, Knocktor would be a good person to start with. Do you want me to come along?~ [OH87649] */
  IF ~~ THEN REPLY #87653 /* ~Yes. That makes the most sense, doesn't it?~ */ DO ~JoinParty()
~ EXTERN ~OHNTELAN~ 70
  IF ~~ THEN REPLY #87654 /* ~Not right now. I'll look for you here if I need you.~ */ EXTERN ~OHNTELAN~ 70
END

IF ~~ THEN BEGIN 523 // from:
  SAY #96097 /* ~Psst! <CHARNAME>! This is way, way too similar to what the Red Wizards want to do with us wild mages. We need to do something.~ [OH96097] */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 524 // from:
  SAY #89539 /* ~See that chest? Don't touch it.~ [OH89539] */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 525 // from:
  SAY #89540 /* ~I'm warning you! It's a trap. Not the most subtle trap, but a trap all the same.~ [OH89540] */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 526 // from:
  SAY #89541 /* ~Please don't open it, <CHARNAME>! I can feel the violence of the energy inside. It's as if all the wild magic in the forest is in there, ready to burst. And that's not all: There's something alive in there... something powerful.~ [OH89541] */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 527 // from:
  SAY #89542 /* ~Wait, that was it? Was that spider even poisonous? Come on!~ [OH89542] */
  IF ~~ THEN EXIT
END

IF WEIGHT #46 ~  Global("OHN_POLY_TRAP","LOCALS",1)
AreaCheck("OH6000")
~ THEN BEGIN 528 // from:
  SAY #89543 /* ~Hold on, <CHARNAME>! Magical trap ahead. Surprised? No, I guess you wouldn't be by now. Anyway, this one's a little different.~ [OH89543] */
  IF ~~ THEN DO ~SetGlobal("OHN_POLY_TRAP","LOCALS",2)
~ GOTO 529
END

IF ~~ THEN BEGIN 529 // from: 528.0
  SAY #89544 /* ~It's a polymorph trap. Say you're a rampaging ogre, and you're walking down the path like we are. Now because you're a rampaging ogre, you don't have a clever wild mage to keep you from doing foolish things. So you step into the trap and—zap! You're a squirrel.~ [OH89544] */
  IF ~~ THEN DO ~ClearAllActions()
StartCutSceneMode()
StartCutScene("OHNCUT42")
~ EXIT
END

IF WEIGHT #47 ~  Global("OHN_POLY_TRAP","LOCALS",2)
AreaCheck("OH6000")
~ THEN BEGIN 530 // from:
  SAY #89545 /* ~Wait—what? Oh no! What are those squirrels doing on the OTHER side of the trap? Watch out!~ [OH89545] */
  IF ~~ THEN DO ~SetGlobal("OHN_POLY_TRAP","LOCALS",2)
ClearAllActions()
StartCutSceneMode()
StartCutScene("OHNCUT43")
~ EXIT
END

IF ~~ THEN BEGIN 531 // from:
  SAY #93534 /* ~Wow! You'll be a monarch some day. Don't let it go to your head... especially the way it went to Gramm's.~ [OH93534] */
  IF ~~ THEN EXIT
  IF ~  IfValidForPartyDialogue("MINSC")
~ THEN EXTERN ~MINSCJ~ 260
  IF ~  IfValidForPartyDialogue("NALIA")
~ THEN EXTERN ~NALIAJ~ 325
END

IF ~~ THEN BEGIN 532 // from:
  SAY #93572 /* ~Why do YOU get all the attention? Mmph. But... it's true, Mereth: They ARE really good at saving people.~ [OH93572] */
  IF ~~ THEN EXTERN ~OHNMERET~ 41
END

IF ~~ THEN BEGIN 533 // from:
  SAY #88474 /* ~Wh-what? You want this strangely non-bald Thayan maniac instead of me? All right. I just have two words for you: evil wizard.~ [OH88474] */
  IF ~  Global("OHN_REFUGE_BURNED","GLOBAL",0)
~ THEN DO ~SetGlobal("KickedOut","LOCALS",1)
LeaveParty()
ChangeAIScript("",DEFAULT)
SetLeavePartyDialogueFile()
EscapeAreaMove("OH6100",1402,1151,SW)
~ EXIT
  IF ~  Global("OHN_REFUGE_BURNED","GLOBAL",1)
~ THEN DO ~SetGlobal("KickedOut","LOCALS",1)
LeaveParty()
ChangeAIScript("",DEFAULT)
SetLeavePartyDialogueFile()
EscapeAreaMove("OH6200",1402,1151,SW)
~ EXIT
END
