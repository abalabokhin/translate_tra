// creator  : /tmp/.mount_NearInhFdnjM/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Icewind Dale Enhanced Edition
// resource : DELISIA.DLG
// source   : data/DLGFILE.bif
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~DELISIA~

IF ~  GlobalLT("Siren_Quest","GLOBAL",2)
~ THEN BEGIN 0 // from:
  SAY #4384 /* ~This woman has the skin like the surface of the lake, light green hair, and delicate features, like that of an elf. At your approach, she begins to sing a soft, flowing song, like the sound of a great undersea current—but you have no idea *why* the song reminds you of that. In a moment, the song... and the feeling... passes, and the woman looks at you hopefully.~ */
  IF ~  Global("Siren_Quest","GLOBAL",1)
~ THEN REPLY #5132 /* ~That song—are you the woman that Jhonen sees in his dreams?~ */ DO ~SetGlobal("Know_Elisia","GLOBAL",1)
~ GOTO 5
  IF ~  Class(LastTalkedToBy,BARD_ALL)
Global("Bard_Greeting","GLOBAL",0)
~ THEN REPLY #5153 /* ~Perhaps I can answer your song with another, my lady...~ */ DO ~SetGlobal("Bard_Greeting","GLOBAL",1)
AddXP2DA("Level_1_Easy")
DisplayStringNoNameDlg(Myself,30979)
SetGlobal("Know_Elisia","GLOBAL",1)
AddJournalEntry(23507,QUEST)
~ GOTO 3
  IF ~  Class(LastTalkedToBy,BARD_ALL)
Global("Bard_Greeting","GLOBAL",1)
~ THEN REPLY #5157 /* ~I'm sorry, my lady. We have not yet found the one you seek.~ */ EXIT
  IF ~  Race(LastTalkedToBy,ELF)
!Class(LastTalkedToBy,BARD_ALL)
~ THEN REPLY #5160 /* ~As one elf to another, I ask that you speak in the tongue of those that walk upon the land—what has brought you from your home in the lake, sister?~ */ DO ~SetGlobal("Know_Elisia","GLOBAL",1)
AddJournalEntry(23507,QUEST)
~ GOTO 1
  IF ~~ THEN REPLY #5168 /* ~Who in the Hells are you? What are you doing here?~ */ DO ~SetGlobal("Know_Elisia","GLOBAL",1)
AddJournalEntry(23507,QUEST)
~ GOTO 1
  IF ~~ THEN REPLY #5171 /* ~Uh... I'm sorry, I don't understand you.~ */ DO ~SetGlobal("Know_Elisia","GLOBAL",1)
AddJournalEntry(23507,QUEST)
~ GOTO 1
  IF ~~ THEN REPLY #5175 /* ~I'll be on my way. Farewell.~ */ DO ~SetGlobal("Know_Elisia","GLOBAL",1)
~ EXIT
END

IF ~~ THEN BEGIN 1 // from: 0.3 0.4 0.5
  SAY #5179 /* ~The woman looks pained, but she does not respond.~ */
  IF ~  Global("Siren_Quest","GLOBAL",1)
~ THEN REPLY #5132 /* ~That song—are you the woman that Jhonen sees in his dreams?~ */ GOTO 5
  IF ~  Class(LastTalkedToBy,BARD_ALL)
Global("Bard_Greeting","GLOBAL",0)
~ THEN REPLY #5153 /* ~Perhaps I can answer your song with another, my lady...~ */ DO ~SetGlobal("Bard_Greeting","GLOBAL",1)
AddXP2DA("Level_1_Easy")
DisplayStringNoNameDlg(Myself,30979)
~ GOTO 3
  IF ~  Class(LastTalkedToBy,BARD_ALL)
Global("Bard_Greeting","GLOBAL",1)
~ THEN REPLY #5157 /* ~I'm sorry, my lady. We have not yet found the one you seek.~ */ EXIT
  IF ~~ THEN REPLY #5196 /* ~Begone from here, spirit! If you are seen on these shores again, plaguing the townsfolk, I'll see to it you're gutted like a fish! Now go!~ */ GOTO 2
  IF ~~ THEN REPLY #5199 /* ~Won't talk, eh? Then perhaps some steel would teach you to speak up when your betters address you.~ */ DO ~IncrementGlobal("Evil_Elisia_1","GLOBAL",-1)
IncrementGlobal("Good","GLOBAL",-1)
~ GOTO 2
  IF ~~ THEN REPLY #5251 /* ~Farewell, then. You'd best conceal yourself if you don't want the other townsfolk to see you.~ */ EXIT
END

IF ~~ THEN BEGIN 2 // from: 1.3 1.4
  SAY #5254 /* ~The woman looks startled, then suddenly vanishes, her body streaming away to water.~ */
  IF ~~ THEN DO ~SetGlobal("Elisia_Vanish","GLOBAL",1)
~ EXIT
END

IF ~~ THEN BEGIN 3 // from: 0.1 1.1
  SAY #5257 /* ~As you sing, the woman lends her voice to yours, creating an interweaving melody. To your surprise, you find you *understand* her song—and what has brought her here.~ */
  IF ~  Global("Siren_Quest","GLOBAL",1)
~ THEN REPLY #5132 /* ~That song—are you the woman that Jhonen sees in his dreams?~ */ GOTO 5
  IF ~  Global("Siren_Quest","GLOBAL",0)
~ THEN REPLY #34540 /* ~You're looking for someone... one of the fishermen, correct? You speak to him in dreams, but you are not allowed to approach him in the flesh.~ */ GOTO 4
END

IF ~~ THEN BEGIN 4 // from: 3.1
  SAY #34541 /* ~She nods, relieved, then looks at you imploringly.~ */
  IF ~~ THEN REPLY #34542 /* ~I'll see if I can go find the one you seek, lady. I'll return when I find him.~ */ EXIT
END

IF ~~ THEN BEGIN 5 // from: 0.0 1.0 3.0
  SAY #34543 /* ~::Jho-nyn?::~ */
  IF ~~ THEN REPLY #34544 /* ~Yes, Jhonen—you *are* the woman from his dreams, aren't you?~ */ DO ~SetGlobal("Siren_Quest","GLOBAL",2)
~ GOTO 6
END

IF ~~ THEN BEGIN 6 // from: 5.0
  SAY #34545 /* ~::Yes—yes!:: ::Have your eyes fallen upon him?:: ::Do you know where it is he walks?::~ */
  IF ~~ THEN REPLY #34546 /* ~Yes, I spoke to him recently. He sees you in his dreams, but he doesn't know what you want of him. What *do* you want?~ */ GOTO 7
END

IF ~~ THEN BEGIN 7 // from: 6.0
  SAY #34547 /* ~::I am of the calling Elisia-of-the-Sky's-Mirror.:: ::My heart is Jho-nyn's, but he cannot see me in the flesh, or else I will become as the currents upon the shore.:: ::A gift do I have for him, from one of his blood long ago, who also held my heart, but not as Jho-nyn holds it now.::~ */
  IF ~~ THEN REPLY #34548 /* ~Gift? What do you mean?~ */ GOTO 8
END

IF ~~ THEN BEGIN 8 // from: 7.0
  SAY #34549 /* ~::Many reflections of the moon have come and gone since the day in which the one of the blood of Jho-nyn fell beneath the waters of the lake.:: ::He fought the last of the great white serpents that swam upon the northern winds, the queen mother Icasaracht, who now lies without life on the bed of the lake.:: ::A promise was made, and I must honor it.::~ */
  IF ~~ THEN REPLY #34550 /* ~What promise?~ */ GOTO 9
END

IF ~~ THEN BEGIN 9 // from: 8.0
  SAY #34551 /* ~::The one from whom Jho-nyn comes asked I see his blade returned to those of his blood if the queen serpent Icasaracht drank his life.:: ::She did, but not before he dealt her a mortal blow.:: ::From the depths of the lake, I have brought the fire-shaped steel that ended her life.:: ::It is intended that it be belonging of Jho-nyn now.:: ~ */
  IF ~~ THEN REPLY #34552 /* ~So you wish to return the sword of Jhonen's ancestor to him, but you cannot because the sight of you will make you stream away to water?~ */ GOTO 10
END

IF ~~ THEN BEGIN 10 // from: 9.0
  SAY #34553 /* ~::It is one of the laws in the lands beneath the lake's mirror.:: ::Will you give this to Jho-nyn and tell him my heart?:: ::My songs are his, my heart is his.::~ */
  IF ~  Class(LastTalkedToBy,BARD_ALL)
~ THEN REPLY #34554 /* ~Forgive me, Elisia-of-the-Sky's-Mirror, but there are *many* tales of gifts that are more than they appear, perhaps even dangerous.~ */ GOTO 13
  IF ~  !Class(LastTalkedToBy,BARD_ALL)
~ THEN REPLY #5379 /* ~I will see to it this blade is returned to Jhonen, Elisia.~ */ DO ~GiveItemCreate("JhoSwd1",LastTalkedToBy,0,0,0)
~ GOTO 11
END

IF ~~ THEN BEGIN 11 // from: 10.1 16.0 17.0
  SAY #5380 /* ~::Here, then, I entrust this to your keeping until your path crosses with that of Jho-nyn.:: ::Return when you have given it to him.:: ::I must know if it has found its way back to its home.::~ */
  IF ~~ THEN REPLY #5381 /* ~I'll return when I've given it to Jhonen, Elisia. Farewell.~ */ DO ~AddJournalEntry(34497,QUEST)
~ EXIT
END

IF ~~ THEN BEGIN 12 // from:
  SAY #5382 /* ~[no text]~ */
  IF ~~ THEN REPLY #5383 /* ~[no text]~ */ EXIT
END

IF ~~ THEN BEGIN 13 // from: 10.0
  SAY #5384 /* ~::I mean no harm upon Jho-nyn.::~ */
  IF ~~ THEN REPLY #5385 /* ~Ah, I did not ask about your intentions, I asked about the *gift*—you've said nothing of what it may do. As for no harm upon Jhonen, well, your dreams are already hurting him, whether you mean them to or not.~ */ GOTO 14
END

IF ~~ THEN BEGIN 14 // from: 13.0
  SAY #5386 /* ~::The dreams were the only way I could speak to him.:: ::The blade is for him.:: ::I only wish him to dwell in the waves beside me.:: ~ */
  IF ~~ THEN REPLY #5388 /* ~But humans can't *live* beneath the waves, Elisia. For your kind, you are obviously headstrong to appear upon the shores here where anyone may see you. That speaks to me a desperate heart. And a desperate heart does dangerous things.~ */ GOTO 15
END

IF ~~ THEN BEGIN 15 // from: 14.0
  SAY #5394 /* ~::There is no truth I can offer in these broken words that will show you that I nor this gift mean Jho-nyn harm.::~ */
  IF ~~ THEN REPLY #5397 /* ~Words may not suffice to show me your intentions, but a song might. Teach me your song, Elisia, and I shall see to it the blade you hold is carried safely to its rightful owner.~ */ DO ~AddXP2DA("Level_1_Easy")
DisplayStringNoNameDlg(Myself,30851)
~ GOTO 16
  IF ~~ THEN REPLY #5413 /* ~Words will not suffice, Elisia—they may carry lies and truths equally well, depending on the skill of the speaker. I require a physical token of your intentions.~ */ DO ~GiveItemCreate("EliGem",LastTalkedToBy,5,0,0)
~ GOTO 17
END

IF ~~ THEN BEGIN 16 // from: 15.0
  SAY #5416 /* ~She sings, and you *feel* the words rather than hear them. Images of the lake, the currents, and Elisia's watch over the skeletons of all those that lie beneath the waves, dragon and human, fill your vision. When her song ends, you feel yourself stunned for a moment. She is trustworthy—and she carries nothing but love in her heart for Jhonen.~ */
  IF ~~ THEN REPLY #5660 /* ~I will see to it this blade is returned to Jhonen, Elisia. I think it will make a grand tale indeed.~ */ DO ~GiveItemCreate("JhoSwd1",LastTalkedToBy,0,0,0)
~ GOTO 11
  IF ~~ THEN REPLY #5661 /* ~Pah! That song is but a song, and it speaks nothing of your heart. Were you not *listening* when I said I needed proof? I require a physical token of your good intentions.~ */ DO ~GiveItemCreate("EliGem",LastTalkedToBy,5,0,0)
IncrementGlobal("Chaotic_Elisia_1","GLOBAL",-1)
IncrementGlobal("Law","GLOBAL",-1)
IncrementGlobal("Evil_Elisia_2","GLOBAL",-1)
IncrementGlobal("Good","GLOBAL",-1)
~ GOTO 17
END

IF ~~ THEN BEGIN 17 // from: 15.1 16.1
  SAY #5662 /* ~She looks pained, then nods. You watch as she brings her palms together, then apart, gemstones falling from her hands like droplets of water.~ */
  IF ~~ THEN REPLY #5663 /* ~These will be sufficient, I think. I will see to it this blade is returned to Jhonen, Elisia. I think it will make a grand tale indeed.~ */ DO ~GiveItemCreate("JhoSwd1",LastTalkedToBy,0,0,0)
AddJournalEntry(34497,QUEST)
~ GOTO 11
END

IF ~  !Global("Elisia_Vanish","GLOBAL",1)
GlobalGT("Siren_Quest","GLOBAL",1)
~ THEN BEGIN 18 // from:
  SAY #5664 /* ~::Have you found Jho-nyn?::~ */
  IF ~  Global("Siren_Quest","GLOBAL",3)
~ THEN REPLY #5665 /* ~Yes, and I returned the blade to him.~ */ DO ~AddXP2DA("Level_1_Easy")
DisplayStringNoNameDlg(Myself,14333)
GiveItemCreate("Misc36",LastTalkedToBy,0,0,0)
AddJournalEntry(16320,QUEST_DONE)
EraseJournalEntry(23507)
EraseJournalEntry(2080)
EraseJournalEntry(34497)
EraseJournalEntry(11408)
EraseJournalEntry(2079)
~ GOTO 19
  IF ~  Global("Siren_Quest","GLOBAL",2)
~ THEN REPLY #5666 /* ~Er, yes, I have. He was very happy to get that broken sword you dredged up and tells you that you should reward me if you can for my efforts. Oh, and he said don't ever send him any more dreams or speak to him—he wants to be left alone, to, uh, enjoy the blade.~ */ DO ~GiveItemCreate("Misc36",LastTalkedToBy,0,0,0)
AddJournalEntry(15731,QUEST_DONE)
EraseJournalEntry(23507)
EraseJournalEntry(2080)
EraseJournalEntry(34497)
EraseJournalEntry(11408)
EraseJournalEntry(2079)
~ GOTO 20
  IF ~~ THEN REPLY #5667 /* ~Not yet, Elisia. I'm still searching for him. I'll return when I've found him.~ */ EXIT
END

IF ~~ THEN BEGIN 19 // from: 18.0
  SAY #5668 /* ~::You have my gratitude.:: ::Please take this shaped piece of sand which I have taken from the bed of the lake.:: ::I have heard that those that walk upon land value such things.::~ */
  IF ~~ THEN REPLY #5670 /* ~Thank you, Elisia. Farewell.~ */ DO ~SetGlobal("Siren_Quest","GLOBAL",4)
SetGlobal("Elisia_Vanish","GLOBAL",1)
~ EXIT
END

IF ~~ THEN BEGIN 20 // from: 18.1
  SAY #5668 /* ~::You have my gratitude.:: ::Please take this shaped piece of sand which I have taken from the bed of the lake.:: ::I have heard that those that walk upon land value such things.::~ */
  IF ~~ THEN REPLY #6869 /* ~Excellent, excellent... thank you. Farewell.~ */ DO ~SetInterrupt(FALSE)
SetGlobal("Elisia_Vanish","GLOBAL",1)
~ EXIT
END
