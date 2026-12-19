// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : HGNYA01.DLG
// source   : data/25Dialog.bif
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~HGNYA01~
//////////////////////////////////////////////////
// WARNING: this file contains non-trivial WEIGHTs
//////////////////////////////////////////////////

IF WEIGHT #0 ~  Global("Attacked","LOCALS",1)
Global("NyaleeHeart","GLOBAL",0)
~ THEN BEGIN 0 // from:
  SAY #66053 /* ~Hee hee heee... Nyalee knows many tricks, she does! Tricks that she taught to the boy, Yaga-Shura! Why you think she lives so long?~ [HGNYA07] */
  IF ~~ THEN DO ~ClearAllActions()
StartCutSceneMode()
SetGlobal("HGNya01Reappears","AR5202",0)
SetGlobalTimer("HGNya01Timer","AR5202",THREE_MINUTES)
SetGlobal("Attacked","LOCALS",0)
CreateVisualEffectObject("SPIMPPT",Myself)
Wait(1)
CreateVisualEffectObject("SPFIREPI",Myself)
EndCutSceneMode()
Deactivate(Myself)
~ EXIT
END

IF WEIGHT #3 /* Triggers after states #: 22 27 even though they appear after this state */
~  Global("NyaleeHeart","GLOBAL",0)
Global("NyaleeJob","GLOBAL",0)
Global("TalkedToNyalee","GLOBAL",0)
~ THEN BEGIN 1 // from:
  SAY #66055 /* ~Hee hee! You have come! Come, you have! The powerful one who is the spawn of the dead master! Hee hee! Nyalee knew you would come, she did!~ [HGNYA09] */
  IF ~~ THEN REPLY #66056 /* ~Who is this Nyalee you speak of, witch?~ */ DO ~SetGlobal("TalkedToNyalee","GLOBAL",1)
~ GOTO 2
  IF ~~ THEN REPLY #66057 /* ~How does someone live here amidst all these creatures?~ */ DO ~SetGlobal("TalkedToNyalee","GLOBAL",1)
~ GOTO 3
  IF ~~ THEN REPLY #66058 /* ~The "dead master"? What are you talking about?~ */ DO ~SetGlobal("TalkedToNyalee","GLOBAL",1)
~ GOTO 4
  IF ~~ THEN REPLY #66059 /* ~Beware, witch! I will brook no tricks from you!~ */ DO ~SetGlobal("TalkedToNyalee","GLOBAL",1)
~ GOTO 5
END

IF ~~ THEN BEGIN 2 // from: 1.0
  SAY #66060 /* ~Why, the Nyalee is I! The Witch of the Glade, I is called, and for good reason, it is! But questions... you have so many questions, know I!~ */
  IF ~~ THEN GOTO 6
END

IF ~~ THEN BEGIN 3 // from: 1.1
  SAY #66061 /* ~Nyalee survives very well, she does, and Nyalee is I! The Witch of the Glade, they calls me, hee hee! But so many questions you have!~ */
  IF ~~ THEN GOTO 6
END

IF ~~ THEN BEGIN 4 // from: 1.2
  SAY #66062 /* ~You should know, spawn-child, you should know! Nyalee served the dead master once, and Nyalee is I! Hee hee! But so many questions you have, questions, questions!~ */
  IF ~~ THEN GOTO 6
END

IF ~~ THEN BEGIN 5 // from: 1.3
  SAY #66063 /* ~Tricks, yes! Nyalee knows many tricks! Witch of the Glade, they calls me, for many good reasons. Hee hee! But so many questions you have!~ */
  IF ~~ THEN GOTO 6
END

IF ~~ THEN BEGIN 6 // from: 2.0 3.0 4.0 5.0
  SAY #66064 /* ~Answer all your questions, Nyalee will! Oh, yes! Nyalee has been waiting for you, and she knows why you come, she does!~ */
  IF ~  True()
~ THEN GOTO 7
  IF ~  IsValidForPartyDialogue("Edwin")
~ THEN EXTERN ~EDWIN25J~ 7
  IF ~  IsValidForPartyDialogue("Nalia")
~ THEN EXTERN ~NALIA25J~ 10
  IF ~  IsValidForPartyDialogue("Jan")
~ THEN EXTERN ~JAN25J~ 17
END

IF ~~ THEN BEGIN 7 // from: 6.0
  SAY #66068 /* ~It is the boy... that traitorous fool of a half-giant boy of mine. You come because of Yaga-Shura! My boy has been a pain for you and me both, and you wish his blood, yes?~ */
  IF ~~ THEN REPLY #66069 /* ~What do you mean, "boy of mine"? Yaga-Shura can't be your son.~ */ GOTO 8
  IF ~~ THEN REPLY #66070 /* ~You wish revenge on him? What for?~ */ GOTO 9
  IF ~~ THEN REPLY #66071 /* ~Yes, I need to know how to kill him! Tell me how!~ */ GOTO 11
  IF ~~ THEN REPLY #66072 /* ~How do I know I can even trust you?~ */ GOTO 10
END

IF ~~ THEN BEGIN 8 // from: 7.0 9.0 10.0
  SAY #66073 /* ~Nay, the boy did not spring from Nyalee's loins. Nyalee did see him for the spawn-child he was while but a babe and stole him from the crib! Raise him here in this temple as her own did she!~ */
  IF ~~ THEN REPLY #66074 /* ~Why would you wish revenge on your own son, then?~ */ GOTO 9
  IF ~~ THEN REPLY #66075 /* ~Then tell me how to kill him.~ */ GOTO 11
  IF ~~ THEN REPLY #66076 /* ~How do I know I can even trust you?~ */ GOTO 10
END

IF ~~ THEN BEGIN 9 // from: 7.1 8.0 10.1
  SAY #66077 /* ~Because a betrayer is the boy! Did Nyalee not raise the boy? Did Nyalee not teach the boy the old tricks, yes? And the boy did leave Nyalee here to rot! Steals her heart, even!~ */
  IF ~~ THEN REPLY #66078 /* ~You raised Yaga-Shura? He can't be your son.~ */ GOTO 8
  IF ~~ THEN REPLY #66079 /* ~Then tell me how to kill him.~ */ GOTO 11
  IF ~~ THEN REPLY #66080 /* ~How do I know I can even trust you?~ */ GOTO 10
END

IF ~~ THEN BEGIN 10 // from: 7.3 8.2 9.2
  SAY #66081 /* ~Because haves a common enemy does we! Nyalee would kills her boy, oh yes, but Nyalee can nothing do without her heart! So Nyalee needs you, spawn-child.~ */
  IF ~~ THEN REPLY #66083 /* ~Yaga-Shura is your boy? But he can't be your son.~ */ GOTO 8
  IF ~~ THEN REPLY #66084 /* ~Why is he your enemy?~ */ GOTO 9
  IF ~~ THEN REPLY #66085 /* ~Then tell me how to kill him.~ */ GOTO 11
END

IF ~~ THEN BEGIN 11 // from: 7.2 8.1 9.1 10.2
  SAY #66086 /* ~That Nyalee will do. Hee hee! The traitorous boy will not even see it coming, oh no! Nyalee will haves her revenge! Listen closely, then, spawn-child...~ */
  IF ~~ THEN GOTO 12
END

IF ~~ THEN BEGIN 12 // from: 11.0
  SAY #66088 /* ~Once a great cleric of Bhaal was Nyalee! But then great Bhaal is dead, and Nyalee is forced to turn to the older arts to survive. Nyalee steals the spawn-child Yaga-Shura to raise in this temple, did she.~ */
  IF ~~ THEN GOTO 13
END

IF ~~ THEN BEGIN 13 // from: 12.0
  SAY #66089 /* ~A new Lord of Murder did Nyalee hope to create! Foolish old Nyalee. Teaches the boy the old tricks did she, teaches the boy to remove his heart did she.~ */
  IF ~~ THEN GOTO 14
END

IF ~~ THEN BEGIN 14 // from: 13.0
  SAY #66090 /* ~The boy has removed his heart, and he will keep it afired and bathed in magical flames. While his heart burns, no harm may come to Yaga-Shura. No death may come until his heart is quenched!~ */
  IF ~~ THEN REPLY #66091 /* ~So I must find his heart and quench it. How?~ */ GOTO 15
END

IF ~~ THEN BEGIN 15 // from: 14.0
  SAY #66092 /* ~Only Nyalee knows the words and the arts to extinguish the boy's heart, she does. But Nyalee needs her own heart to use the arts... and the boy stole her heart years ago. Keeps it, he does.~ */
  IF ~~ THEN GOTO 16
END

IF ~~ THEN BEGIN 16 // from: 15.0
  SAY #66093 /* ~Finds Nyalee's heart and Yaga-Shura's heart both, spawn-child... brings them both to her. Nyalee will quench his heart forever then! Hee hee! So surprised, so shocked will he be!~ */
  IF ~  PartyHasItem("hgheart")
PartyHasItem("hgheart2")
~ THEN REPLY #66094 /* ~I may have the hearts you speak of... are these them?~ */ DO ~TakePartyItem("hgheart")
TakePartyItem("hgheart2")
DestroyItem("hgheart")
DestroyItem("hgheart2")
DestroyItem("minhp1")
~ GOTO 21
  IF ~  PartyHasItem("hgheart")
!PartyHasItem("hgheart2")
~ THEN REPLY #73215 /* ~I may have the heart you speak of... is this it?~ */ GOTO 31
  IF ~  PartyHasItem("hgheart2")
!PartyHasItem("hgheart")
~ THEN REPLY #73216 /* ~I may have the heart you speak of... is this it?~ */ GOTO 32
  IF ~  !PartyHasItem("hgheart")
!PartyHasItem("hgheart2")
~ THEN REPLY #66095 /* ~Where would I find these hearts?~ */ GOTO 17
  IF ~  !PartyHasItem("hgheart")
!PartyHasItem("hgheart2")
~ THEN REPLY #66096 /* ~What kind of reward will you give me if I retrieve these hearts?~ */ GOTO 18
  IF ~  !PartyHasItem("hgheart")
!PartyHasItem("hgheart2")
~ THEN REPLY #66097 /* ~Very well. I shall seek out these hearts and return.~ */ GOTO 19
  IF ~  !PartyHasItem("hgheart")
!PartyHasItem("hgheart2")
~ THEN REPLY #66098 /* ~No! I do not trust you! I will not help you do this.~ */ GOTO 20
END

IF ~~ THEN BEGIN 17 // from: 16.3 18.0 24.3 31.0 32.0
  SAY #66100 /* ~The boy has collected followers... live with them in the fire-mountains, he will. Nyalee knows not where. He will keeps her poor heart there, in hiding. His as well, Nyalee is sure!~ */
  IF ~~ THEN REPLY #66101 /* ~What kind of reward will you give me if I retrieve these hearts?~ */ GOTO 18
  IF ~~ THEN REPLY #66102 /* ~Very well. I shall seek out these hearts and return.~ */ GOTO 19
  IF ~~ THEN REPLY #66103 /* ~No! I do not trust you! I will not help you do this.~ */ GOTO 20
END

IF ~~ THEN BEGIN 18 // from: 16.4 17.0 24.4 31.1 32.1
  SAY #66104 /* ~You wish more than Nyalee's help, do you? Nyalee has nothing else to offer! Nothing! Defeat the boy on your own if you wish; Nyalee cares not!~ */
  IF ~~ THEN REPLY #66106 /* ~Where would I find your heart, then?~ */ GOTO 17
  IF ~~ THEN REPLY #66109 /* ~Very well. I shall seek out your heart and return.~ */ GOTO 19
  IF ~~ THEN REPLY #66110 /* ~No! I do not trust you! I will not help you do this.~ */ GOTO 20
END

IF ~~ THEN BEGIN 19 // from: 16.5 17.1 18.1 24.5 31.2 32.2
  SAY #66111 /* ~Yes! Hee hee! Nyalee will haves her revenge, oh yes! Go, spawn-child... go and finds Nyalee's poor heart! Bring me the boy's as well! Nyalee cannot wait!~ */
  IF ~~ THEN DO ~EraseJournalEntry(97350)
AddJournalEntry(97350,QUEST_DONE)
AddJournalEntry(97351,QUEST)
SetGlobal("NyaleeJob","GLOBAL",1)
EraseJournalEntry(66121)
~ UNSOLVED_JOURNAL #66112 /* ~Defeating Yaga-Shura

I have encountered a witch by the name of Nyalee within the ruins of a Bhaalist temple in the Haunted Glade. Nyalee raised Yaga-Shura and taught him to remove his heart and keep it ablaze as the secret to his invulnerability. His heart must be extinguished in order to remove his power. Nyalee will do it, but she needs me to bring her his heart... as well as her own, which Yaga-Shura has stolen.~ */ EXIT
END

IF ~~ THEN BEGIN 20 // from: 16.6 17.2 18.2 24.6 31.3 32.3
  SAY #66114 /* ~Then finds another who knows how to perform the old arts! Fight the boy as he is; Nyalee cares not! Nyalee will here be waiting if you change your mind, spawn-child! Hee hee!~ */
  IF ~~ THEN DO ~EraseJournalEntry(97350)
AddJournalEntry(97350,QUEST_DONE)
AddJournalEntry(97351,QUEST)
EraseJournalEntry(66112)
~ UNSOLVED_JOURNAL #66121 /* ~Defeating Yaga-Shura

I have encountered a witch by the name of Nyalee within the ruins of a Bhaalist temple in the Haunted Glade. Nyalee raised Yaga-Shura and taught him to remove his heart and keep it ablaze as the secret to his invulnerability. Nyalee said that his heart can only be extinguished with magic she knows, and she needs her own heart to do this. I refused to help her, however. There must be another way!~ */ EXIT
END

IF ~~ THEN BEGIN 21 // from: 16.0 24.0 25.0
  SAY #66123 /* ~Oh! 'Tis Nyalee's heart, it is! The spawn-child has found Nyalee's poor heart! And, yes... this be the boy's heart as well. Gives Nyalee her heart, and she will extinguish the boy's, she will, oh yes!~ */
  IF ~~ THEN DO ~EraseJournalEntry(66112)
EraseJournalEntry(66121)
AddXP2DA("PLOT11A")
SetGlobal("NyaleeHeart","GLOBAL",1)
StartCutSceneMode()
StartCutSceneEx("cut219a",FALSE)
~ EXIT
END

IF WEIGHT #2 /* Triggers after states #: 27 even though they appear after this state */
~  !InPartySlot(LastTalkedToBy,0)
!Name("Imoen2",LastTalkedToBy)
~ THEN BEGIN 22 // from:
  SAY #66127 /* ~You is not the spawn-child, no! Nyalee only speaksies with the spawn-child! Only!~ [HGNYA10] */
  IF ~~ THEN EXIT
END

IF WEIGHT #4 /* Triggers after states #: 27 even though they appear after this state */
~  Name("Imoen2",LastTalkedToBy)
~ THEN BEGIN 23 // from:
  SAY #66128 /* ~You... you is a spawn-child, Nyalee thinks, oh yes. But so young! So young is you! So full of life! Hmph... Nyalee would love to have find you long ago instead of the boy.~ [HGNYA11] */
  IF ~~ THEN EXTERN ~IMOEN25J~ 11
END

IF WEIGHT #5 /* Triggers after states #: 27 even though they appear after this state */
~  InPartySlot(LastTalkedToBy,0)
Global("NyaleeHeart","GLOBAL",0)
Global("NyaleeJob","GLOBAL",0)
Global("TalkedToNyalee","GLOBAL",1)
~ THEN BEGIN 24 // from:
  SAY #66130 /* ~Soooo... changes your mind, haves you? Knowing, perhaps, that only Nyalee can helps you, yes?~ */
  IF ~  PartyHasItem("hgheart")
PartyHasItem("hgheart2")
~ THEN REPLY #66131 /* ~I may have the hearts you spoke of... are these them?~ */ DO ~TakePartyItem("hgheart")
TakePartyItem("hgheart2")
DestroyItem("hgheart")
DestroyItem("hgheart2")
DestroyItem("minhp1")
~ GOTO 21
  IF ~  PartyHasItem("hgheart")
!PartyHasItem("hgheart2")
~ THEN REPLY #73227 /* ~I may have the heart you spoke of... is this it?~ */ GOTO 31
  IF ~  PartyHasItem("hgheart2")
!PartyHasItem("hgheart")
~ THEN REPLY #73228 /* ~I may have the heart you spoke of... is this it?~ */ GOTO 32
  IF ~  !PartyHasItem("hgheart")
!PartyHasItem("hgheart2")
~ THEN REPLY #66132 /* ~Tell me where I might find your heart, then.~ */ GOTO 17
  IF ~  !PartyHasItem("hgheart")
!PartyHasItem("hgheart2")
~ THEN REPLY #66133 /* ~What kind of reward will you give me if I retrieve this heart of yours?~ */ GOTO 18
  IF ~  !PartyHasItem("hgheart")
!PartyHasItem("hgheart2")
~ THEN REPLY #66134 /* ~Very well. I shall seek out your heart and return.~ */ GOTO 19
  IF ~  !PartyHasItem("hgheart")
!PartyHasItem("hgheart2")
~ THEN REPLY #66135 /* ~No, I have not changed my mind.~ */ GOTO 20
END

IF WEIGHT #6 /* Triggers after states #: 27 even though they appear after this state */
~  InPartySlot(LastTalkedToBy,0)
Global("NyaleeHeart","GLOBAL",0)
Global("NyaleeJob","GLOBAL",1)
~ THEN BEGIN 25 // from:
  SAY #66136 /* ~Most anxious, Nyalee is, oh yes! Have you founds her precious hearts, spawn-child?~ [HGNYA13] */
  IF ~  PartyHasItem("hgheart")
PartyHasItem("hgheart2")
~ THEN REPLY #66137 /* ~I may have... I have two hearts here. Are they what you need?~ */ DO ~TakePartyItem("hgheart")
TakePartyItem("hgheart2")
DestroyItem("hgheart")
DestroyItem("hgheart2")
DestroyItem("minhp1")
~ GOTO 21
  IF ~~ THEN REPLY #66139 /* ~No, I haven't found them both yet.~ */ GOTO 26
END

IF ~~ THEN BEGIN 26 // from: 25.1
  SAY #66140 /* ~Hurry hurry, spawn-child! Nyalee will works her arts on the boy's heart, she will, but it cannots be done without her heart! She needs both, she does!~ */
  IF ~~ THEN EXIT
END

IF WEIGHT #1 ~  Global("NyaleeHeart","GLOBAL",1)
~ THEN BEGIN 27 // from:
  SAY #66141 /* ~Yes... yes, at last Nyalee has her heart. Nyalee had forgotten how it feels to have a heart, she had. Many old memories... It makes Nyalee sad.~ [HGNYA08] */
  IF ~~ THEN DO ~EraseJournalEntry(65769)
EraseJournalEntry(66112)
EraseJournalEntry(66117)
EraseJournalEntry(66121)
EraseJournalEntry(66143)
~ GOTO 28
END

IF ~~ THEN BEGIN 28 // from: 27.0
  SAY #66142 /* ~And... there. It be done, a simple thing, it is. The boy's heart is cold now. As... as cold as his mother's old heart...~ */
  IF ~~ THEN DO ~SetGlobal("YagaShuraHeart","GLOBAL",1)
~ GOTO 29
END

IF ~~ THEN BEGIN 29 // from: 28.0
  SAY #66145 /* ~You... you will hurts my boy, won't you? No... no, what has Nyalee done?! My poor boy, the spawn-child will hurts him! Nyalee must stops <PRO_HIMHER>!~ */
  IF ~  True()
~ THEN GOTO 30
  IF ~  IsValidForPartyDialogue("Minsc")
~ THEN EXTERN ~MINSC25J~ 7
  IF ~  IsValidForPartyDialogue("Valygar")
~ THEN EXTERN ~VALYG25J~ 18
  IF ~  IsValidForPartyDialogue("Cernd")
~ THEN EXTERN ~CERND25J~ 7
  IF ~  IsValidForPartyDialogue("HaerDalis")
~ THEN EXTERN ~HAERD25J~ 13
  IF ~  Global("OH_nyalee","GLOBAL",0)
IsValidForPartyDialogue("hexxat")
~ THEN DO ~SetGlobal("OH_nyalee","GLOBAL",1)
~ EXTERN ~HEXXA25J~ 313
  IF ~  Global("OH_nyalee","GLOBAL",0)
IsValidForPartyDialogue("neera")
~ THEN DO ~SetGlobal("OH_nyalee","GLOBAL",1)
~ EXTERN ~NEERA25J~ 41
  IF ~  Global("OH_nyalee","GLOBAL",0)
IsValidForPartyDialogue("rasaad")
~ THEN DO ~SetGlobal("OH_nyalee","GLOBAL",1)
~ EXTERN ~RASAA25J~ 246
  IF ~  Global("OH_nyalee","GLOBAL",0)
IsValidForPartyDialogue("dorn")
~ THEN DO ~SetGlobal("OH_nyalee","GLOBAL",1)
~ EXTERN ~DORN25J~ 224
END

IF ~~ THEN BEGIN 30 // from: 29.0
  SAY #66146 /* ~Come, spirits of the glade! Come, woodsies of the forest! We... we must protects my boy! My precious Yaga-Shura!~ */
  IF ~~ THEN DO ~SetQuestDone(97351)
AddJournalEntry(97352,QUEST_DONE)
CreateVisualEffect("SPANISUM",[439.645])
CreateVisualEffect("SPANISUM",[771.575])
CreateVisualEffect("SPANISUM",[789.455])
CreateVisualEffect("SPANISUM",[920.589])
CreateVisualEffect("SPANISUM",[541.834])
CreateCreature("SPIDVO01",[439.645],SE)
CreateCreature("HGMOUND",[771.575],SE)
CreateCreature("HGMOUND",[789.455],SE)
CreateCreature("HGNYMPH",[920.589],SE)
CreateCreature("HGNYMPH",[541.834],SE)
Enemy()
~ UNSOLVED_JOURNAL #66263 /* ~Defeating Yaga-Shura

Nyalee did as she promised, although perhaps having her heart returned did not affect her in the way she thought it would. Regardless, Yaga-Shura's heart has been extinguished. Hopefully, the giant himself is now weakened. There is only one way to find out: I must proceed to the siege camp outside of the city and confront Yaga-Shura himself.~ */ EXIT
END

IF ~~ THEN BEGIN 31 // from: 16.1 24.1
  SAY #73217 /* ~Mmmm... it is Nyalee's own heart in the chest, oh yes. But it does Nyalee little good to haves her heart without the boy's. Find his heart, spawn-child... I needs them both!~ */
  IF ~~ THEN REPLY #73219 /* ~Where would I find these hearts?~ */ GOTO 17
  IF ~~ THEN REPLY #73221 /* ~What kind of reward will you give me if I retrieve these hearts?~ */ GOTO 18
  IF ~~ THEN REPLY #73223 /* ~Very well. I shall seek out these hearts and return.~ */ GOTO 19
  IF ~~ THEN REPLY #73226 /* ~No! I do not trust you! I will not help you do this.~ */ GOTO 20
END

IF ~~ THEN BEGIN 32 // from: 16.2 24.2
  SAY #73218 /* ~Mmmm... it is the boy's heart, oh yes. The heart of the giant, Yaga-Shura. But you must finds my own heart too, spawn-child. I cans do nothing to the boy's heart without my own.~ */
  IF ~~ THEN REPLY #73220 /* ~Where would I find these hearts?~ */ GOTO 17
  IF ~~ THEN REPLY #73222 /* ~What kind of reward will you give me if I retrieve these hearts?~ */ GOTO 18
  IF ~~ THEN REPLY #73224 /* ~Very well. I shall seek out these hearts and return.~ */ GOTO 19
  IF ~~ THEN REPLY #73225 /* ~No! I do not trust you! I will not help you do this.~ */ GOTO 20
END
