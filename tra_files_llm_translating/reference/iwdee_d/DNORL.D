// creator  : /tmp/.mount_NearInhFdnjM/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Icewind Dale Enhanced Edition
// resource : DNORL.DLG
// source   : data/DLGFILE.bif
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~DNORL~

IF ~  NumberOfTimesTalkedTo(0)
~ THEN BEGIN 0 // from:
  SAY #7952 /* ~I assume you have brought me more topazes to cut. Well, set them down and leave me to my work.~ */
  IF ~~ THEN REPLY #10780 /* ~Uh... sorry, I don't know what you're talking about.~ */ GOTO 2
END

IF ~  NumTimesTalkedToGT(0)
~ THEN BEGIN 1 // from:
  SAY #10781 /* ~Hello again. What are you still doing around here?~ */
  IF ~  Global("SPRITE_IS_DEADMarketh","GLOBAL",1)
~ THEN REPLY #10782 /* ~Marketh's dead. I killed him.~ */ GOTO 15
  IF ~~ THEN REPLY #10783 /* ~Nothing much. Farewell, Norl.~ */ EXIT
END

IF ~~ THEN BEGIN 2 // from: 0.0
  SAY #10784 /* ~Hmm... I suppose even Marketh's goons aren't bored enough to come in here and harass me. My name is Norl. I am a gem-cutter. Marketh keeps me here so I can cut gemstones for his master and craft jewelry for his concubine.~ */
  IF ~~ THEN REPLY #10785 /* ~What's wrong with your legs?~ */ GOTO 3
  IF ~~ THEN REPLY #10786 /* ~Who's Marketh?~ */ DO ~AddJournalEntry(34168,INFO)
~ GOTO 4
  IF ~~ THEN REPLY #10787 /* ~Who's his master?~ */ GOTO 5
END

IF ~~ THEN BEGIN 3 // from: 2.0 4.1
  SAY #10788 /* ~Marketh hobbled me because I tried to escape. I suppose I should be happy. At least he didn't cut out my tongue. Someday that bastard will get what's coming to him.~ */
  IF ~~ THEN REPLY #10786 /* ~Who's Marketh?~ */ GOTO 4
  IF ~~ THEN REPLY #10789 /* ~Who's Marketh's master?~ */ GOTO 5
  IF ~  Global("SPRITE_IS_DEADMarketh","GLOBAL",1)
~ THEN REPLY #10794 /* ~He already did. I killed him.~ */ GOTO 15
  IF ~~ THEN REPLY #10795 /* ~Farewell, Norl.~ */ EXIT
END

IF ~~ THEN BEGIN 4 // from: 2.1 3.0
  SAY #10796 /* ~Marketh is the human who lives in Old Dorn's Palace. He's set himself up as the Lord Chamberlain. He lives there with his concubine, Ginafae, and his two bodyguards. A gang of his thugs, led by a halfling named Seth, guards the entrance to the palace. Marketh likes to make himself seem very worldly and important. He's nothing but a common thug.~ */
  IF ~~ THEN REPLY #10797 /* ~Who does Marketh work for? What's he doing down here?~ */ GOTO 5
  IF ~~ THEN REPLY #10785 /* ~What's wrong with your legs?~ */ GOTO 3
  IF ~~ THEN REPLY #10795 /* ~Farewell, Norl.~ */ EXIT
END

IF ~~ THEN BEGIN 5 // from: 2.2 3.1 4.0
  SAY #10800 /* ~Marketh serves a priest of a human god called Ilmater. I don't know anything about the religion, but it seems to me like it must be a church of cruel punishment and slavery. He's always telling us that we have to suffer for Ilmater, and that we have to be slaves to his will and the will of the church.~ */
  IF ~~ THEN REPLY #10801 /* ~What is this priest's name? What does he look like?~ */ GOTO 6
  IF ~~ THEN REPLY #10795 /* ~Farewell, Norl.~ */ EXIT
END

IF ~~ THEN BEGIN 6 // from: 5.0
  SAY #10804 /* ~His name is Poquelin. Revered Brother Poquelin. He looks like a madman. He wears white robes with red stains on the bottom, like he walks through blood. The stains are on his sleeves, too. His wrists are always in bandages. He's got a red cap that he wears and his eyes... they're like ice.~ */
  IF ~~ THEN REPLY #10812 /* ~Hmm. Where can I find this man?~ */ GOTO 7
  IF ~~ THEN REPLY #10795 /* ~Farewell, Norl.~ */ EXIT
END

IF ~~ THEN BEGIN 7 // from: 6.0
  SAY #10814 /* ~I don't know. I'm not sure I want to know, either. Every once in a while, when Marketh comes here, I have the urge to jump up and hit him. I thought about doing the same thing when Poquelin came here. As soon as I did, he grabbed my face and looked right into my eyes. It was like he knew.~ */
  IF ~~ THEN REPLY #10815 /* ~Interesting. Farewell, Norl.~ */ EXIT
END

IF ~~ THEN BEGIN 8 // from:
  SAY #10816 /* ~Certainly. I would leap at the chance. Just tell me what I need to do.~ */
  IF ~~ THEN REPLY #10817 /* ~Marketh has a ring that he uses to teleport all over Dorn's Deep. If you could make a copy of that ring, we might be able to switch it and trap him.~ */ DO ~AddJournalEntry(16530,QUEST)
~ GOTO 9
  IF ~~ THEN REPLY #10818 /* ~Never mind, Norl. Farewell.~ */ EXIT
END

IF ~~ THEN BEGIN 9 // from: 8.0
  SAY #10819 /* ~I know that ring well, but not that well. If I could get hold of the ring itself, I could do it. Otherwise, I don't believe I'd be able to make an accurate copy.~ */
  IF ~  PartyHasItem("Portrait")
~ THEN REPLY #10820 /* ~Well, I do have a drawing of him that I got from two sculptors. It shows his ring in great detail. Would that do the trick?~ */ DO ~AddJournalEntry(16028,QUEST)
~ GOTO 10
  IF ~~ THEN REPLY #10821 /* ~Hmm. That is a problem. I'll try to figure something out. Farewell.~ */ EXIT
END

IF ~~ THEN BEGIN 10 // from: 9.0 11.0
  SAY #10822 /* ~Yes... yes... that will do nicely. This ring will be my greatest piece yet...~ */
  IF ~~ THEN REPLY #10823 /* ~Sure. Here you go. I'll come back in a while to pick the ring up.~ */ DO ~TakePartyItem("Portrait")
SetGlobal("Marketh_Ring","GLOBAL",3)
SetGlobalTimer("Ring_Quest_Time","GLOBAL",ONE_DAY)
~ EXIT
END

IF ~~ THEN BEGIN 11 // from:
  SAY #10824 /* ~Ah. You again. Do you have the ring?~ */
  IF ~  PartyHasItem("Portrait")
~ THEN REPLY #10825 /* ~No, but I do have a drawing of him from two sculptors. It shows the ring in great detail. Would that do the trick?~ */ DO ~AddJournalEntry(16028,QUEST)
~ GOTO 10
  IF ~~ THEN REPLY #10826 /* ~No, not yet. Sorry. Farewell.~ */ EXIT
END

IF ~~ THEN BEGIN 12 // from:
  SAY #10827 /* ~I'm sorry, but the ring's not ready yet. Come back later and I'll have what you need.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 13 // from:
  SAY #10833 /* ~Ah! The ring is finished, gracious allies. Here it is, a silver band with a big fat emerald for Marketh's big fat head. It won't be easy to switch them, I'd imagine, but Callarduran will be with you.~ */
  IF ~~ THEN REPLY #10835 /* ~Thanks, Norl. Farewell.~ */ DO ~GiveItemCreate("RingCop",LastTalkedToBy,1,1,1)
SetGlobal("Marketh_Ring","GLOBAL",4)
AddJournalEntry(34266,QUEST_DONE)
EraseJournalEntry(15780)
EraseJournalEntry(34271)
EraseJournalEntry(16028)
EraseJournalEntry(16530)
~ EXIT
END

IF ~~ THEN BEGIN 14 // from:
  SAY #10836 /* ~Let me know when you give Marketh the punishment he has coming to him. I can't wait to see his reign of terror come to an end.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 15 // from: 1.0 3.2
  SAY #10837 /* ~Justice has finally been served. Thank you for your help. I will remember you for the rest of my days.~ */
  IF ~~ THEN EXIT
END
