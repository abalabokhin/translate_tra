// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : OHRALOR2.DLG
// source   : data/Rasaad.bif
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~OHRALOR2~

IF ~  GlobalLT("OHR_FINALE","GLOBAL",9)
IfValidForPartyDialogue("RASAAD")
~ THEN BEGIN 0 // from:
  SAY #83044 /* ~What is this voice I hear? Who are you, stranger?~ */
  IF ~~ THEN EXTERN ~RASAA25J~ 117
  IF ~  IfValidForPartyDialogue("RASAAD")
~ THEN EXTERN ~RASAA25J~ 117
END

IF ~~ THEN BEGIN 1 // from: 4.3 7.3 9.0 10.3 14.3 15.3 16.3
  SAY #83050 /* ~Yxtrazzal! Spin the Wheel of Obliteration! Let darkness reign!~ */
  IF ~~ THEN DO ~ActionOverride("OHRSHG01",Enemy())
ActionOverride("OHRSHCRU",Enemy())
ActionOverride("OHRSHSOR",Enemy())
ActionOverride("OHRSHG01",Shout(16))
SetGlobal("OHR_FINALE","GLOBAL",9)
~ EXIT
END

IF ~~ THEN BEGIN 2 // from:
  SAY #83051 /* ~Rasaad, is it? The name seems... familiar. ~ */
  IF ~~ THEN EXTERN ~RASAA25J~ 118
END

IF ~~ THEN BEGIN 3 // from:
  SAY #83053 /* ~I've killed many men's brothers. Could you be more specific?~ */
  IF ~~ THEN EXTERN ~RASAA25J~ 119
END

IF ~~ THEN BEGIN 4 // from:
  SAY #83055 /* ~You hurt my feelings, <CHARNAME>. Oh yes, I know who you are, you and Rasaad both. Meddlers, trying to play a game you have no hope of winning.~ */
  IF ~~ THEN REPLY #83056 /* ~A game, Alorgoth? Is that what you think this is?~ */ GOTO 6
  IF ~~ THEN REPLY #83057 /* ~Your mouth says one thing, Alorgoth, our presence here another altogether.~ */ GOTO 5
  IF ~  !Dead("OHRSHG01")
~ THEN REPLY #83058 /* ~Hope is a refuge for the weak, Alorgoth. My victory is assured.~ */ EXTERN ~OHRSHG01~ 0
  IF ~  Dead("OHRSHG01")
~ THEN REPLY #83058 /* ~Hope is a refuge for the weak, Alorgoth. My victory is assured.~ */ GOTO 1
END

IF ~~ THEN BEGIN 5 // from: 4.1
  SAY #83059 /* ~I'm GLAD you're here, <CHARNAME>. You and especially Rasaad. It amuses me to know he bears witness to the full scope of his utter failure.~ */
  IF ~~ THEN GOTO 8
END

IF ~~ THEN BEGIN 6 // from: 4.0
  SAY #83060 /* ~Yes, of course, a grand game of light and darkness, and the murky space between both. A murk you've come to know well, eh, Rasaad?~ */
  IF ~~ THEN EXTERN ~RASAA25J~ 120
END

IF ~~ THEN BEGIN 7 // from:
  SAY #83062 /* ~Hah! You would damn me, you who so eagerly damned himself?~ */
  IF ~~ THEN REPLY #83063 /* ~Don't listen to him, Rasaad. It's not true.~ */ GOTO 8
  IF ~~ THEN REPLY #83064 /* ~Damnation is for those who can sink lower than they are. I don't think you qualify.~ */ GOTO 8
  IF ~  !Dead("OHRSHG01")
~ THEN REPLY #83065 /* ~I don't want to damn you, Alorgoth. I'll settle for killing you.~ */ EXTERN ~OHRSHG01~ 0
  IF ~  Dead("OHRSHG01")
~ THEN REPLY #83065 /* ~I don't want to damn you, Alorgoth. I'll settle for killing you.~ */ GOTO 1
END

IF ~~ THEN BEGIN 8 // from: 5.0 7.0 7.1
  SAY #83068 /* ~The Twofold Heresy was just too attractive to resist, wasn't it, Rasaad? One whiff of the Trust and you willingly forsook your precious Sun Soul philosophy.~ */
  IF ~  Global("OHR_TFT_OUTCOME","GLOBAL",0)
~ THEN REPLY #83069 /* ~Your Twofold Trust was built on lies. It must have driven you mad, seeing Rasaad turn it towards a higher purpose.~ */ GOTO 14
  IF ~~ THEN REPLY #83070 /* ~Whatever his deeds, Rasaad's heart was ever with Selûne.~ */ GOTO 10
  IF ~~ THEN REPLY #83071 /* ~Enough! I'd sooner die than listen to your insane rambling.~ */ GOTO 9
END

IF ~~ THEN BEGIN 9 // from: 8.2
  SAY #83072 /* ~If that's your wish. Kill them. Kill them all!~ */
  IF ~~ THEN GOTO 1
  IF ~  !Dead("OHRSHG01")
~ THEN EXTERN ~OHRSHG01~ 0
END

IF ~~ THEN BEGIN 10 // from: 8.1
  SAY #83073 /* ~A hypocrite's rationalization. A man is defined by deeds, not desire.~ */
  IF ~~ THEN REPLY #83074 /* ~Oh? Then how do you defend your own part in the creation of the Twofold Trust?~ */ GOTO 11
  IF ~~ THEN REPLY #83075 /* ~Then you are the definition of a villain.~ */ GOTO 12
  IF ~  !Dead("OHRSHG01")
~ THEN REPLY #83076 /* ~Then let your death define us!~ */ EXTERN ~OHRSHG01~ 0
  IF ~  Dead("OHRSHG01")
~ THEN REPLY #83076 /* ~Then let your death define us!~ */ GOTO 1
END

IF ~~ THEN BEGIN 11 // from: 10.0
  SAY #83077 /* ~The Twofold Trust was a ruse, nothing more.~ */
  IF ~~ THEN GOTO 15
END

IF ~~ THEN BEGIN 12 // from: 10.1
  SAY #83078 /* ~A villain? Not at all. I am but a loyal servant to my goddess.~ */
  IF ~~ THEN GOTO 15
END

IF ~~ THEN BEGIN 13 // from: 14.1 15.1
  SAY #83079 /* ~You deceive yourself, <CHARNAME>. But Rasaad knows I speak the truth. Don't you, Rasaad?~ */
  IF ~~ THEN EXTERN ~RASAA25J~ 121
END

IF ~~ THEN BEGIN 14 // from: 8.0
  SAY #83081 /* ~Your work with the Trust may have redeemed your fallen Selûnite brethren, Rasaad, but it had served my purpose long before that.~ */
  IF ~~ THEN REPLY #83082 /* ~What purpose? Why would you weaken the Dark Moon by luring Shar's servants to the Trust?~ */ GOTO 15
  IF ~~ THEN REPLY #83083 /* ~An easy claim to make—and a hollow one.~ */ GOTO 13
  IF ~  !Dead("OHRSHG01")
~ THEN REPLY #83084 /* ~I care nothing for your purpose—just your death.~ */ EXTERN ~OHRSHG01~ 0
  IF ~  Dead("OHRSHG01")
~ THEN REPLY #83084 /* ~I care nothing for your purpose—just your death.~ */ GOTO 1
END

IF ~~ THEN BEGIN 15 // from: 11.0 12.0 14.0
  SAY #83085 /* ~The heresy holds no appeal to those who are true to Shar. It was those traitors who could be turned to the Twofold that weakened our order. Ridding Shar's house of the disloyal was reason enough to concoct the Trust. But eliminating them and destabilizing the Sun Soul order were just happy accidents. The Twofold Heresy was but a means to my final end.~ */
  IF ~~ THEN REPLY #83086 /* ~What end is that, monster?~ */ GOTO 16
  IF ~~ THEN REPLY #83087 /* ~Your death will be no accident, Alorgoth. But it'll make me very happy indeed.~ */ GOTO 13
  IF ~  !Dead("OHRSHG01")
~ THEN REPLY #83088 /* ~Your final end is upon you now!~ */ EXTERN ~OHRSHG01~ 0
  IF ~  Dead("OHRSHG01")
~ THEN REPLY #83088 /* ~Your final end is upon you now!~ */ GOTO 1
END

IF ~~ THEN BEGIN 16 // from: 15.0
  SAY #83089 /* ~Look around you, <PRO_RACE>. The flower of my labors blossoms soon. The portal between planes is about to open! And when it does, an endless army of shadow creatures will emerge. This world will soon know the power and the glory that is Shar!~ */
  IF ~~ THEN REPLY #83090 /* ~That will never happen.~ */ GOTO 17
  IF ~~ THEN REPLY #83091 /* ~Hey, Rasaad, shouldn't you have killed this guy a couple minutes ago?~ */ EXTERN ~RASAA25J~ 122
  IF ~  !Dead("OHRSHG01")
~ THEN REPLY #83092 /* ~You will soon know my power, Alorgoth. And it will be glorious.~ */ EXTERN ~OHRSHG01~ 0
  IF ~  Dead("OHRSHG01")
~ THEN REPLY #83092 /* ~You will soon know my power, Alorgoth. And it will be glorious.~ */ GOTO 1
END

IF ~~ THEN BEGIN 17 // from: 16.0
  SAY #83094 /* ~You cannot stop it, <CHARNAME>. The process is already begun. Yxtrazzal, spin the Wheel of Obliteration! Let darkness reign!~ */
  IF ~~ THEN DO ~ActionOverride("OHRSHG01",Enemy())
ActionOverride("OHRSHCRU",Enemy())
ActionOverride("OHRSHSOR",Enemy())
ActionOverride("OHRSHG01",Shout(16))
SetGlobal("OHR_FINALE","GLOBAL",9)
~ EXIT
END

IF ~  GlobalLT("OHR_FINALE","GLOBAL",9)
!IfValidForPartyDialogue("RASAAD")
~ THEN BEGIN 18 // from:
  SAY #83107 /* ~Welcome, <CHARNAME>, welcome. You've come a long way. I'm glad you're here.~ */
  IF ~~ THEN REPLY #83108 /* ~I'm glad you're here, Alorgoth. It'll make it easier to finish this.~ */ GOTO 22
  IF ~~ THEN REPLY #83109 /* ~You know me?~ */ GOTO 19
  IF ~  !Dead("OHRSHG01")
~ THEN REPLY #83110 /* ~That won't last.~ */ EXTERN ~OHRSHG01~ 1
  IF ~  Dead("OHRSHG01")
~ THEN REPLY #83110 /* ~That won't last.~ */ GOTO 21
END

IF ~~ THEN BEGIN 19 // from: 18.1
  SAY #83111 /* ~Oh yes, I know who you are. A meddler, trying to play a game you have no hope of winning.~ */
  IF ~~ THEN REPLY #83112 /* ~A game, Alorgoth? Is that what you think this is?~ */ GOTO 20
  IF ~~ THEN REPLY #83113 /* ~Your mouth says one thing, Alorgoth, my presence here another altogether.~ */ GOTO 22
  IF ~  !Dead("OHRSHG01")
~ THEN REPLY #83114 /* ~Hope is a refuge for the weak, Alorgoth. My victory is assured.~ */ EXTERN ~OHRSHG01~ 1
  IF ~  Dead("OHRSHG01")
~ THEN REPLY #83114 /* ~Hope is a refuge for the weak, Alorgoth. My victory is assured.~ */ GOTO 21
END

IF ~~ THEN BEGIN 20 // from: 19.0
  SAY #83115 /* ~Yes, of course, a grand game of light and darkness, and the murky spaces between them.~ */
  IF ~~ THEN GOTO 22
END

IF ~~ THEN BEGIN 21 // from: 18.3 19.3 22.2 22.4
  SAY #83050 /* ~Yxtrazzal! Spin the Wheel of Obliteration! Let darkness reign!~ */
  IF ~~ THEN DO ~AddJournalEntry(93981,QUEST)
ActionOverride("OHRSHG01",Enemy())
ActionOverride("OHRSHCRU",Enemy())
ActionOverride("OHRSHSOR",Enemy())
ActionOverride("OHRSHG01",Shout(16))
SetGlobal("OHR_FINALE","GLOBAL",9)
~ EXIT
END

IF ~~ THEN BEGIN 22 // from: 18.0 19.1 20.0
  SAY #83118 /* ~Look around you, <PRO_RACE>. The flower of my labors blossoms soon. The portal between planes is about to open! And when it does, an endless army of shadow creatures will emerge. This world will soon know the power and the glory that is Shar!~ */
  IF ~~ THEN REPLY #83119 /* ~That will never happen.~ */ GOTO 23
  IF ~  !Dead("OHRSHG01")
~ THEN REPLY #83120 /* ~You really want to waste your final breaths on boot-kissing? Your call, scum.~ */ EXTERN ~OHRSHG01~ 1
  IF ~  Dead("OHRSHG01")
~ THEN REPLY #83120 /* ~You really want to waste your final breaths on boot-kissing? Your call, scum.~ */ GOTO 21
  IF ~  !Dead("OHRSHG01")
~ THEN REPLY #83121 /* ~You will soon know my power, Alorgoth. And it will be glorious.~ */ EXTERN ~OHRSHG01~ 1
  IF ~  Dead("OHRSHG01")
~ THEN REPLY #83121 /* ~You will soon know my power, Alorgoth. And it will be glorious.~ */ GOTO 21
END

IF ~~ THEN BEGIN 23 // from: 22.0
  SAY #83122 /* ~You cannot stop it, <CHARNAME>. The process is already begun. Yxtrazzal, spin the Wheel of Obliteration! Let darkness reign!~ */
  IF ~~ THEN DO ~AddJournalEntry(93981,QUEST)
ActionOverride("OHRSHG01",Enemy())
ActionOverride("OHRSHCRU",Enemy())
ActionOverride("OHRSHSOR",Enemy())
ActionOverride("OHRSHG01",Shout(16))
SetGlobal("OHR_FINALE","GLOBAL",9)
~ EXIT
END

IF ~  AreaCheck("OH4230")
IfValidForPartyDialogue("rasaad")
Global("OHR_FINALE","GLOBAL",15)
~ THEN BEGIN 24 // from:
  SAY #83124 /* ~You follow me to the Plane of Shadows? Your bravery is matched only by your stupidity—or your madness.~ */
  IF ~~ THEN REPLY #83125 /* ~And your evil is without parallel!~ */ EXTERN ~RASAA25J~ 129
  IF ~~ THEN REPLY #83126 /* ~True, but you must admit I AM pretty brave.~ */ EXTERN ~RASAA25J~ 129
  IF ~~ THEN REPLY #83127 /* ~You stand in a world of darkness and call me mad?~ */ EXTERN ~RASAA25J~ 130
END

IF ~  AreaCheck("OH4230")
!IfValidForPartyDialogue("rasaad")
Global("OHR_FINALE","GLOBAL",15)
~ THEN BEGIN 25 // from:
  SAY #83124 /* ~You follow me to the Plane of Shadows? Your bravery is matched only by your stupidity—or your madness.~ */
  IF ~~ THEN REPLY #83125 /* ~And your evil is without parallel!~ */ GOTO 26
  IF ~~ THEN REPLY #83126 /* ~True, but you must admit I AM pretty brave.~ */ GOTO 26
  IF ~~ THEN REPLY #83127 /* ~You stand in a world of darkness and call me mad?~ */ GOTO 26
END

IF ~~ THEN BEGIN 26 // from: 25.0 25.1 25.2
  SAY #83130 /* ~Yxtrazzal, you must be uncomfortable in that skin. Cast it off. Let our friend understand the true nature of what <PRO_HESHE> faces here. And activate the Wheel of Obliteration once again; let us seal the gate temporarily. There is no escape from this trap.~ */
  IF ~~ THEN DO ~SetGlobal("OHR_FINALE","GLOBAL",16)
~ EXTERN ~OHRYXTRA~ 0
END

IF ~  AreaCheck("OH4230")
Global("OHR_HAS_WHEEL","OH4230",1)
~ THEN BEGIN 27 // from:
  SAY #83174 /* ~No! Stay away from the Wheel!~ */
  IF ~~ THEN REPLY #83175 /* ~It's my wheel now, villain!~ */ GOTO 28
  IF ~~ THEN REPLY #83176 /* ~Well, if you insist... then I REALLY want to see what the wheel can do.~ */ GOTO 28
  IF ~~ THEN REPLY #83177 /* ~Make us, if you think you can.~ */ GOTO 28
END

IF ~~ THEN BEGIN 28 // from: 27.0 27.1 27.2
  SAY #83178 /* ~Kill <PRO_HIMHER>! Kill <PRO_HIMHER> now!~ */
  IF ~~ THEN DO ~CreateCreature("OHRSHAD1",[-1.-1],S)
SetGlobal("OHR_HAS_WHEEL","OH4230",2)
SetGlobalTimer("OHR_TIMER_ALORFIGHT","OH4230",10)
~ EXIT
END

IF ~  GlobalGT("OHR_FINALE","GLOBAL",18)
GlobalLT("OHR_FINALE","GLOBAL",22)
IfValidForPartyDialogue("RASAAD")
~ THEN BEGIN 29 // from:
  SAY #83230 /* ~You could not stop me in the physical realm, Rasaad. You haven't a chance in my mistress's domain!~ */
  IF ~~ THEN DO ~SetGlobal("OHR_FINALE","GLOBAL",22)
SetGlobalTimer("OHR_TIMER_ALORFIGHT","OH4230",5)
~ EXIT
END

IF ~  GlobalGT("OHR_FINALE","GLOBAL",18)
GlobalLT("OHR_FINALE","GLOBAL",22)
!IfValidForPartyDialogue("RASAAD")
~ THEN BEGIN 30 // from:
  SAY #83243 /* ~You could not stop me in the physical realm, <CHARNAME>. You haven't a chance in my mistress's domain!~ */
  IF ~~ THEN DO ~SetGlobal("OHR_FINALE","GLOBAL",22)
SetGlobalTimer("OHR_TIMER_ALORFIGHT","OH4230",5)
~ EXIT
END

IF ~  Global("OHR_FINALE","GLOBAL",22)
~ THEN BEGIN 31 // from:
  SAY #83244 /* ~No! It cannot end like this! I'll not allow it!~ */
  IF ~~ THEN EXTERN ~OHRSHAD2~ 0
END

IF ~~ THEN BEGIN 32 // from:
  SAY #83233 /* ~You'll have it, I swear!~ */
  IF ~~ THEN EXTERN ~OHRSHAD2~ 1
END

IF ~~ THEN BEGIN 33 // from:
  SAY #83235 /* ~No, please—NO! NOOOOO!~ */
  IF ~  InParty("rasaad")
~ THEN DO ~EraseJournalEntry(94024)
EraseJournalEntry(94025)
EraseJournalEntry(93946)
EraseJournalEntry(93943)
EraseJournalEntry(93980)
AddJournalEntry(93982,INFO)
SetGlobal("OHR_FINALE","GLOBAL",23)
TriggerActivation("Oh4220",TRUE)
Attack("OHRSHAD2")
~ EXIT
  IF ~  !InParty("rasaad")
Dead("rasaad")
~ THEN DO ~EraseJournalEntry(94024)
EraseJournalEntry(94025)
EraseJournalEntry(93946)
EraseJournalEntry(93943)
EraseJournalEntry(93980)
AddJournalEntry(93983,INFO)
SetGlobal("OHR_FINALE","GLOBAL",23)
TriggerActivation("Oh4220",TRUE)
Attack("OHRSHAD2")
~ EXIT
  IF ~  !InParty("rasaad")
!Dead("rasaad")
~ THEN DO ~EraseJournalEntry(94024)
EraseJournalEntry(94025)
EraseJournalEntry(93946)
EraseJournalEntry(93943)
EraseJournalEntry(93980)
AddJournalEntry(93984,QUEST_DONE)
SetGlobal("OHR_FINALE","GLOBAL",23)
TriggerActivation("Oh4220",TRUE)
Attack("OHRSHAD2")
~ EXIT
END

IF ~  True()
~ THEN BEGIN 34 // from:
  SAY #17071 /* ~Silence, ignoramus! Begone from my sight and bother me no more!~ */
  IF ~~ THEN EXIT
END
