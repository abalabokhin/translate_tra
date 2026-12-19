// creator  : /tmp/.mount_NearInhFdnjM/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Icewind Dale Enhanced Edition
// resource : DCUSTHAN.DLG
// source   : data/DLGFILE.bif
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~DCUSTHAN~

IF ~  NumberOfTimesTalkedTo(0)
~ THEN BEGIN 0 // from:
  SAY #8211 /* ~Shhhh! If you wish to remain, then stay quiet! You are in a place of knowledge and learning. I am Custhantos, caretaker of this library.~ */
  IF ~~ THEN REPLY #8212 /* ~I hope you don't take offense to this, but who in their right mind would come to this forsaken hellhole to check out a book?~ */ GOTO 1
  IF ~~ THEN REPLY #8213 /* ~I'd like to see what books you have available.~ */ GOTO 5
  IF ~~ THEN REPLY #8214 /* ~Perhaps I will drop by for some reading later. Be safe, Custhantos.~ */ EXIT
END

IF ~~ THEN BEGIN 1 // from: 0.0 3.0
  SAY #8215 /* ~While I know that people all over the realms have varied taste when it comes to beauty and art, you obviously have the tastes of one raised in the dark side of a centaur's ass. How can you make such a remark after viewing the glory and splendor of the Hand of the Seldarine? The elves in the lower levels seem pleased to live in this 'hellhole'.~ */
  IF ~~ THEN REPLY #8216 /* ~Perhaps no one has told you, Custhantos. The Hand lies in ruins and its people are shattered remnants of their former selves. Haven't you noticed *something* different about yourself?~ */ GOTO 2
  IF ~~ THEN REPLY #8217 /* ~Apologies, Custhantos. I meant no insult. I only wish to learn of you and the Hand of the Seldarine.~ */ GOTO 4
  IF ~~ THEN REPLY #8218 /* ~I think it would be best if we spoke later. Farewell.~ */ EXIT
END

IF ~~ THEN BEGIN 2 // from: 1.0
  SAY #8219 /* ~I have several stacks of books that I need to attend to. Perhaps you should return when your hallucinations have faded away. Good day!~ */
  IF ~~ THEN EXIT
END

IF ~  NumTimesTalkedToGT(0)
~ THEN BEGIN 3 // from:
  SAY #8220 /* ~How many times do I have to tell you?! Keep quiet in here. This is a place of knowledge.~ */
  IF ~~ THEN REPLY #8212 /* ~I hope you don't take offense to this, but who in their right mind would come to this forsaken hellhole to check out a book?~ */ GOTO 1
  IF ~~ THEN REPLY #8221 /* ~Show me what books you have.~ */ GOTO 5
  IF ~~ THEN REPLY #8222 /* ~Sorry, Custhantos. I'm just passing through.~ */ EXIT
END

IF ~~ THEN BEGIN 4 // from: 1.1
  SAY #8223 /* ~Then perhaps you should read some of the many compendiums to learn of the glorious history of the Hand.~ */
  IF ~~ THEN REPLY #8224 /* ~I'd like that. Show me what you have.~ */ GOTO 5
  IF ~~ THEN REPLY #8225 /* ~Some other time.~ */ EXIT
END

IF ~~ THEN BEGIN 5 // from: 0.1 3.1 4.0 6.0 8.0 9.0
  SAY #8226 /* ~Feel free to look through the library. Let me know if you find what you are looking for or if something interests you.~ */
  IF ~  Global("WorshipInTheHand","GLOBAL",0)
~ THEN REPLY #8227 /* ~I'd like to read "Worship in the Hand."~ */ DO ~GiveItemCreate("BookWor",LastTalkedToBy,0,0,0)
SetGlobal("WorshipInTheHand","GLOBAL",1)
~ GOTO 6
  IF ~  Global("RockEaters","GLOBAL",0)
~ THEN REPLY #8228 /* ~I'd like to read " 'Rock Eaters', they are not."~ */ DO ~GiveItemCreate("BookRoc",LastTalkedToBy,0,0,0)
SetGlobal("RockEaters","GLOBAL",1)
~ GOTO 6
  IF ~  Global("Corellon","GLOBAL",0)
~ THEN REPLY #8230 /* ~I'd like to read "Ancient Lore of Corellon Larethian."~ */ DO ~GiveItemCreate("BookCor",LastTalkedToBy,0,0,0)
SetGlobal("Corellon","GLOBAL",1)
~ GOTO 6
  IF ~  Global("Shevarash","GLOBAL",0)
~ THEN REPLY #8231 /* ~I'd like to read "Ancient Lore of Shevarash."~ */ DO ~GiveItemCreate("BookShe",LastTalkedToBy,0,0,0)
SetGlobal("Shevarash","GLOBAL",1)
~ GOTO 6
  IF ~  Global("Sehanine","GLOBAL",0)
~ THEN REPLY #8232 /* ~I'd like to read "Ancient Lore of Sehanine Moonbow."~ */ DO ~GiveItemCreate("BookMoo",LastTalkedToBy,0,0,0)
SetGlobal("Sehanine","GLOBAL",1)
~ GOTO 6
  IF ~  Global("Labelas","GLOBAL",0)
~ THEN REPLY #8233 /* ~I'd like to read "Ancient Lore of Labelas Enoreth."~ */ DO ~GiveItemCreate("BookLab",LastTalkedToBy,0,0,0)
SetGlobal("Labelas","GLOBAL",1)
~ GOTO 6
  IF ~  Global("Solonar","GLOBAL",0)
~ THEN REPLY #8234 /* ~I'd like to read "Ancient Lore of Solonor Thelandira."~ */ DO ~GiveItemCreate("BookSol",LastTalkedToBy,0,0,0)
SetGlobal("Solonar","GLOBAL",1)
~ GOTO 6
  IF ~  Global("Elameth","GLOBAL",0)
~ THEN REPLY #8240 /* ~I'd like to read "Elameth's Compendium."~ */ DO ~GiveItemCreate("BookCom",LastTalkedToBy,0,0,0)
SetGlobal("Elameth","GLOBAL",1)
AddJournalEntry(14408,INFO)
~ GOTO 8
  IF ~  Global("Unicorn","GLOBAL",0)
~ THEN REPLY #14608 /* ~I'd like to read "The Ecology of the Unicorn."~ */ DO ~GiveItemCreate("BookUni",LastTalkedToBy,0,0,0)
SetGlobal("Unicorn","GLOBAL",1)
AddJournalEntry(14408,INFO)
~ GOTO 9
  IF ~  Global("Training","GLOBAL",0)
~ THEN REPLY #14610 /* ~I'd like to read "Code of Training in the Seldarine's Hand."~ */ DO ~GiveItemCreate("Bookcod",LastTalkedToBy,0,0,0)
SetGlobal("Training","GLOBAL",1)
~ GOTO 6
  IF ~  Global("Hippogriff","GLOBAL",0)
~ THEN REPLY #14613 /* ~I'd like to read "Hippogriff Riders of the Hand."~ */ DO ~GiveItemCreate("BookHip",LastTalkedToBy,0,0,0)
SetGlobal("Hippogriff","GLOBAL",1)
~ GOTO 6
  IF ~  Global("Bladesingers","GLOBAL",0)
~ THEN REPLY #14614 /* ~I'd like to read "Lore of the Bladesingers."~ */ DO ~GiveItemCreate("BookBla",LastTalkedToBy,0,0,0)
SetGlobal("Bladesingers","GLOBAL",1)
~ GOTO 6
  IF ~  Global("Mythal","GLOBAL",0)
~ THEN REPLY #14615 /* ~I'd like to read "Mythal Theory."~ */ DO ~GiveItemCreate("BookMyt",LastTalkedToBy,0,0,0)
SetGlobal("Mythal","GLOBAL",1)
~ GOTO 6
  IF ~~ THEN REPLY #14616 /* ~Nothing sounds interesting right now. I'll come back later.~ */ EXIT
END

IF ~~ THEN BEGIN 6 // from: 5.0 5.1 5.2 5.3 5.4 5.5 5.6 5.9 5.10 5.11 5.12
  SAY #8236 /* ~May you learn everything it has to offer. Was there another book you wanted to examine?~ */
  IF ~~ THEN REPLY #8237 /* ~Yes.~ */ GOTO 5
  IF ~~ THEN REPLY #8238 /* ~Not right now. Thank you.~ */ EXIT
END

IF ~~ THEN BEGIN 7 // from:
  SAY #8241 /* ~Very well. May you learn everything they have to offer.~ */
  IF ~~ THEN REPLY #8242 /* ~Thank you.~ */ EXIT
END

IF ~~ THEN BEGIN 8 // from: 5.7
  SAY #14617 /* ~Oddly enough, a visiting elven warrior who sought this book recently accosted me. She took one of my remaining copies of this book as well as the book on the ecology of the unicorn. Her rude and loud demeanor did not surprise me, as she did not bear the emblem of the Seldarine's Hand. Anyways, here is the last copy. Was there another book you wanted to examine?~ */
  IF ~~ THEN REPLY #14618 /* ~Yes.~ */ GOTO 5
  IF ~~ THEN REPLY #14619 /* ~Not right now. Thank you.~ */ EXIT
END

IF ~~ THEN BEGIN 9 // from: 5.8
  SAY #14620 /* ~You're in luck, as this is a very popular book of late. Not long ago, a visiting elven warrior came and took one of my remaining copies of it as well as a copy of Elameth's Compendium. Her rude and loud demeanor did not surprise me, as she did not bear the emblem of the Seldarine's Hand. Anyways, here is the last copy. Was there another book you wanted to examine?~ */
  IF ~~ THEN REPLY #14621 /* ~Yes.~ */ GOTO 5
  IF ~~ THEN REPLY #14622 /* ~Not right now. Thank you.~ */ EXIT
END
