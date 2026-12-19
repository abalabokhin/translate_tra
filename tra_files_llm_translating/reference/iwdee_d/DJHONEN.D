// creator  : /tmp/.mount_NearInhFdnjM/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Icewind Dale Enhanced Edition
// resource : DJHONEN.DLG
// source   : data/DLGFILE.bif
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~DJHONEN~
//////////////////////////////////////////////////
// WARNING: this file contains non-trivial WEIGHTs
//////////////////////////////////////////////////

IF WEIGHT #5 /* Triggers after states #: 16 15 19 18 24 even though they appear after this state */
~  NumberOfTimesTalkedTo(0)
Global("Jhonen_Leaving","GLOBAL",0)
GlobalLT("Siren_Quest","GLOBAL",3)
~ THEN BEGIN 0 // from:
  SAY #34526 /* ~Hmmmm... eh? Oh! Sorry, friend... I didn't see you standing there. Name's Jhonen. Something I can do for you?~ */
  IF ~~ THEN REPLY #5079 /* ~Are you all right? You seem preoccupied.~ */ GOTO 2
  IF ~~ THEN REPLY #5080 /* ~I'm surprised you saw me as deep into day-dreaming as you seem to be. Your time might be better spent fishing in the lake than in your dreams.~ */ GOTO 3
  IF ~~ THEN REPLY #5081 /* ~Sorry for disturbing you. I'll take my leave.~ */ EXIT
END

IF WEIGHT #6 /* Triggers after states #: 16 15 19 18 24 even though they appear after this state */
~  NumTimesTalkedToGT(0)
Global("Jhonen_Leaving","GLOBAL",0)
GlobalLT("Siren_Quest","GLOBAL",3)
~ THEN BEGIN 1 // from:
  SAY #5082 /* ~Hmmm... eh? Oh, greetings to you again. Forget something last time we spoke?~ */
  IF ~  Global("Siren_Quest","GLOBAL",2)
~ THEN REPLY #5084 /* ~Jhonen, I think I found the reason for those dreams you're having.~ */ GOTO 9
  IF ~  Global("Siren_Quest","GLOBAL",1)
Global("Elisia_Vanish","GLOBAL",1)
~ THEN REPLY #6386 /* ~Jhonen, I think I found the reason for those dreams you're having. It was a sea spirit by the shore, and I drove her away.~ */ GOTO 17
  IF ~  Global("Siren_Quest","GLOBAL",0)
~ THEN REPLY #5085 /* ~Well, I was curious: are you all right? You seem preoccupied... even more so than when we last talked.~ */ GOTO 2
  IF ~  Global("Siren_Quest","GLOBAL",0)
~ THEN REPLY #5086 /* ~You're one to speak of forgetfulness, considering how deep into day-dreams you seem to be. Your time might be better spent fishing in the lake than in your dreams.~ */ GOTO 3
  IF ~~ THEN REPLY #5087 /* ~No, not at all. Sorry for disturbing you. Farewell.~ */ EXIT
END

IF ~~ THEN BEGIN 2 // from: 0.0 1.2
  SAY #5088 /* ~No, no, I'm fine—just taking in the view of the lake for a bit, trying to shake these dreams out of my head... the lake's beautiful, isn't it?~ */
  IF ~  Class(LastTalkedToBy,BARD_ALL)
~ THEN REPLY #5089 /* ~Ah, it is indeed. Many a song has been written about light upon a lake's mirror. It's like looking into the sky, isn't it?~ */ GOTO 4
  IF ~~ THEN REPLY #5090 /* ~Dreams? Usually those fade upon waking, friend. Mayhap a day's worth of fishing will chase them away.~ */ GOTO 6
  IF ~~ THEN REPLY #5091 /* ~I must take my leave. Farewell.~ */ EXIT
END

IF ~~ THEN BEGIN 3 // from: 0.1 1.3
  SAY #5092 /* ~Well, perhaps so, but my luck's not been what it has been in the past. I head farther out, but there's no fish to be found. Even my dreams have been troubled by it.~ */
  IF ~~ THEN REPLY #5093 /* ~What kind of dreams?~ */ GOTO 7
  IF ~~ THEN REPLY #1711 /* ~I must take my leave. Farewell.~ */ EXIT
END

IF ~~ THEN BEGIN 4 // from: 2.0
  SAY #5095 /* ~Aye, you've hit on the head, you have! Songs, you say? Odd you should mention that; I've heard many a song in my dreams—mayhap it's part of a snippet I heard once before. Would you know of it if I were to hum a few bars?~ */
  IF ~~ THEN REPLY #5096 /* ~I may... my repertoire is somewhat limited, but go ahead.~ */ GOTO 5
  IF ~~ THEN REPLY #5097 /* ~As long as you don't mangle the tune too badly, I might. Just be sure to stop when I tell you to.~ */ GOTO 5
END

IF ~~ THEN BEGIN 5 // from: 4.0 4.1
  SAY #5098 /* ~It's kind of a hmmmnnn... srnnnn... srnnnn... ha-nnnnn... and then—it's... it's like—damn, I can't quite get it! And I hear it so clearly in my dreams, too; the tune's like crystal.~ */
  IF ~~ THEN REPLY #5099 /* ~No, no, I think I recognize the general tone. It's definitely not a human verse, though—the "srrnnn-srnnn" tempo there is more like ocean waves and currents—like sea elves, or sirens. And you say you've been having strange dreams, too? Hmmmm. Tell me about them.~ */ GOTO 7
END

IF ~~ THEN BEGIN 6 // from: 2.1
  SAY #5100 /* ~Ah, well, the dreams have been fishing in *me* of late, friend. So much so I can barely catch a wink before they rouse me from it. A frustration it is at times; sometimes, it seems like they're more real than the waking world.~ */
  IF ~~ THEN REPLY #5093 /* ~What kind of dreams?~ */ GOTO 7
  IF ~~ THEN REPLY #1711 /* ~I must take my leave. Farewell.~ */ EXIT
END

IF ~~ THEN BEGIN 7 // from: 3.0 5.0 6.0
  SAY #5103 /* ~Well, there's a woman... and don't give me that eye, it's not like you think... she walks upon the surface of the lake as if it were flagstones instead of waves. She doesn't say anything, just sings—beautiful songs, but I can't understand a word.~ */
  IF ~  Race(LastTalkedToBy,ELF)
~ THEN REPLY #5104 /* ~Some races that dwell beneath the sea, including the elves, don't speak as we do. Perhaps the woman is speaking to you. And speaking through dreams would not be beyond their talents.~ */ GOTO 8
  IF ~  Global("Siren_Quest","GLOBAL",2)
~ THEN REPLY #5105 /* ~The woman in your dreams is a sea spirit, Jhonen. Her kind speak through song, which is why you couldn't understand her.~ */ GOTO 10
  IF ~  Global("Know_Elisia","GLOBAL",1)
GlobalLT("Siren_Quest","GLOBAL",2)
~ THEN REPLY #6385 /* ~Hmmm. I think I may have met this woman by the shores of the lake.~ */ GOTO 8
  IF ~~ THEN REPLY #5106 /* ~Well, if dreams are your only worry, Jhonen, your life can't be too bad. Dreams should be a comfort, not a curse.~ */ GOTO 8
  IF ~~ THEN REPLY #1711 /* ~I must take my leave. Farewell.~ */ EXIT
END

IF ~~ THEN BEGIN 8 // from: 7.0 7.2 7.3
  SAY #5108 /* ~If truth be told, friend, I... th... dammit, there's no sense to it! These dreams are eating at me like a starving wolf! I can barely hold a daily thought in my head before the memory of the dreams hounds its way back in there. I... by the Hells, I don't know how much more of this I can take.~ */
  IF ~  Global("Siren_Quest","GLOBAL",2)
~ THEN REPLY #5105 /* ~The woman in your dreams is a sea spirit, Jhonen. Her kind speak through song, which is why you couldn't understand her.~ */ GOTO 10
  IF ~  Global("Know_Elisia","GLOBAL",1)
GlobalLT("Siren_Quest","GLOBAL",2)
Global("Elisia_Vanish","GLOBAL",0)
~ THEN REPLY #6383 /* ~Hmmm. The woman by the shore didn't seem threatening, but... well, let me see what I can do.~ */ DO ~SetGlobal("Siren_Quest","GLOBAL",1)
~ GOTO 9
  IF ~  GlobalLT("Siren_Quest","GLOBAL",2)
Global("Elisia_Vanish","GLOBAL",1)
~ THEN REPLY #6384 /* ~Hmmm. The woman by the shore didn't seem threatening, but... well, I was forced to drive her away. She may have been this woman from your dreams—perhaps a sea spirit. In any event, she's gone.~ */ GOTO 17
  IF ~  Global("Know_Elisia","GLOBAL",0)
GlobalLT("Siren_Quest","GLOBAL",2)
~ THEN REPLY #5110 /* ~If I can find some way to help you, Jhonen, I will. I don't know how I can, but I'll see what I can find out.~ */ DO ~SetGlobal("Siren_Quest","GLOBAL",1)
AddJournalEntry(2080,QUEST)
~ GOTO 9
  IF ~  GlobalLT("Siren_Quest","GLOBAL",2)
Global("Elisia_Vanish","GLOBAL",0)
~ THEN REPLY #1711 /* ~I must take my leave. Farewell.~ */ DO ~SetGlobal("Siren_Quest","GLOBAL",1)
~ EXIT
END

IF ~~ THEN BEGIN 9 // from: 1.0 8.1 8.3
  SAY #5112 /* ~Eh? You're not playing on a man's hopes, are you? I'd be grateful for just *one* night of peace.~ */
  IF ~  Global("Elisia_Vanish","GLOBAL",1)
~ THEN REPLY #6382 /* ~The woman in your dreams was a sea spirit, Jhonen. I drove her away; she shouldn't be bothering you anymore.~ */ GOTO 17
  IF ~  Global("Siren_Quest","GLOBAL",2)
~ THEN REPLY #5105 /* ~The woman in your dreams is a sea spirit, Jhonen. Her kind speak through song, which is why you couldn't understand her.~ */ GOTO 10
  IF ~  GlobalLT("Siren_Quest","GLOBAL",2)
~ THEN REPLY #5114 /* ~I'll see what I can do. If I think of anything, I will return.~ */ EXIT
END

IF ~~ THEN BEGIN 10 // from: 7.1 8.0 9.1
  SAY #5115 /* ~A... sea spirit? Eh... what does she *want*, then? Why the *dreams*?~ */
  IF ~~ THEN REPLY #5116 /* ~She's one of the spirits of the lake that seek to lure men to their deaths, Jhonen—the dreams are "bait," if you will. If you would be cursed with these dreams no longer, you must give up your worldly possessions and leave this town at once. You can give your possessions to me, if you wish. I will see that they're, uh, disposed of.~ */ DO ~GiveItemCreate("Fish",LastTalkedToBy,0,0,0)
GiveItemCreate("Fish",LastTalkedToBy,0,0,0)
GiveItemCreate("Fish",LastTalkedToBy,0,0,0)
GiveItemCreate("Dagg01",LastTalkedToBy,0,0,0)
IncrementGlobal("Chaotic_Jhonen_1","GLOBAL",-1)
IncrementGlobal("Law","GLOBAL",-1)
IncrementGlobal("Evil_Jhonen_1","GLOBAL",-1)
IncrementGlobal("Good","GLOBAL",-1)
AddXP2DA("Level_1_Easy")
DisplayStringNoNameDlg(Myself,6306)
AddJournalEntry(2079,QUEST)
~ GOTO 12
  IF ~  PartyHasItem("JhoSwd1")
~ THEN REPLY #5117 /* ~Her name is Elisia. Speaking through dreams is one of the talents of her race—she speaks to you because she loved one of your ancestors and has carried a promise for him for many, many years.~ */ GOTO 11
  IF ~  !PartyHasItem("JhoSwd1")
~ THEN REPLY #5118 /* ~Uh, she wanted me to give you a gift, but I seem to have misplaced it. If I find it, I shall return.~ */ EXIT
END

IF ~~ THEN BEGIN 11 // from: 10.1
  SAY #5120 /* ~One of my *ancestors*? Why come to me, then?~ */
  IF ~~ THEN REPLY #5121 /* ~Your features remind her of him, and your heart is as strong, if not stronger. She has come to love you, but she cannot let you see her in the flesh. She wishes to give you something that belonged to your ancestor, if you would take it.~ */ DO ~AddXP2DA("Level_1_Easy")
DisplayStringNoNameDlg(Myself,6257)
SetGlobal("Siren_Quest","GLOBAL",3)
~ GOTO 13
END

IF ~~ THEN BEGIN 12 // from: 10.0
  SAY #5122 /* ~I was fearing it was such a thing—the song in my dreams was too beautiful to be anything else but trouble! My father raised no fool, and he told me never to try and fight the spirits that lurk in the North. I'll hate to leave this place, but it seems I have no choice. At least I don't have much in the way of belongings... here, take these. Farewell... and thanks, friend.~ */
  IF ~~ THEN REPLY #5123 /* ~Ah, some fish and a fisherman's knife. I'll be sure these are disposed of... properly. Now, if I were you, I'd hurry and leave, without speaking to anyone about this. Farewell, Jhonen.~ */ DO ~SetGlobal("Jhonen_Leaving","GLOBAL",1)
EscapeArea()
~ EXIT
END

IF ~~ THEN BEGIN 13 // from: 11.0
  SAY #5124 /* ~Aye, I will. Of course I will... sorry, it's... well, it's a bit much to be laid upon a fisherman all at once. I... well, I'd be honored to accept anything she wishes me to have.~ */
  IF ~~ THEN REPLY #5125 /* ~Here you are, then. It's the blade your ancestor used against Icasaracht, the last of the white dragon matriarchs. It lay within the dragon's heart for almost a century at the bottom of the waters. Carry it well and know that Elisia loves you; your dreams shall trouble you no more.~ */ DO ~AddJournalEntry(11408,QUEST)
TakePartyItem("JhoSwd1")
~ GOTO 14
END

IF ~~ THEN BEGIN 14 // from: 13.0
  SAY #5126 /* ~By the Spine of the World... even shattered, this blade's a wonder. But... no more dreams, you said? I... well, I'll miss them, actually. Her songs... beautiful. Simply beautiful.~ */
  IF ~~ THEN REPLY #5127 /* ~I'll tell her, Jhonen. Farewell.~ */ EXIT
END

IF WEIGHT #3 /* Triggers after states #: 19 18 24 even though they appear after this state */
~  Global("Jhonen_Leaving","GLOBAL",1)
~ THEN BEGIN 15 // from:
  SAY #5128 /* ~I'm on my way. Nothing but the clothes on my back to take me to the next town.~ */
  IF ~~ THEN REPLY #5129 /* ~Good. Just be sure *not* to speak of what occurred—the dreams may come again if you do.~ */ DO ~EscapeArea()
~ EXIT
END

IF WEIGHT #4 /* Triggers after states #: 19 18 24 even though they appear after this state */
~  GlobalGT("Siren_Quest","GLOBAL",2)
Global("Jhonen_Leaving","GLOBAL",0)
~ THEN BEGIN 16 // from:
  SAY #5130 /* ~Thanks again, friend. It's like the dream dust was wiped from eyes. I can't thank you enough for all you've done.~ */
  IF ~~ THEN REPLY #5131 /* ~It was no trouble, Jhonen. Glad I could help.~ */ EXIT
END

IF ~~ THEN BEGIN 17 // from: 1.1 8.2 9.0
  SAY #6380 /* ~A... sea spirit? Really?! Many thanks to you, then... my father always warned me to be wary of creatures of the sea. But—please, take these for your efforts. It's all I can offer, but...~ */
  IF ~~ THEN REPLY #6381 /* ~Thank you, Jhonen. Sleep well.~ */ DO ~GiveItemCreate("Fish",LastTalkedToBy,0,0,0)
GiveItemCreate("Fish",LastTalkedToBy,0,0,0)
GiveItemCreate("Fish",LastTalkedToBy,0,0,0)
AddXP2DA("Level_1_Easy")
DisplayStringNoNameDlg(Myself,14332)
SetGlobal("Siren_Quest","GLOBAL",4)
AddJournalEntry(6294,QUEST_DONE)
EraseJournalEntry(23507)
EraseJournalEntry(2080)
EraseJournalEntry(34497)
EraseJournalEntry(11408)
EraseJournalEntry(2079)
~ EXIT
END

IF WEIGHT #1 /* Triggers after states #: 24 even though they appear after this state */
~  GlobalGT("Know_Balance","GLOBAL",0)
Global("Siren_Quest","GLOBAL",0)
~ THEN BEGIN 18 // from:
  SAY #16138 /* ~Stand right where you are—I don't know if you're with those giants, but if you are, you won't take me without a fight.~ */
  IF ~~ THEN REPLY #16139 /* ~Calm down, we're not with the giants. We're the last remains of Hrothgar's expedition.~ */ GOTO 19
END

IF WEIGHT #2 /* Triggers after states #: 24 even though they appear after this state */
~  GlobalGT("Know_Balance","GLOBAL",0)
GlobalGT("Siren_Quest","GLOBAL",0)
~ THEN BEGIN 19 // from: 18.0
  SAY #16140 /* ~You! Thank the gods you've returned! I don't know what's happened, but the giants came out of nowhere—and the ice—it just—rose from the earth—and the villagers—the giants herded them up, and—and—~ */
  IF ~  Global("Siren_Quest","GLOBAL",0)
~ THEN REPLY #16143 /* ~Calm down. Where were the villagers taken?~ */ GOTO 20
  IF ~  GlobalGT("Siren_Quest","GLOBAL",0)
~ THEN REPLY #16144 /* ~Calm down, Jhonen. Where were the villagers taken?~ */ GOTO 20
  IF ~  GlobalGT("Freed_Everard","GLOBAL",0)
GlobalLT("Siren_Quest","GLOBAL",3)
~ THEN REPLY #16145 /* ~I've freed the villagers. You should seek safety as well. There's nothing more you can do here.~ */ GOTO 23
  IF ~  GlobalGT("Freed_Everard","GLOBAL",0)
GlobalGT("Siren_Quest","GLOBAL",2)
~ THEN REPLY #16145 /* ~I've freed the villagers. You should seek safety as well. There's nothing more you can do here.~ */ GOTO 22
END

IF ~~ THEN BEGIN 20 // from: 19.0 19.1
  SAY #16147 /* ~They took them to a camp—they tore timbers out of the buildings and used them as a stockade in the southeast corner of town, on the island. I don't know if they're okay—~ */
  IF ~  GlobalGT("Freed_Everard","GLOBAL",0)
GlobalLT("Siren_Quest","GLOBAL",3)
~ THEN REPLY #16148 /* ~I've freed them and spoken to Everard. I'm looking for a way to get into the tower. You should seek safety as well. There's nothing more you can do here.~ */ GOTO 23
  IF ~  GlobalGT("Freed_Everard","GLOBAL",0)
GlobalGT("Siren_Quest","GLOBAL",2)
~ THEN REPLY #16148 /* ~I've freed them and spoken to Everard. I'm looking for a way to get into the tower. You should seek safety as well. There's nothing more you can do here.~ */ GOTO 22
  IF ~  Global("Freed_Everard","GLOBAL",0)
~ THEN REPLY #16150 /* ~I'll see what I can do. I think I may have to deal with that tower first.~ */ DO ~AddJournalEntry(15470,QUEST)
~ GOTO 21
END

IF ~~ THEN BEGIN 21 // from: 20.2
  SAY #16151 /* ~You have to free the villagers! Everard's among them, and he may know of a way into the tower—I saw the giants drag him into the tower, then return him to the camp—I don't even know if he was breathing...~ */
  IF ~  GlobalLT("Siren_Quest","GLOBAL",3)
~ THEN REPLY #16152 /* ~I'll seek him out, then. You should seek safety now; there's nothing more you can do here.~ */ GOTO 23
  IF ~  GlobalGT("Siren_Quest","GLOBAL",2)
~ THEN REPLY #16152 /* ~I'll seek him out, then. You should seek safety now; there's nothing more you can do here.~ */ GOTO 22
END

IF ~~ THEN BEGIN 22 // from: 19.3 20.1 21.1
  SAY #16154 /* ~There is one thing I can do—that blade you brought me, so long ago? It's... healed. I simply fell asleep with it on the table beside me one night—and in the dream, it melted together again. When I awoke, it was restored. I want you to use it. Use it to defend Easthaven from these monsters.~ */
  IF ~~ THEN REPLY #16155 /* ~I will, Jhonen.~ */ DO ~GiveItemCreate("JhoSwd2",LastTalkedToBy,0,0,0)
AddXP2DA("Level_12_Average")
DisplayStringNoNameDlg(Myself,16141)
~ GOTO 23
END

IF ~~ THEN BEGIN 23 // from: 19.2 20.0 21.0 22.0
  SAY #16157 /* ~Thank you—please be careful. That tower—there's something *evil* within it; I can feel the hate from here, it's like waves streaming off the tower.~ */
  IF ~  Alignment(LastTalkedToBy,MASK_EVIL)
~ THEN REPLY #16162 /* ~Jhonen, whatever's in that tower has *never* met an evil like me. It's the one that'll need to be careful.~ */ DO ~SetGlobal("Jhonen_Done","GLOBAL",1)
EscapeArea()
~ EXIT
  IF ~  !Alignment(LastTalkedToBy,MASK_EVIL)
~ THEN REPLY #16164 /* ~I'll watch myself. Take care, Jhonen.~ */ DO ~SetGlobal("Jhonen_Done","GLOBAL",1)
EscapeArea()
~ EXIT
END

IF WEIGHT #0 ~  GlobalGT("Jhonen_Done","GLOBAL",0)
~ THEN BEGIN 24 // from:
  SAY #16166 /* ~I'm going to head to the outskirts of town. Please be careful—there are giants everywhere.~ */
  IF ~~ THEN REPLY #16164 /* ~I'll watch myself. Take care, Jhonen.~ */ DO ~EscapeArea()
~ EXIT
END
