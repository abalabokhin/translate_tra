// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : SARVOLO.DLG
// source   : data/25Dialog.bif
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~SARVOLO~

IF ~Global("TalkedToVolo","LOCALS",0)
InPartySlot(LastTalkedToBy,0)~ THEN BEGIN 0 // from:
  SAY #71469 /* ~Ahhh, I knew you would turn up here eventually. Volothamp Geddarm, I said to myself, rest assured... wherever history is being made, <CHARNAME> and <PRO_HISHER> companions are close at hand.~ */
  IF ~~ THEN REPLY #71470 /* ~Volo? What are you doing here?~ */ DO ~SetGlobal("TalkedToVolo","LOCALS",1)~ GOTO 2
  IF ~~ THEN REPLY #71471 /* ~Who are you? Do I know you?~ */ DO ~SetGlobal("TalkedToVolo","LOCALS",1)~ GOTO 2
  IF ~~ THEN REPLY #71472 /* ~I don't have time for this right now.~ */ DO ~SetGlobal("TalkedToVolo","LOCALS",1)~ GOTO 1
END

IF ~~ THEN BEGIN 1 // from: 0.2 3.0 8.0 9.0 24.2
  SAY #71473 /* ~Of course, I understand completely. I am merely here to record history, not interfere with its progress. I wouldn't dream of slowing down the mighty <CHARNAME> as <PRO_HESHE> shapes the face of Faerûn.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 2 // from: 0.0 0.1
  SAY #71475 /* ~Come, now... surely you know that wherever history is being made I, Volo, will be there to chronicle events. You don't become the most famous historian on Faerûn without finding yourself right in the thick of things!~ */
  IF ~~ THEN GOTO 3
END

IF ~~ THEN BEGIN 3 // from: 2.0
  SAY #71476 /* ~Of course, this time I'm a little closer than I normally like to get. But don't worry about me... I always find a way to get out of these tight situations.~ */
  IF ~~ THEN REPLY #71477 /* ~I don't have time for this right now!~ */ GOTO 1
  IF ~~ THEN REPLY #71478 /* ~What can I do for you, Volo?~ */ GOTO 4
END

IF ~~ THEN BEGIN 4 // from: 3.1
  SAY #71479 /* ~Oh no, <CHARNAME>... the question is: What can I do for you? The answer, of course, is immortalize you and your companions in my historical records.~ */
  IF ~~ THEN GOTO 5
END

IF ~~ THEN BEGIN 5 // from: 4.0 40.0
  SAY #71480 /* ~Here's a little preview of what I've got so far: *ahem* Raised as a child in the cloistered confines of Candlekeep, <CHARNAME> emerged from these humble beginnings to become one of the most powerful mortals to ever set foot upon the face of Toril.~ */
  IF ~~ THEN DO ~SetGlobal("VoloToldPC","LOCALS",1)~ GOTO 6
END

IF ~~ THEN BEGIN 6 // from: 5.0
  SAY #71481 /* ~Saving the city of Baldur's Gate, defeating the mad mage Jon Irenicus, preserving the Tree of Life... such heroic accomplishments are mere footnotes in the epic tale of <CHARNAME>, greatest of the children of Bhaal!~ */
  IF ~~ THEN GOTO 7
END

IF ~~ THEN BEGIN 7 // from: 6.0
  SAY #71482 /* ~*ahem* That's just a small taste of my entry on your exploits. Of course, the ending is not yet complete. And this is still a first draft. But you get the idea. And that's not all...~ */
  IF ~~ THEN GOTO 8
END

IF ~~ THEN BEGIN 8 // from: 7.0
  SAY #71483 /* ~If you care to listen, I can give you a small preview of what I'm going to say about those people who have the glory of adventuring with you.~ */
  IF ~~ THEN REPLY #71484 /* ~Sorry, I don't have time to listen right now.~ */ GOTO 1
  IF ~NumInPartyGT(1)~ THEN REPLY #71485 /* ~Sure, let's hear what you've got.~ */ GOTO 9
  IF ~!NumInPartyGT(1)~ THEN REPLY #71597 /* ~I'm not traveling with anyone, as you can plainly see.~ */ GOTO 21
  IF ~NumInPartyGT(1)~ THEN REPLY #71598 /* ~Why would I want to hear about *them*? Let's hear some more about me.~ */ GOTO 23
END

IF ~~ THEN BEGIN 9 // from: 8.1 10.0 11.0 12.0 13.0 14.0 15.0 16.0 17.0 18.0 19.0 20.0 24.0 25.0 26.0 27.0 28.0 29.0 30.0 33.0 34.0 35.0 36.0 39.0 40.1 48.0 56.0
  SAY #71486 /* ~Which of your companions would you like to hear about now?~ */
  IF ~~ THEN REPLY #71487 /* ~Actually, I don't have time for this right now.~ */ GOTO 1
  IF ~  IfValidForPartyDialogue("neera")
Global("NeeraRomanceActive","GLOBAL",2)
~ THEN REPLY #99983 /* ~Tell me about Neera.~ */ GOTO 53
  IF ~  IfValidForPartyDialogue("neera")
!Global("NeeraRomanceActive","GLOBAL",2)
~ THEN REPLY #99983 /* ~Tell me about Neera.~ */ GOTO 55
  IF ~  IfValidForPartyDialogue("Hexxat")
Global("HexxatRomanceActive","GLOBAL",2)
~ THEN REPLY #99984 /* ~Tell me about Hexxat.~ */ GOTO 51
  IF ~  IfValidForPartyDialogue("Hexxat")
!Global("HexxatRomanceActive","GLOBAL",2)
~ THEN REPLY #99984 /* ~Tell me about Hexxat.~ */ GOTO 52
  IF ~  IfValidForPartyDialogue("Dorn")
Global("DornRomanceActive","GLOBAL",2)
~ THEN REPLY #99986 /* ~Tell me about Dorn.~ */ GOTO 49
  IF ~  IfValidForPartyDialogue("Dorn")
!Global("DornRomanceActive","GLOBAL",2)
~ THEN REPLY #99986 /* ~Tell me about Dorn.~ */ GOTO 50
  IF ~  IfValidForPartyDialogue("wilson")
~ THEN REPLY #102274 /* ~Tell me about Wilson.~ */ GOTO 44
  IF ~  IfValidForPartyDialogue("rasaad")
Global("RasaadRomanceActive","GLOBAL",2)
~ THEN REPLY #99985 /* ~Tell me about Rasaad.~ */ GOTO 42
  IF ~  IfValidForPartyDialogue("rasaad")
!Global("RasaadRomanceActive","GLOBAL",2)
~ THEN REPLY #99985 /* ~Tell me about Rasaad.~ */ GOTO 43
  IF ~InParty("Aerie")
Global("AerieRomanceActive","GLOBAL",2)~ THEN REPLY #71488 /* ~Tell me about Aerie.~ */ GOTO 10
  IF ~InParty("Aerie")
!Global("AerieRomanceActive","GLOBAL",2)~ THEN REPLY #71489 /* ~Tell me about Aerie.~ */ GOTO 11
  IF ~InParty("Anomen")
!Alignment("Anomen",MASK_GOOD)~ THEN REPLY #71491 /* ~Tell me about Anomen.~ */ GOTO 13
  IF ~InParty("Anomen")
Alignment("Anomen",MASK_GOOD)~ THEN REPLY #71492 /* ~Tell me about Anomen.~ */ GOTO 14
  IF ~InParty("Cernd")~ THEN REPLY #71493 /* ~Tell me about Cernd.~ */ GOTO 15
  IF ~InParty("Edwin")~ THEN REPLY #71494 /* ~Tell me about Edwin.~ */ GOTO 16
  IF ~InParty("HaerDalis")~ THEN REPLY #71495 /* ~Tell me about Haer'Dalis.~ */ GOTO 17
  IF ~InParty("Imoen2")~ THEN REPLY #71496 /* ~Tell me about Imoen.~ */ GOTO 18
  IF ~InParty("Jaheira")
Global("JaheiraRomanceActive","GLOBAL",2)~ THEN REPLY #71497 /* ~Tell me about Jaheira.~ */ GOTO 19
  IF ~InParty("Jaheira")
!Global("JaheiraRomanceActive","GLOBAL",2)
~ THEN REPLY #71498 /* ~Tell me about Jaheira.~ */ GOTO 20
  IF ~InParty("Jan")~ THEN REPLY #71499 /* ~Tell me about Jan.~ */ GOTO 25
  IF ~InParty("Keldorn")~ THEN REPLY #71500 /* ~Tell me about Keldorn.~ */ GOTO 26
  IF ~InParty("Korgan")~ THEN REPLY #71501 /* ~Tell me about Korgan.~ */ GOTO 27
  IF ~InParty("Mazzy")~ THEN REPLY #71502 /* ~Tell me about Mazzy.~ */ GOTO 28
  IF ~InParty("Minsc")~ THEN REPLY #71503 /* ~Tell me about Minsc.~ */ GOTO 29
  IF ~InParty("Nalia")~ THEN REPLY #71504 /* ~Tell me about Nalia.~ */ GOTO 30
  IF ~InPartyAllowDead("Sarevok")~ THEN REPLY #71505 /* ~Tell me about Sarevok.~ */ GOTO 31
  IF ~InParty("Valygar")~ THEN REPLY #71506 /* ~Tell me about Valygar.~ */ GOTO 34
  IF ~InParty("Viconia")
Global("ViconiaRomanceActive","GLOBAL",2)~ THEN REPLY #71507 /* ~Tell me about Viconia.~ */ GOTO 35
  IF ~InParty("Viconia")
!Global("ViconiaRomanceActive","GLOBAL",2)~ THEN REPLY #71508 /* ~Tell me about Viconia.~ */ GOTO 36
  IF ~~ THEN REPLY #71620 /* ~All right, I think I've heard enough.~ */ GOTO 37
END

IF ~~ THEN BEGIN 10 // from: 9.10
  SAY #71509 /* ~Few beings have ever been as powerful in both the priestly and wizardly forms of magic as the young girl from the circus. And though she lost her wings, Aerie found something even more valuable... the love of <CHARNAME>.~ */
  IF ~!IsValidForPartyDialogue("Aerie")~ THEN GOTO 9
  IF ~IsValidForPartyDialogue("Aerie")~ THEN EXTERN ~AERIE25J~ 33
END

IF ~~ THEN BEGIN 11 // from: 9.11
  SAY #71510 /* ~Those who knew Aerie as the frightened little girl in the circus would be amazed at her transformation. Few beings in the history of the realms have become as powerful in both priestly and wizardly magics as this innocent elf.~ */
  IF ~!IsValidForPartyDialogue("Aerie")~ THEN GOTO 9
  IF ~IsValidForPartyDialogue("Aerie")~ THEN EXTERN ~AERIE25J~ 33
END

IF ~~ THEN BEGIN 12 // from: 13.1 14.1
  SAY #71511 /* ~As a young man, the Delryn heir desired nothing more than to join the Order of the Radiant Heart. But then he discovered the <PRO_RACE> <CHARNAME>... and learned there are some things he cares about even more than his lifelong dream.~ */
  IF ~!IsValidForPartyDialogue("Anomen")~ THEN GOTO 9
  IF ~IsValidForPartyDialogue("Anomen")~ THEN EXTERN ~ANOME25J~ 34
END

IF ~~ THEN BEGIN 13 // from: 9.12
  SAY #71512 /* ~Combining the might of a fierce warrior with the compassion of a true priest of Helm, Anomen Delryn's fame and accomplishments have brought honor and glory to his family name.~ */
  IF ~!Global("AnomenRomanceActive","GLOBAL",2)
!IsValidForPartyDialogue("Anomen")~ THEN GOTO 9
  IF ~Global("AnomenRomanceActive","GLOBAL",2)~ THEN GOTO 12
  IF ~!Global("AnomenRomanceActive","GLOBAL",2)
IsValidForPartyDialogue("Anomen")~ THEN EXTERN ~ANOME25J~ 34
END

IF ~~ THEN BEGIN 14 // from: 9.13
  SAY #71513 /* ~As one of Helm's most powerful servants on the mortal planes, Anomen Delryn's legendary bravery, his skill in battle, and his devotion to his god are both a scourge to evil and an inspiration to his brethren within the Order of the Radiant Heart.~ */
  IF ~!IsValidForPartyDialogue("Anomen")
!Global("AnomenRomanceActive","GLOBAL",2)~ THEN GOTO 9
  IF ~Global("AnomenRomanceActive","GLOBAL",2)~ THEN GOTO 12
  IF ~IsValidForPartyDialogue("Anomen")
!Global("AnomenRomanceActive","GLOBAL",2)~ THEN EXTERN ~ANOME25J~ 34
END

IF ~~ THEN BEGIN 15 // from: 9.14
  SAY #71514 /* ~Cernd is truly the most powerful druid still to walk the Material Plane. Few defenders of the balance have been such stalwart guardians of the natural order.~ */
  IF ~!IsValidForPartyDialog("Cernd")~ THEN GOTO 9
  IF ~IsValidForPartyDialog("Cernd")~ THEN EXTERN ~CERND25J~ 8
END

IF ~~ THEN BEGIN 16 // from: 9.15
  SAY #71515 /* ~Edwin Odesseiron, arcane master of the darkest necromancy... the Thayan wizard's very name strikes fear into the hearts of most mortals.~ */
  IF ~!IsValidForPartyDialog("Edwin")~ THEN GOTO 9
  IF ~IsValidForPartyDialog("Edwin")~ THEN EXTERN ~EDWIN25J~ 10
END

IF ~~ THEN BEGIN 17 // from: 9.16
  SAY #71516 /* ~There are few who can match the arts of Haer'Dalis, whether he be twirling blades in combat, unleashing powerful magic on his foes, or invoking the spirit of a legendary hero on stage.~ */
  IF ~!IsValidForPartyDialog("HaerDalis")~ THEN GOTO 9
  IF ~IsValidForPartyDialog("HaerDalis")~ THEN EXTERN ~HAERD25J~ 15
END

IF ~~ THEN BEGIN 18 // from: 9.17
  SAY #71517 /* ~From an anonymous childhood in the monastery at Candlekeep, Imoen stepped forth, a young woman with the blood of an immortal in her veins and the power of an archmage at her command.~ */
  IF ~!IsValidForPartyDialogue("Imoen2")~ THEN GOTO 9
  IF ~IsValidForPartyDialogue("Imoen2")~ THEN EXTERN ~IMOEN25J~ 32
END

IF ~~ THEN BEGIN 19 // from: 9.18
  SAY #71518 /* ~As devoted to her lover <CHARNAME> as she is to nature and the balance, the half-elf Jaheira will long be remembered as one of the greatest Harpers who has ever served the cause.~ */
  IF ~!IsValidForPartyDialog("Jaheira")~ THEN GOTO 9
  IF ~IsValidForPartyDialog("Jaheira")~ THEN EXTERN ~JAHEI25J~ 39
END

IF ~~ THEN BEGIN 20 // from: 9.19
  SAY #71519 /* ~Jaheira combines the talents of her warrior training and her druid beliefs, making her one of the most powerful guardians of the balance to ever walk the world.~ */
  IF ~!IsValidForPartyDialogue("Jaheira")~ THEN GOTO 9
  IF ~IsValidForPartyDialogue("Jaheira")~ THEN EXTERN ~JAHEI25J~ 39
END

IF ~~ THEN BEGIN 21 // from: 8.2 24.1
  SAY #71599 /* ~Well, yes, I do see that... I just couldn't believe it, I'm ashamed to say. To accomplish all that you have, and to do it *alone*. Tch. Quite an accomplishment, <CHARNAME>.~ */
  IF ~~ THEN GOTO 22
END

IF ~~ THEN BEGIN 22 // from: 21.0
  SAY #71600 /* ~I suppose I'll have to do quite a bit more research to paint a clearer picture of you for those who haven't had the pleasure to make your acquaintance. But, please... don't let me keep you.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 23 // from: 8.3
  SAY #71601 /* ~I'm almost embarrassed to admit this, <CHARNAME>, but I, ah, haven't actually gotten much farther than that. My research is one of the reasons I've taken this risk. You're history is, ah, quite fascinating.~ */
  IF ~~ THEN GOTO 24
END

IF ~~ THEN BEGIN 24 // from: 23.0
  SAY #71602 /* ~I'm sure I'll get it all down on paper soon. Why, your exploits in Athkatla alone are enough to fill an entire journal! At the moment, I was simply working on gaining some insight on you by detailing the lives of your companions.~ */
  IF ~NumInPartyGT(1)~ THEN REPLY #71603 /* ~Well, let's hear what you've written about them, then.~ */ GOTO 9
  IF ~!NumInPartyGT(1)~ THEN REPLY #71604 /* ~But I'm traveling alone, as you can plainly see.~ */ GOTO 21
  IF ~~ THEN REPLY #71605 /* ~I haven't time for any of this.~ */ GOTO 1
END

IF ~~ THEN BEGIN 25 // from: 9.20
  SAY #71606 /* ~Combining the stealth and guile of a master thief with the power of a great illusionist, Jan Jansen is not one to lightly dismiss. In an already infamous gnomish family, word of Jan's exploits have spread across the breadth of Faerûn and will likely grow into the greatest Jansen legends of the future.~ */
  IF ~!IsValidForPartyDialog("Jan")~ THEN GOTO 9
  IF ~IsValidForPartyDialog("Jan")~ THEN EXTERN ~JAN25J~ 18
END

IF ~~ THEN BEGIN 26 // from: 9.21
  SAY #71607 /* ~The most powerful and revered member of the Order of the Radiant Heart to walk Faerûn, Keldorn is a veteran warrior whose deeds for the good of all men shall be remembered long after he is passed. No one man could serve Torm with greater dedication... I understand a statue is already being erected in his honor in Athkatla.~ */
  IF ~!IsValidForPartyDialog("Keldorn")~ THEN GOTO 9
  IF ~IsValidForPartyDialog("Keldorn")~ THEN EXTERN ~KELDO25J~ 13
END

IF ~~ THEN BEGIN 27 // from: 9.22
  SAY #71608 /* ~Out of all the great warriors to come from the ranks of the dwarves, Korgan is one whose name and terrible deeds are already achieving legendary status. Pray that your path does not cross the gruff battlerager's, for never has a more efficient killer walked the planes.~ */
  IF ~!IsValidForPartyDialog("Korgan")~ THEN GOTO 9
  IF ~IsValidForPartyDialog("Korgan")~ THEN EXTERN ~KORGA25J~ 13
END

IF ~~ THEN BEGIN 28 // from: 9.23
  SAY #71609 /* ~Never has a member of the halfling race stood taller and prouder than the most valiant of Arvoreen's faithful warriors. The stalwart Mazzy Fentan has earned a legendary amount of fame serving the cause of good. If ever there was to be a paladin beyond the ranks of humanity, no warrior could be purer of heart.~ */
  IF ~!IsValidForPartyDialog("Mazzy")~ THEN GOTO 9
  IF ~IsValidForPartyDialog("Mazzy")~ THEN EXTERN ~MAZZY25J~ 9
END

IF ~~ THEN BEGIN 29 // from: 9.24
  SAY #71610 /* ~With a thundering bellow and a mighty sword, Minsc and his faithful hamster companion Boo have worked their way into the lexicon of the Faerûnian vocabulary as true heroes. Evil beware!~ */
  IF ~!IsValidForPartyDialog("Minsc")~ THEN GOTO 9
  IF ~IsValidForPartyDialog("Minsc")~ THEN EXTERN ~MINSC25J~ 9
END

IF ~~ THEN BEGIN 30 // from: 9.25
  SAY #71611 /* ~Nalia has grown from the roguish young daughter of the de'Arnise duke, barely trained in the magical arts, to one of the most fearsome mages to grace the land. Lady Nalia challenges the likes of Elminster and Alustriel for both power and a desire to do good.~ */
  IF ~!IsValidForPartyDialog("Nalia")~ THEN GOTO 9
  IF ~IsValidForPartyDialog("Nalia")~ THEN EXTERN ~NALIA25J~ 12
END

IF ~~ THEN BEGIN 31 // from: 9.26
  SAY #71612 /* ~Err... Sarevok? You mean *the* Sarevok? He's with you?~ */
  IF ~!Dead("Sarevok")~ THEN REPLY #71613 /* ~Sure he is. He's right there.~ */ GOTO 32
  IF ~Dead("Sarevok")~ THEN REPLY #71614 /* ~Well, not at the moment. But he *is* traveling with me.~ */ GOTO 32
END

IF ~~ THEN BEGIN 32 // from: 31.0 31.1
  SAY #71615 /* ~Amazing! I had heard that a warrior of masterful skill was sighted traveling with you, <CHARNAME>, but even I could not guess at such a convolution! Imagine! The very man who once tried to kill you now fights by your side!~ */
  IF ~~ THEN GOTO 33
END

IF ~~ THEN BEGIN 33 // from: 32.0
  SAY #71616 /* ~I shall have to write that down now, so I don't forget. What a fantastic tale this will make!~ */
  IF ~!IsValidForPartyDialog("Sarevok")~ THEN GOTO 9
  IF ~IsValidForPartyDialog("Sarevok")~ THEN EXTERN ~SAREV25J~ 13
END

IF ~~ THEN BEGIN 34 // from: 9.27
  SAY #71617 /* ~The last member of Amn's infamous Corthala family has made an even greater impression than his necromantic ancestor... the grim Valygar's prowess as a ranger the likes of which have only been told in the oldest of legends cannot be denied. Single-handedly, the ranger may turn what was considered a cursed bloodline into one of the most respected names in Amn.~ */
  IF ~!IsValidForPartyDialog("Valygar")~ THEN GOTO 9
  IF ~IsValidForPartyDialog("Valygar")~ THEN EXTERN ~VALYG25J~ 19
END

IF ~~ THEN BEGIN 35 // from: 9.28
  SAY #71618 /* ~The dark love of <CHARNAME> and a fierce servant of Shar, Viconia has achieved the sort of immortal fame enjoyed by only one other drow in Faerûn. Deadly, fierce, and devoted to her infamous lover, Viconia's name will forever be spoken in hushed tones and remembered as the mightiest force of Shar's shadowy faithful.~ */
  IF ~!IsValidForPartyDialog("Viconia")~ THEN GOTO 9
  IF ~IsValidForPartyDialog("Viconia")~ THEN EXTERN ~VICON25J~ 33
END

IF ~~ THEN BEGIN 36 // from: 9.29
  SAY #71619 /* ~The fierce and deadly servant of Shar has achieved the sort of immortal fame enjoyed by only one other drow in Faerûn, and while Drizzt Do'Urden is a hero of the first magnitude, Viconia's name will forever be uttered with hushed respect... none of Shar's faithful has ever been more feared.~ */
  IF ~!IsValidForPartyDialog("Viconia")~ THEN GOTO 9
  IF ~IsValidForPartyDialog("Viconia")~ THEN EXTERN ~VICON25J~ 33
END

IF ~~ THEN BEGIN 37 // from: 9.30 40.2
  SAY #71621 /* ~Thank you, <CHARNAME>... I can't begin to tell you how pleased I am to meet you while you are in the middle of an adventure that will change the shape of the realms! Truly, I only hope I can do your tale justice.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 38 // from:
  SAY #71629 /* ~Tawdry? My dear Miss Jaheira... I have never once been the slightest bit tawdry with my lies, I assure you.~ */
  IF ~~ THEN EXTERN ~JAHEI25J~ 40
END

IF ~~ THEN BEGIN 39 // from:
  SAY #71631 /* ~Believe me, my dear... in the case of <CHARNAME> here, exaggeration is not exactly a requirement for an exciting tale. It will be all I can do to convince my readers that I tell the truth, I would wager.~ */
  IF ~~ THEN GOTO 9
END

IF ~Global("TalkedToVolo","LOCALS",1)
InPartySlot(LastTalkedToBy,0)~ THEN BEGIN 40 // from:
  SAY #71753 /* ~Greetings again, <CHARNAME>. I've still got a few more chapters on your book to finish before I leave this town for good. Always getting out at the last minute, you know.~ */
  IF ~Global("VoloToldPC","LOCALS",0)~ THEN REPLY #71754 /* ~You're writing a book about me? What does it say?~ */ GOTO 5
  IF ~Global("VoloToldPC","LOCALS",1)
NumInPartyGT(1)~ THEN REPLY #71755 /* ~I'd like to hear what you've written about my companions.~ */ GOTO 9
  IF ~~ THEN REPLY #71756 /* ~I'll leave you to do your thing, then.~ */ GOTO 37
END

IF ~!InPartySlot(LastTalkedToBy,0)~ THEN BEGIN 41 // from:
  SAY #71976 /* ~Greetings to you, <GABBER>. I trust your adventures with <CHARNAME> are going well?~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 42 // from: 9.8
  SAY #98359 /* ~Though <CHARNAME> continues to stand stoically at his side, Rasaad has only one true lover, and that is vengeance. The sacrifices he will make to avenge his brother will be the stuff of legend.~ */
  IF ~~ THEN EXTERN ~RASAA25J~ 74
END

IF ~~ THEN BEGIN 43 // from: 9.9
  SAY #98360 /* ~With the desire for revenge his only company, the monk Rasaad finds himself without a guiding light. Avenging Gamaz will leave him bereft, forever alone in a darkness that will consume his very soul.~ */
  IF ~~ THEN EXTERN ~RASAA25J~ 75
END

IF ~~ THEN BEGIN 44 // from: 9.7
  SAY #102275 /* ~I hope you are joking.~ */
  IF ~~ THEN EXTERN ~WILSONJ~ 4
END

IF ~~ THEN BEGIN 45 // from:
  SAY #102277 /* ~Very well! There's no need for claws.~ */
  IF ~~ THEN GOTO 46
END

IF ~~ THEN BEGIN 46 // from: 45.0
  SAY #102278 /* ~And who more worthy of being written about than <CHARNAME>'s favorite companion, Wilson the bear? From humble beginnings, Wilson has become a force for good across the land, inspiring and uplifting the hearts of all who behold his matted glory. If any from <CHARNAME>'s troupe are destined for fame and success, it is Wilson.~ */
  IF ~~ THEN GOTO 47
END

IF ~~ THEN BEGIN 47 // from: 46.0
  SAY #102279 /* ~Happy?~ */
  IF ~~ THEN EXTERN ~WILSONJ~ 5
END

IF ~~ THEN BEGIN 48 // from:
  SAY #102281 /* ~I am delighted to hear it.~ */
  IF ~~ THEN GOTO 9
END

IF ~~ THEN BEGIN 49 // from: 9.5
  SAY #98516 /* ~Dorn Il-Khan and <CHARNAME> is surely a match made in the darkest of the Nine Hells. The Butcher of Barrow and the Scourge of the Sword Coast will continue to cut a bloody swath through all who stand against them—and several with the ill fortune to just stand in their general vicinity. A dark fate awaits them, but they have no fear of the darkness—indeed, they've made a habit of embracing it. ~ */
  IF ~~ THEN EXTERN ~DORN25J~ 55
END

IF ~~ THEN BEGIN 50 // from: 9.6
  SAY #98519 /* ~The Butcher of Barrow's tale will be told long after Dorn Il-Khan's death. His life was spent cutting down all who stand against him—and several with the ill fortune to just stand in his general vicinity. A dark fate awaits him, but he has no fear of the darkness—indeed, he's made a habit of embracing it.~ */
  IF ~~ THEN EXTERN ~DORN25J~ 56
END

IF ~~ THEN BEGIN 51 // from: 9.3
  SAY #98235 /* ~Perhaps, after she rescued Hexxat from a vampire's tomb, it was inevitable that <CHARNAME> and the vampire would become more than allies or friends. Together, they travel the world, a life in shadows brightened by the other's presence. Their adventures will continue for a long time to come.~ */
  IF ~~ THEN EXTERN ~HEXXA25J~ 20
END

IF ~~ THEN BEGIN 52 // from: 9.4
  SAY #98237 /* ~Rescued from a vampire's tomb by <CHARNAME>, Hexxat takes full advantage of her newfound freedom. She explores the world from end to end, finding danger and adventure wherever she goes.~ */
  IF ~~ THEN EXTERN ~HEXXA25J~ 21
END

IF ~~ THEN BEGIN 53 // from: 9.1
  SAY #98428 /* ~As wild as her own magic, the half-elf Neera's relationship with <CHARNAME> cannot help but be a stormy one—though ultimately it will prove satisfying for both them and my readers.~ */
  IF ~~ THEN EXTERN ~NEERA25J~ 102
END

IF ~~ THEN BEGIN 54 // from:
  SAY #98429 /* ~The story doesn't end there, though. You and <CHARNAME> have many enemies and many adventures ahead of you.~ */
  IF ~~ THEN EXTERN ~NEERA25J~ 103
END

IF ~~ THEN BEGIN 55 // from: 9.2
  SAY #98430 /* ~With a spirit as wild as her own magic, the half-elf Neera strikes out on her own. Her troubles with the Red Wizards of Thay have barely even begun.~ */
  IF ~~ THEN EXTERN ~NEERA25J~ 104
END

IF ~~ THEN BEGIN 56 // from:
  SAY #98431 /* ~Wizards have a long memory, my dear. They'll not forget you soon.~ */
  IF ~~ THEN GOTO 9
END
