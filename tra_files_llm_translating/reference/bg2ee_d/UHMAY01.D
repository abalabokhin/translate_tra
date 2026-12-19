// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : UHMAY01.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~UHMAY01~
//////////////////////////////////////////////////
// WARNING: this file contains non-trivial WEIGHTs
//////////////////////////////////////////////////

IF ~~ THEN BEGIN 0 // from:
  SAY #31976 /* ~Um... Calm down, everyone, please. I assure you that everything that can be done is being done...~ [MINIST08] */
  IF ~~ THEN EXTERN ~UHFARM02~ 0
END

IF ~~ THEN BEGIN 1 // from:
  SAY #31979 /* ~Well... they haven't come back yet, no...~ */
  IF ~~ THEN EXTERN ~UHFEM02~ 0
END

IF ~~ THEN BEGIN 2 // from:
  SAY #31982 /* ~Now, now, people... Come, this is no time to panic...~ */
  IF ~~ THEN EXTERN ~UHFEM01~ 0
END

IF ~~ THEN BEGIN 3 // from:
  SAY #31984 /* ~*ahem* Yes... well... we are looking for another group of adventurers here to handle the situation...~ */
  IF ~~ THEN EXTERN ~UHFARM01~ 1
END

IF ~~ THEN BEGIN 4 // from:
  SAY #31990 /* ~People, please! We must first find out what happened to our ranger, Merella... and then track down the source of these murders. More adventurers will come soon.~ */
  IF ~~ THEN EXTERN ~UHMAN02~ 3
END

IF WEIGHT #2 /* Triggers after states #: 64 128 even though they appear after this state */
~  NumberOfTimesTalkedTo(0)
!InParty("Mazzy")
!Dead("uhfem01")
!StateCheck("uhfem01",STATE_SLEEPING)
~ THEN BEGIN 5 // from:
  SAY #31994 /* ~Um... hello? I don't recognize you... you must be new to Imnesvale. Is there something I can help you with?~ [MINIST02] */
  IF ~  Global("Acceptance","GLOBAL",1)
OR(2)
!InParty("Minsc")
!See("Minsc")
~ THEN REPLY #31995 /* ~Actually, I spoke to a boy by the name of Delon in Athkatla... he said you were in need of assistance.~ */ DO ~SetGlobal("TalkedToLloyd","GLOBAL",1)
~ GOTO 6
  IF ~  OR(3)
!Global("Acceptance","GLOBAL",1)
!InParty("Minsc")
!See("Minsc")
~ THEN REPLY #31996 /* ~I saw your speech outside of the village... you in need of an adventurer?~ */ DO ~SetGlobal("TalkedToLloyd","GLOBAL",1)
~ GOTO 7
  IF ~  OR(3)
!Global("Acceptance","GLOBAL",1)
!InParty("Minsc")
!See("Minsc")
~ THEN REPLY #31997 /* ~What's going on here?~ */ DO ~SetGlobal("TalkedToLloyd","GLOBAL",1)
~ GOTO 8
  IF ~  Global("KnowValygarCabin","GLOBAL",1)
OR(3)
!Global("Acceptance","GLOBAL",1)
!InParty("Minsc")
!See("Minsc")
~ THEN REPLY #32132 /* ~Do you know anything about a cabin in these parts?~ */ DO ~SetGlobal("TalkedToLloyd","GLOBAL",1)
~ GOTO 25
  IF ~  OR(3)
!Global("Acceptance","GLOBAL",1)
!InParty("Minsc")
!See("Minsc")
~ THEN REPLY #31998 /* ~Nothing, thanks.~ */ DO ~SetGlobal("TalkedToLloyd","GLOBAL",1)
~ GOTO 9
  IF ~  Global("Acceptance","GLOBAL",1)
InParty("Minsc")
See("Minsc")
~ THEN DO ~SetGlobal("TalkedToLloyd","GLOBAL",1)
~ EXTERN ~MINSCJ~ 226
END

IF ~~ THEN BEGIN 6 // from: 5.0
  SAY #31999 /* ~You did? Then the boy did get to the city after all. Ah, I am pleased to hear it! You... you have come to our aid, then, yes?~ */
  IF ~  !Dead("ShadeL")
~ THEN REPLY #32000 /* ~I would like to know more about what is going on here first.~ */ GOTO 10
  IF ~  !Dead("ShadeL")
OR(2)
!Global("chapter","GLOBAL",2)
!Global("ShadowWork","GLOBAL",1)
~ THEN REPLY #32001 /* ~That depends on the reward you're offering.~ */ GOTO 20
  IF ~  !Dead("ShadeL")
Global("chapter","GLOBAL",2)
Global("ShadowWork","GLOBAL",1)
~ THEN REPLY #46034 /* ~Well... I need to gather coin to save a friend that's been imprisoned by the Cowled Wizards. Is there a reward, perhaps?~ */ GOTO 20
  IF ~  !Dead("ShadeL")
~ THEN REPLY #32003 /* ~No, I don't think I'm interested.~ */ GOTO 23
  IF ~  Dead("ShadeL")
~ THEN REPLY #32172 /* ~Actually, I don't think you'll have any more murders. A Shade Lord had possessed your ranger, Merella, and it has been destroyed.~ */ GOTO 30
END

IF ~~ THEN BEGIN 7 // from: 5.1 51.7
  SAY #32004 /* ~Yes, we are! Blessed Lathander has delivered us! Oh, my <PRO_LADYLORD>, you have no idea of the dire straits my little village is in! You will help us, then?~ */
  IF ~  !Dead("ShadeL")
~ THEN REPLY #32005 /* ~I think I'd like to know more about what is going on first.~ */ GOTO 11
  IF ~  !Dead("ShadeL")
OR(2)
!Global("chapter","GLOBAL",2)
!Global("ShadowWork","GLOBAL",1)
~ THEN REPLY #32006 /* ~That depends on the reward you're offering.~ */ GOTO 20
  IF ~  !Dead("ShadeL")
Global("chapter","GLOBAL",2)
Global("ShadowWork","GLOBAL",1)
~ THEN REPLY #46035 /* ~Perhaps, if there's a reward involved. I need to gather coin to rescue a friend imprisoned by the Cowled Wizards.~ */ GOTO 20
  IF ~  Global("ministertoldkillings","GLOBAL",1)
~ THEN REPLY #44824 /* ~Yes, I'll help, if I can.~ */ GOTO 22
  IF ~  !Dead("ShadeL")
~ THEN REPLY #32008 /* ~No, I don't think I'm interested.~ */ GOTO 23
  IF ~  Dead("ShadeL")
~ THEN REPLY #32173 /* ~Actually, I don't think you'll have any more murders. A Shade Lord had possessed your ranger, Merella, and it has been destroyed.~ */ GOTO 30
END

IF ~~ THEN BEGIN 8 // from: 5.2
  SAY #32009 /* ~Oh, stranger... my little Imnesvale is in dire straits. We are dying quickly, and yet we cannot leave. You look like a hearty sort... will you aid us?~ */
  IF ~  !Dead("ShadeL")
~ THEN REPLY #32019 /* ~I would need to know more about what is going on here.~ */ GOTO 11
  IF ~  !Dead("ShadeL")
OR(2)
!Global("chapter","GLOBAL",2)
!Global("ShadowWork","GLOBAL",1)
~ THEN REPLY #32022 /* ~What kind of reward are you offering for the service?~ */ GOTO 20
  IF ~  !Dead("ShadeL")
Global("chapter","GLOBAL",2)
Global("ShadowWork","GLOBAL",1)
~ THEN REPLY #46036 /* ~I might. But I need to gather coin to rescue a friend imprisoned by the Cowled Wizards. Is there a reward?~ */ GOTO 20
  IF ~  !Dead("ShadeL")
~ THEN REPLY #32023 /* ~Yes, I will help if I can.~ */ GOTO 22
  IF ~  !Dead("ShadeL")
~ THEN REPLY #32024 /* ~No, I'm not interested.~ */ GOTO 24
  IF ~  Dead("ShadeL")
~ THEN REPLY #32174 /* ~Actually, I don't think you'll have any more murders. A Shade Lord had possessed your ranger, Merella, and it has been destroyed.~ */ GOTO 30
END

IF ~~ THEN BEGIN 9 // from: 5.4 51.8
  SAY #32027 /* ~Ah, I see. Well, do be careful, stranger... the killings have made Imnesvale a very inhospitable place indeed.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 10 // from: 6.0
  SAY #32029 /* ~Herrrm... yes, of course. It's a gruesome business. I'm sure that little Delon told you some of the story, but I should elaborate on it for your benefit.~ */
  IF ~~ THEN GOTO 11
END

IF ~~ THEN BEGIN 11 // from: 7.0 8.0 10.0 21.0 23.0 51.5 139.0
  SAY #32032 /* ~We've had a run of... killings and disappearances here as of late. People murdered in their beds... their bodies disappearing... bodies found with the skins inside out.~ [MINIST06] */
  IF ~~ THEN DO ~SetGlobal("ministertoldkillings","GLOBAL",1)
~ GOTO 12
END

IF ~~ THEN BEGIN 12 // from: 11.0
  SAY #32034 /* ~Normally we would turn to our local ranger-protector to aid us in a time like this, but our ranger, Merella, has vanished.~ */
  IF ~~ THEN GOTO 134
END

IF ~~ THEN BEGIN 13 // from: 135.0
  SAY #32045 /* ~Everyone's frightened... but they're scared to leave as well, else they get caught out in the wilderness by whatever has been doing the killing.~ */
  IF ~~ THEN GOTO 14
END

IF ~~ THEN BEGIN 14 // from: 13.0
  SAY #32047 /* ~And, of course, everyone has ideas on what's behind all of this...~ */
  IF ~~ THEN EXTERN ~UHFEM01~ 1
END

IF ~~ THEN BEGIN 15 // from:
  SAY #32050 /* ~Errrrm... my wife, Eina. And, yes... many people think it's that group of ogres who moved into the area just before the killings began. Likely is, too.~ */
  IF ~~ THEN EXTERN ~UHFEM01~ 2
END

IF ~~ THEN BEGIN 16 // from:
  SAY #32051 /* ~Yes... you can find 'em in the hills a bit north of here. 'Course, others think it's a pack of very large wolves that's been ranging the hills for some years.~ */
  IF ~~ THEN GOTO 17
END

IF ~~ THEN BEGIN 17 // from: 16.0
  SAY #32052 /* ~And still others claim Umar herself... the great witch of the hills... has returned. Legend has it she was responsible for deaths much like these ones.~ */
  IF ~~ THEN EXTERN ~UHFEM01~ 3
END

IF ~~ THEN BEGIN 18 // from:
  SAY #32055 /* ~Yes... true. I suppose I should warn you... I've already hired a famous knight, Mazzy Fentan, and her troupe... but they haven't been back.~ */
  IF ~  !IfValidForPartyDialogue("Edwin")
!IfValidForPartyDialogue("Nalia")
!IfValidForPartyDialogue("Jan")
!IfValidForPartyDialogue("Aerie")
!IfValidForPartyDialogue("Minsc")
Global("WainwrightJob","GLOBAL",0)
~ THEN UNSOLVED_JOURNAL #2099 /* ~Investigate the deaths in the Umar Hills

Minister Lloyd told me of several possibilities for the murders. He suspects that a recently arrived group of creatures led by the ogre Madulf are responsible. There are also normally peaceable wolves that have been in the hills for several years. He also mentioned a legend regarding the Umar witch who once ruled this area. The murders seem very similar to when she was alive.

He also mentioned another group of adventurers led by the knight Mazzy Fentan. He had hired them earlier, but they have not returned.~ */ GOTO 19
  IF ~  IfValidForPartyDialogue("Edwin")
~ THEN UNSOLVED_JOURNAL #2099 /* ~Investigate the deaths in the Umar Hills

Minister Lloyd told me of several possibilities for the murders. He suspects that a recently arrived group of creatures led by the ogre Madulf are responsible. There are also normally peaceable wolves that have been in the hills for several years. He also mentioned a legend regarding the Umar witch who once ruled this area. The murders seem very similar to when she was alive.

He also mentioned another group of adventurers led by the knight Mazzy Fentan. He had hired them earlier, but they have not returned.~ */ EXTERN ~EDWINJ~ 132
  IF ~  !IfValidForPartyDialogue("Edwin")
IfValidForPartyDialogue("Nalia")
~ THEN UNSOLVED_JOURNAL #2099 /* ~Investigate the deaths in the Umar Hills

Minister Lloyd told me of several possibilities for the murders. He suspects that a recently arrived group of creatures led by the ogre Madulf are responsible. There are also normally peaceable wolves that have been in the hills for several years. He also mentioned a legend regarding the Umar witch who once ruled this area. The murders seem very similar to when she was alive.

He also mentioned another group of adventurers led by the knight Mazzy Fentan. He had hired them earlier, but they have not returned.~ */ EXTERN ~NALIAJ~ 291
  IF ~  !IfValidForPartyDialogue("Edwin")
!IfValidForPartyDialogue("Nalia")
IfValidForPartyDialogue("Jan")
~ THEN UNSOLVED_JOURNAL #2099 /* ~Investigate the deaths in the Umar Hills

Minister Lloyd told me of several possibilities for the murders. He suspects that a recently arrived group of creatures led by the ogre Madulf are responsible. There are also normally peaceable wolves that have been in the hills for several years. He also mentioned a legend regarding the Umar witch who once ruled this area. The murders seem very similar to when she was alive.

He also mentioned another group of adventurers led by the knight Mazzy Fentan. He had hired them earlier, but they have not returned.~ */ EXTERN ~JANJ~ 171
  IF ~  !IfValidForPartyDialogue("Edwin")
!IfValidForPartyDialogue("Nalia")
!IfValidForPartyDialogue("Jan")
IfValidForPartyDialogue("Aerie")
~ THEN UNSOLVED_JOURNAL #2099 /* ~Investigate the deaths in the Umar Hills

Minister Lloyd told me of several possibilities for the murders. He suspects that a recently arrived group of creatures led by the ogre Madulf are responsible. There are also normally peaceable wolves that have been in the hills for several years. He also mentioned a legend regarding the Umar witch who once ruled this area. The murders seem very similar to when she was alive.

He also mentioned another group of adventurers led by the knight Mazzy Fentan. He had hired them earlier, but they have not returned.~ */ EXTERN ~AERIEJ~ 170
  IF ~  !IfValidForPartyDialogue("Edwin")
!IfValidForPartyDialogue("Nalia")
!IfValidForPartyDialogue("Jan")
!IfValidForPartyDialogue("Aerie")
IfValidForPartyDialogue("Minsc")
~ THEN JOURNAL #2099 /* ~Investigate the deaths in the Umar Hills

Minister Lloyd told me of several possibilities for the murders. He suspects that a recently arrived group of creatures led by the ogre Madulf are responsible. There are also normally peaceable wolves that have been in the hills for several years. He also mentioned a legend regarding the Umar witch who once ruled this area. The murders seem very similar to when she was alive.

He also mentioned another group of adventurers led by the knight Mazzy Fentan. He had hired them earlier, but they have not returned.~ */ EXTERN ~MINSCJ~ 228
  IF ~  !IfValidForPartyDialogue("Edwin")
!IfValidForPartyDialogue("Nalia")
!IfValidForPartyDialogue("Jan")
!IfValidForPartyDialogue("Aerie")
!IfValidForPartyDialogue("Minsc")
Global("WainwrightJob","GLOBAL",1)
~ THEN GOTO 146
END

IF ~~ THEN BEGIN 19 // from: 18.0
  SAY #32057 /* ~To be honest, I think you should check on the ogres and their fellows before chasing after legends and such. So... will you... will you help us?~ */
  IF ~  Global("MayorPay","GLOBAL",0)
OR(2)
!Global("chapter","GLOBAL",2)
!Global("ShadowWork","GLOBAL",1)
~ THEN REPLY #32058 /* ~What kind of reward are you offering for this?~ */ GOTO 20
  IF ~  Global("MayorPay","GLOBAL",0)
Global("chapter","GLOBAL",2)
Global("ShadowWork","GLOBAL",1)
~ THEN REPLY #46037 /* ~I am saving coin to rescue a friend imprisoned by the Cowled Wizards, so I will need a reward.~ */ GOTO 20
  IF ~~ THEN REPLY #32059 /* ~I will make the attempt, yes.~ */ GOTO 22
  IF ~  Global("MayorPay","GLOBAL",0)
~ THEN REPLY #32061 /* ~No... I don't think I'm interested.~ */ GOTO 23
END

IF ~~ THEN BEGIN 20 // from: 6.1 6.2 7.1 7.2 8.1 8.2 19.0 19.1 23.1 23.2
  SAY #32062 /* ~Herrrm... well, my village is in dire need. I'll tell you what... if you end the murders, I will give you the armor that belonged to our first ranger-protector.~ */
  IF ~~ THEN GOTO 21
END

IF ~~ THEN BEGIN 21 // from: 20.0
  SAY #32063 /* ~That was my ancestor, and I've kept it. I'm told it's wrapped up with strong protective magics. I'd be happy to offer it—and some gold—to save my village.~ */
  IF ~  Global("ministertoldkillings","GLOBAL",0)
~ THEN REPLY #32066 /* ~Tell me the details of what's been going on here, then.~ */ GOTO 11
  IF ~  Global("ministertoldkillings","GLOBAL",1)
~ THEN REPLY #44825 /* ~Very well... I'll help you, if I can.~ */ GOTO 22
  IF ~  Global("MayorPay","GLOBAL",0)
CheckStatGT(LastTalkedToBy,7,CHR)
!Class(Player1,RANGER)
!Alignment(Player1,MASK_GOOD)
Global("MayorPay","GLOBAL",0)
~ THEN REPLY #49516 /* ~I want payment in advance. You want help. Give me some gold up front or I leave.~ */ GOTO 139
  IF ~  Global("MayorPay","GLOBAL",0)
CheckStatLT(LastTalkedToBy,8,CHR)
!Class(Player1,RANGER)
!Alignment(Player1,MASK_GOOD)
~ THEN REPLY #49517 /* ~I want payment in advance. You want help. Give me some gold up front or I leave.~ */ GOTO 138
  IF ~~ THEN REPLY #32070 /* ~I don't think I'm interested in helping out.~ */ GOTO 23
END

IF ~~ THEN BEGIN 22 // from: 7.3 8.3 19.2 21.1 23.3 42.0 42.1 139.1
  SAY #32076 /* ~Oh, most excellent! Please, my <PRO_LADYLORD>... go to Merella's cabin and find where she has gone. My... men are too frightened to go that far from the village.~ */
  IF ~~ THEN DO ~SetGlobal("WainwrightJob","GLOBAL",1)
~ UNSOLVED_JOURNAL #2098 /* ~Investigate the deaths in the Umar Hills

I spoke to Minister Lloyd of Imnesvale and agreed to find the cause of the murders and disappearances. He suggested I look for the first victim, the ranger Merella. Her cabin is directly west of the village, and she used to patrol in the southwest portion of the local area. Or I could deal with Madulf the ogre north of Imnesvale by the river. The minister believes him to be the source of the problem, anyway. ~ */ GOTO 137
END

IF ~~ THEN BEGIN 23 // from: 6.3 7.4 19.3 21.4
  SAY #32105 /* ~But... but you have come all this way, my <PRO_LADYLORD>... are you sure you will not reconsider?~ */
  IF ~~ THEN REPLY #32079 /* ~Tell me a little about what's going on, then.~ */ GOTO 11
  IF ~  OR(2)
!Global("chapter","GLOBAL",2)
!Global("ShadowWork","GLOBAL",1)
~ THEN REPLY #32106 /* ~That depends on the reward you're offering.~ */ GOTO 20
  IF ~  Global("chapter","GLOBAL",2)
Global("ShadowWork","GLOBAL",1)
~ THEN REPLY #46038 /* ~I might. But I am saving coin to rescue a friend imprisoned by the Cowled Wizards. Is there a reward?~ */ GOTO 20
  IF ~~ THEN REPLY #32081 /* ~Very well... I will make the attempt.~ */ GOTO 22
  IF ~~ THEN REPLY #32107 /* ~I am sure. Goodbye.~ */ GOTO 24
END

IF ~~ THEN BEGIN 24 // from: 8.4 23.4
  SAY #32110 /* ~*sigh* That is too bad, my <PRO_LADYLORD>. Do be careful around these parts, then... I wouldn't want more victims claimed in these strange killings.~ */
  IF ~  !IfValidForPartyDialogue("Minsc")
~ THEN EXIT
  IF ~  IfValidForPartyDialogue("Minsc")
~ THEN EXTERN ~MINSCJ~ 227
END

IF ~~ THEN BEGIN 25 // from: 5.3 51.6
  SAY #32139 /* ~Eh? Are you talking about Merella's cabin?~ */
  IF ~~ THEN REPLY #32147 /* ~Who is Merella?~ */ GOTO 26
  IF ~~ THEN REPLY #32148 /* ~No... I'm looking for a cabin built on some land owned by the Corthala family in Athkatla.~ */ GOTO 27
  IF ~~ THEN REPLY #32149 /* ~I don't think so... forget about it.~ */ GOTO 29
END

IF ~~ THEN BEGIN 26 // from: 25.0
  SAY #32150 /* ~Merella's the ranger who protected these parts until her disappearance. Err... her cabin lies directly west of the village inn, but nobody's there now.~ */
  IF ~~ THEN REPLY #32151 /* ~No... I'm looking for a cabin on some land owned by the Corthala family of Athkatla.~ */ GOTO 27
  IF ~~ THEN REPLY #32152 /* ~No, I don't think that's it... Thanks anyway.~ */ GOTO 29
END

IF ~~ THEN BEGIN 27 // from: 25.1 26.0
  SAY #32153 /* ~Herrrm... no, I don't think I know anything about that...~ */
  IF ~~ THEN EXTERN ~UHFEM01~ 4
END

IF ~~ THEN BEGIN 28 // from:
  SAY #32155 /* ~Could be. There is a cabin up in the northwest hills, my <PRO_LADYLORD>... unused for many years. Some wealthy Athkatla family owns it.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 29 // from: 25.2 26.1
  SAY #32156 /* ~As you wish, stranger.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 30 // from: 6.4 7.5 8.5 46.0 51.4 148.0
  SAY #32175 /* ~Oh, this is most joyous news! It is sad that Merella is dead... but we are most grateful to you, my <PRO_LADYLORD>, for ridding us of this peril!~ [MINIST07] */
  IF ~  Global("WainwrightJob","GLOBAL",1)
~ THEN DO ~EraseJournalEntry(61267)
EraseJournalEntry(2097)
EraseJournalEntry(2098)
EraseJournalEntry(2099)
EraseJournalEntry(2119)
EraseJournalEntry(5828)
EraseJournalEntry(6607)
EraseJournalEntry(7169)
EraseJournalEntry(7240)
EraseJournalEntry(7738)
EraseJournalEntry(9704)
EraseJournalEntry(9932)
EraseJournalEntry(10102)
EraseJournalEntry(15722)
EraseJournalEntry(15723)
EraseJournalEntry(15727)
EraseJournalEntry(20256)
EraseJournalEntry(22949)
EraseJournalEntry(32002)
EraseJournalEntry(34497)
SetGlobal("VillageSaved","GLOBAL",1)
GiveItemCreate("leat14",[PC],0,0,0)
~ SOLVED_JOURNAL #10066 /* ~The murders in the Umar Hills have been stopped

The Shade Lord has been killed, the land around the ruined temple to Amaunator restored to the sun, and no longer will his shadows bother the village of Imnesvale or anyone else in the Umar Hills. The mayor of Imnesvale was extremely thankful for the saving of his village.~ */ GOTO 31
  IF ~  Global("WainwrightJob","GLOBAL",0)
~ THEN DO ~EraseJournalEntry(61267)
EraseJournalEntry(2097)
EraseJournalEntry(2098)
EraseJournalEntry(2099)
EraseJournalEntry(2119)
EraseJournalEntry(5828)
EraseJournalEntry(6607)
EraseJournalEntry(7169)
EraseJournalEntry(7240)
EraseJournalEntry(7738)
EraseJournalEntry(9704)
EraseJournalEntry(9932)
EraseJournalEntry(10102)
EraseJournalEntry(15722)
EraseJournalEntry(15723)
EraseJournalEntry(15727)
EraseJournalEntry(20256)
EraseJournalEntry(22949)
EraseJournalEntry(32002)
EraseJournalEntry(34497)
SetGlobal("VillageSaved","GLOBAL",1)
GiveItemCreate("leat14",[PC],0,0,0)
~ SOLVED_JOURNAL #10066 /* ~The murders in the Umar Hills have been stopped

The Shade Lord has been killed, the land around the ruined temple to Amaunator restored to the sun, and no longer will his shadows bother the village of Imnesvale or anyone else in the Umar Hills. The mayor of Imnesvale was extremely thankful for the saving of his village.~ */ GOTO 32
END

IF ~~ THEN BEGIN 31 // from: 30.0
  SAY #32176 /* ~As agreed, here is the armor of my ancestor ranger... it is leather, but I assure you it is most strongly bound with magic to make it as strong as plate mail!~ */
  IF ~  Class(Player1,RANGER_ALL)
Global("PlayerHasStronghold","GLOBAL",0)
Global("MayorPay","GLOBAL",0)
~ THEN GOTO 34
  IF ~  OR(2)
!Class(Player1,RANGER_ALL)
Global("PlayerHasStronghold","GLOBAL",1)
Global("MayorPay","GLOBAL",0)
~ THEN GOTO 37
  IF ~  OR(2)
!Class(Player1,RANGER)
Global("PlayerHasStronghold","GLOBAL",1)
Global("MayorPay","GLOBAL",1)
~ THEN GOTO 140
END

IF ~~ THEN BEGIN 32 // from: 30.1
  SAY #32177 /* ~In fact... I have some armor from an ancestor of mine... once the ranger-protector for Imnesvale. It is bound with magic that makes it as strong as plate.~ */
  IF ~~ THEN GOTO 33
END

IF ~~ THEN BEGIN 33 // from: 32.0
  SAY #32178 /* ~I do not wish my child, Valsben, to get ill-conceived ideas of adventuring... so I offer it to you in return for the service you have provided for us.~ */
  IF ~  Global("PlayerHasStronghold","GLOBAL",0)
Class(Player1,RANGER_ALL)
~ THEN GOTO 34
  IF ~  OR(2)
Global("PlayerHasStronghold","GLOBAL",1)
!Class(Player1,RANGER_ALL)
~ THEN GOTO 37
END

IF ~~ THEN BEGIN 34 // from: 31.0 33.0
  SAY #32179 /* ~As well, with Merella now dead, I offer you her cabin. We... errrm... we could certainly use someone of your skills in the area on occasion.~ */
  IF ~~ THEN GOTO 35
END

IF ~~ THEN BEGIN 35 // from: 34.0
  SAY #32180 /* ~We have always had a ranger to protect Imnesvale. Not... not that I press upon you any duties. The cabin is yours regardless.~ */
  IF ~~ THEN DO ~SetGlobal("PlayerHasStronghold","GLOBAL",1)
SetGlobal("RangerProtector","GLOBAL",1)
SetGlobalTimer("MairynAppear","GLOBAL",TWO_DAYS)
~ UNSOLVED_JOURNAL #2939 /* ~Ranger-Protector of the Umar Hills

Whether I wish to assume the position or not, Mayor Wainwright has offered me the use of the cabin occupied by Merella, the former ranger-protector of Imnesvale and the area, who is now dead. The cabin lies just west of the village, and I may use it as much or as little as I wish.~ */ GOTO 36
END

IF ~~ THEN BEGIN 36 // from: 35.0 38.0 39.0
  SAY #32181 /* ~My thanks to you again, my <PRO_LADYLORD>... it is a great relief to know that Imnesvale will now be safe. I will tell the townsfolk immediately!~ */
  IF ~~ THEN DO ~SetGlobal("VillageSaved","GLOBAL",1)
ReputationInc(1)
~ EXIT
END

IF ~~ THEN BEGIN 37 // from: 31.1 33.1
  SAY #32185 /* ~I am not sure if the armor will be of any use to you. Errrm... is... is this enough of a reward? I suppose I could offer you some amount of gold as well...~ */
  IF ~~ THEN REPLY #32189 /* ~I would gladly accept any gold you could offer, mayor.~ */ GOTO 38
  IF ~~ THEN REPLY #32190 /* ~It's about time... of course I want gold!~ */ GOTO 38
  IF ~~ THEN REPLY #32191 /* ~No, no. The leather itself is more than enough.~ */ GOTO 39
END

IF ~~ THEN BEGIN 38 // from: 37.0 37.1
  SAY #32192 /* ~Yes... yes, of course. I... I think this is all I can offer you, my <PRO_LADYLORD>. I hope that is sufficient.~ */
  IF ~~ THEN DO ~GivePartyGold(500)
AddexperienceParty(28000)
~ GOTO 36
END

IF ~~ THEN BEGIN 39 // from: 37.2
  SAY #32193 /* ~You... you are very kind. It is good to know there are valiant and generous folk still in Faerûn...~ */
  IF ~~ THEN DO ~AddexperienceParty(25000)
~ GOTO 36
END

IF WEIGHT #3 /* Triggers after states #: 64 128 even though they appear after this state */
~  NumberOfTimesTalkedTo(0)
InParty("Mazzy")
!Dead("Mazzy")
!StateCheck("Mazzy",STATE_SLEEPING)
!StateCheck("Mazzy",STATE_SLEEPING)
!StateCheck("Mazzy",STATE_SLEEPING)
See("Mazzy")
~ THEN BEGIN 40 // from:
  SAY #32197 /* ~Errrm... ah! It is Mazzy Fentan, our adventurer knight returned to us! But... these other folk with you... I do not recognize them...~ */
  IF ~~ THEN DO ~SetGlobal("MinisterKnowShade","GLOBAL",1)
~ EXTERN ~MAZZYJ~ 88
END

IF ~~ THEN BEGIN 41 // from: 51.3
  SAY #32205 /* ~Indeed? Then I beg of you, <CHARNAME>, aid my poor village and destroy this foul being! The murders have taken their toll, and we live in terrible fear!~ */
  IF ~  Global("WainwrightJob","GLOBAL",0)
~ THEN GOTO 42
  IF ~  Global("WainwrightJob","GLOBAL",1)
~ THEN GOTO 63
END

IF ~~ THEN BEGIN 42 // from: 41.0 62.0
  SAY #32207 /* ~I will offer you the same as the knight... a fine suit of magical armor that belonged to my ranger ancestor! Plus gold, if you require. Will you help us?~ */
  IF ~~ THEN REPLY #32208 /* ~I will do my best to aid you, mayor.~ */ GOTO 22
  IF ~~ THEN REPLY #32209 /* ~When I am able, yes.~ */ GOTO 22
  IF ~~ THEN REPLY #32210 /* ~No... I have no interest in returning to that Shade Lord's cave.~ */ GOTO 43
END

IF ~~ THEN BEGIN 43 // from: 42.2
  SAY #32211 /* ~Oh... I see...~ */
  IF ~~ THEN EXTERN ~MAZZYJ~ 92
END

IF WEIGHT #4 /* Triggers after states #: 64 128 even though they appear after this state */
~  Global("MinisterKnowShade","GLOBAL",0)
Global("villagesaved","GLOBAL",0)
InParty("Mazzy")
!Dead("Mazzy")
!StateCheck("Mazzy",STATE_SLEEPING)
See("Mazzy")
~ THEN BEGIN 44 // from:
  SAY #32218 /* ~Eh? <CHARNAME>... you have returned... and I see you have brought with you our lost adventurer knight!~ */
  IF ~~ THEN DO ~SetGlobal("MinisterKnowShade","GLOBAL",1)
~ EXTERN ~MAZZYJ~ 88
END

IF ~~ THEN BEGIN 45 // from:
  SAY #32219 /* ~Indeed? Then destroy this creature, <CHARNAME>, before my village is murdered in its sleep! I shall be more than happy to offer you a reward.~ */
  IF ~~ THEN EXIT
END

IF WEIGHT #5 /* Triggers after states #: 64 128 even though they appear after this state */
~  Global("MinisterKnowShade","GLOBAL",1)
Global("villagesaved","GLOBAL",0)
~ THEN BEGIN 46 // from:
  SAY #32224 /* ~Ah... my <PRO_LADYLORD>! You have returned... I take it that the dreadful shade creature has been dispatched? Is my village now safe?~ */
  IF ~  Dead("SHADEL")
~ THEN REPLY #32200 /* ~It is, mayor. The Shade Lord will bother you no more. It had possessed the body of Merella, your ranger... who died once the shade was destroyed.~ */ GOTO 30
  IF ~  !Dead("SHADEL")
~ THEN REPLY #32225 /* ~No, I have not destroyed the Shade Lord yet.~ */ GOTO 47
END

IF ~~ THEN BEGIN 47 // from: 46.1
  SAY #32226 /* ~Not... not yet? Then... why have you returned? Is there aught amiss?~ */
  IF ~~ THEN REPLY #32227 /* ~No, nothing is wrong. I shall attempt to destroy the shade when I can.~ */ GOTO 48
  IF ~~ THEN REPLY #32228 /* ~I refuse to continue with this mission, mayor.~ */ GOTO 49
END

IF ~~ THEN BEGIN 48 // from: 47.0
  SAY #32229 /* ~Oh... that is a relief. Please... I beg of you! Destroy this creature as soon as you can!~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 49 // from: 47.1
  SAY #32230 /* ~Oh... I see...~ */
  IF ~  InParty("Mazzy")
!Dead("Mazzy")
!StateCheck("Mazzy",STATE_SLEEPING)
See("Mazzy")
~ THEN EXTERN ~MAZZYJ~ 93
  IF ~  OR(4)
!InParty("Mazzy")
Dead("Mazzy")
StateCheck("Mazzy",STATE_SLEEPING)
!See("Mazzy")
~ THEN GOTO 50
END

IF ~~ THEN BEGIN 50 // from: 49.1 58.2
  SAY #32231 /* ~I... I am greatly disappointed. If... if you change your mind, please do tell me, yes? Imnesvale... we don't have much time, I think.~ */
  IF ~~ THEN DO ~SetGlobal("WainwrightJob","GLOBAL",0)
~ EXIT
END

IF WEIGHT #6 /* Triggers after states #: 64 128 even though they appear after this state */
~  Global("MinisterKnowShade","GLOBAL",0)
Global("villagesaved","GLOBAL",0)
OR(4)
!InParty("Mazzy")
Dead("Mazzy")
StateCheck("Mazzy",STATE_SLEEPING)
!See("Mazzy")
~ THEN BEGIN 51 // from:
  SAY #32232 /* ~Yes, my <LADYLORD>? Is there... is there something you need?~ */
  IF ~  Dead("Madulf")
Global("MadulfMistake","GLOBAL",0)
~ THEN REPLY #32243 /* ~I have killed the ogre Madulf and his followers. They will not bother your village again.~ */ GOTO 52
  IF ~  Global("TalkedToMadulf","GLOBAL",1)
!Dead("Madulf")
Global("OgreAlliance","GLOBAL",0)
~ THEN REPLY #32244 /* ~I have spoken to the ogre, Madulf, and I do not believe he nor his followers are responsible for Imnesvale's problem.~ */ GOTO 57
  IF ~  !Dead("ShadeL")
Global("MinisterKnowShade","GLOBAL",0)
OR(2)
PartyHasItem("BOOK92")
PartyHasItem("SCRLMZ")
~ THEN REPLY #32245 /* ~I believe the wolves... or wolf-like creatures... are responsible for your problem.~ */ GOTO 62
  IF ~  !Dead("ShadeL")
Global("mazzytold","GLOBAL",1)
~ THEN REPLY #32246 /* ~I believe that a Shade Lord is responsible for your village's problems.~ */ DO ~SetGlobal("MinisterKnowShade","GLOBAL",1)
~ GOTO 41
  IF ~  Dead("SHADEL")
~ THEN REPLY #32281 /* ~I wished to tell you a Shade Lord was responsible. It had possessed the body of Merella, your ranger... who died once the shade was destroyed.~ */ GOTO 30
  IF ~  Global("WainwrightJob","GLOBAL",1)
Global("ministertoldkillings","GLOBAL",0)
~ THEN REPLY #34496 /* ~I need to know some details about what is going on in the village.~ */ GOTO 11
  IF ~  Global("KnowValygarCabin","GLOBAL",1)
~ THEN REPLY #44826 /* ~Do you know anything about a cabin in these parts?~ */ GOTO 25
  IF ~  Global("WainwrightJob","GLOBAL",0)
~ THEN REPLY #32247 /* ~You mentioned being in need of adventurers when we last spoke... are you still?~ */ GOTO 7
  IF ~~ THEN REPLY #32248 /* ~No, nothing.~ */ GOTO 9
END

IF ~~ THEN BEGIN 52 // from: 51.0
  SAY #32249 /* ~That is most excellent news. That group has frightened the village for too long... I have no doubt they are responsible for everything that has happened.~ */
  IF ~~ THEN GOTO 53
END

IF ~~ THEN BEGIN 53 // from: 52.0
  SAY #32250 /* ~Thank you, my <LADYLORD>. I... I must go and acquire your reward. I will not be back for a few hours. You could rest at the inn, or come back later for it.~ */
  IF ~~ THEN REPLY #32251 /* ~If I must, I will return later.~ */ GOTO 54
  IF ~~ THEN REPLY #32252 /* ~I would prefer to have it now... I don't like waiting.~ */ GOTO 55
  IF ~~ THEN REPLY #32253 /* ~I'll pick up the reward the next time I'm in the area, then.~ */ GOTO 56
END

IF ~~ THEN BEGIN 54 // from: 53.0 55.0
  SAY #32254 /* ~I apologize for the delay. I will be back in about seven hours or so with your reward... come and see me then, my <LADYLORD>.~ */
  IF ~~ THEN DO ~SetGlobalTimer("Uhmay01Return","GLOBAL",2100)
EscapeArea()
~ UNSOLVED_JOURNAL #32002 /* ~Investigate the deaths in the Umar Hills

The mayor has thanked me for eliminating the ogre and his band, and has asked that I rest in the village... or at least return in seven hours or so, as he must travel to obtain my reward.~ */ EXIT
END

IF ~~ THEN BEGIN 55 // from: 53.1
  SAY #32255 /* ~I... I am afraid I do not have any reward here for you, my <LADYLORD>. I do not keep such valuables where... where others can get at them...~ */
  IF ~~ THEN GOTO 54
END

IF ~~ THEN BEGIN 56 // from: 53.2
  SAY #32256 /* ~Oh... well, I will be back in about seven hours or so with your reward. Errrm... any time after that will be fine, as it pleases you.~ */
  IF ~~ THEN DO ~SetGlobalTimer("Uhmay01Return","GLOBAL",2100)
EscapeArea()
~ EXIT
END

IF ~~ THEN BEGIN 57 // from: 51.1
  SAY #32257 /* ~Wh-what? But... but I was sure that those monsters were the killers! What makes you so certain that they are not?~ */
  IF ~~ THEN REPLY #32259 /* ~Madulf has had his own people go missing... much the same as yours. He is as worried as you are.~ */ GOTO 58
END

IF ~~ THEN BEGIN 58 // from: 57.0
  SAY #32262 /* ~Ohhh... that isn't good news at all. If ogres can be worried, what should we be?~ */
  IF ~  Global("MadulfJob","GLOBAL",1)
~ THEN REPLY #32263 /* ~Actually, Madulf sent me with a proposition... he and his people will provide protection for the village in exchange for peaceful relations and a bit of trade.~ */ GOTO 59
  IF ~~ THEN REPLY #32265 /* ~I will continue to look for the source of your problem.~ */ GOTO 61
  IF ~~ THEN REPLY #32267 /* ~I'm not going to continue with this mission. Get someone else to do it.~ */ DO ~SetGlobal("WainwrightJob","GLOBAL",2)
~ GOTO 50
END

IF ~~ THEN BEGIN 59 // from: 58.0 77.1 89.1 144.1
  SAY #32270 /* ~He... he has? I... I must say... that might not be such a bad idea. If this ogre can be... can be trusted, that is.~ */
  IF ~~ THEN GOTO 60
END

IF ~~ THEN BEGIN 60 // from: 59.0
  SAY #32271 /* ~Thank you for bringing this to my attention, my <LADYLORD>. I will have to... go and talk to them, I suppose. We could both benefit from this.~ */
  IF ~~ THEN DO ~AddexperienceParty(27500)
SetGlobal("Lloydy","GLOBAL",1)
SetGlobalTimer("MakeAlliance","GLOBAL",1200)
EscapeArea()
~ UNSOLVED_JOURNAL #19272 /* ~Madulf wants to make a deal with the village

I informed Minister Lloyd about Madulf's offer, and the mayor was not entirely opposed to the idea. He has agreed to talk to the ogre and see what sort of arrangement can be made.~ */ GOTO 61
END

IF ~~ THEN BEGIN 61 // from: 58.1 60.0 66.0
  SAY #32273 /* ~Since... since the ogres are no longer a possibility, all I can suggest is you go to Merella's cabin. There must be some evidence of what happened to her! ~ */
  IF ~~ THEN UNSOLVED_JOURNAL #34497 /* ~Investigate the deaths in the Umar Hills

With the ogres eliminated as a possible source of the murders, Minister Lloyd has suggested that perhaps I go to the ranger Merella's cabin to the southwest of the village and look for clues there.~ */ EXIT
END

IF ~~ THEN BEGIN 62 // from: 51.2
  SAY #32275 /* ~If... if that is the case, my <LADYLORD>, then I beg you to go and destroy these wolves! They cannot be allowed to continue their carnage!~ */
  IF ~  Global("WainwrightJob","GLOBAL",0)
~ THEN GOTO 42
  IF ~  Global("WainwrightJob","GLOBAL",1)
~ THEN GOTO 63
END

IF ~~ THEN BEGIN 63 // from: 41.1 62.1
  SAY #32280 /* ~Please... you... you agreed to help my village, and I ask that you not abandon us now!~ */
  IF ~~ THEN EXIT
END

IF WEIGHT #1 /* Triggers after states #: 128 even though they appear after this state */
~  Global("MadulfMistake","GLOBAL",1)
Global("VillageSaved","GLOBAL",0)
~ THEN BEGIN 64 // from:
  SAY #32282 /* ~Ah... er... there is a problem, my <LADYLORD>. You... you said that you had killed the ogre and his band quite some time ago, yes?~ */
  IF ~~ THEN REPLY #32283 /* ~Yes, why?~ */ DO ~SetGlobal("MadulfMistake","GLOBAL",2)
~ GOTO 65
END

IF ~~ THEN BEGIN 65 // from: 64.0
  SAY #32284 /* ~Well... it seems that only a few hours ago, one of the more distant farm families in Imnesvale was attacked and... and killed. It was just like all the others.~ */
  IF ~~ THEN GOTO 66
END

IF ~~ THEN BEGIN 66 // from: 65.0
  SAY #32285 /* ~What... what terrible news! The ogre and his band could not have been doing the killing after all...~ */
  IF ~~ THEN GOTO 61
END

IF WEIGHT #7 /* Triggers after states #: 128 even though they appear after this state */
~  Global("VillageSaved","GLOBAL",1)
Global("RangerProtector","GLOBAL",0)
GlobalLT("MayorPay","GLOBAL",2)
~ THEN BEGIN 67 // from:
  SAY #32286 /* ~Greetings to you once again, <GABBER>! Do not think that Imnesvale has forgotten the fact that you have saved us from doom... and possibly worse!~ */
  IF ~  Global("OgreAlliance","GLOBAL",1)
~ THEN GOTO 68
  IF ~  Global("OgreAlliance","GLOBAL",0)
~ THEN GOTO 69
END

IF ~~ THEN BEGIN 68 // from: 67.0
  SAY #32287 /* ~You should know that Madulf has agreed to protect the town... and the merchants are pleased to provide him with food and other sorts...~ */
  IF ~~ THEN GOTO 69
END

IF ~~ THEN BEGIN 69 // from: 67.1 68.0
  SAY #32288 /* ~If there is anything that you need, do not hesitate to ask!~ */
  IF ~  Global("OgreAlliance","GLOBAL",0)
Global("MadulfJob","GLOBAL",1)
~ THEN REPLY #32289 /* ~Actually, I have spoken to Madulf and his band. They are interested in protecting the town in exchange for decent relations and the right to trade here.~ */ GOTO 70
  IF ~~ THEN REPLY #32292 /* ~I don't need anything at the moment.~ */ GOTO 72
END

IF ~~ THEN BEGIN 70 // from: 69.0
  SAY #32290 /* ~He... he has? I... I must say... that might not be such a bad idea. If this ogre can be... can be trusted, that is.~ */
  IF ~~ THEN GOTO 71
END

IF ~~ THEN BEGIN 71 // from: 70.0
  SAY #32291 /* ~Truly, my <LADYLORD>? If we can... live alongside these creatures, perhaps we can both be the better off for it. I will... go and talk to them, I suppose.~ */
  IF ~~ THEN DO ~SetGlobal("Lloydy","GLOBAL",1)
AddexperienceParty(25000)
SetGlobalTimer("MakeAlliance","GLOBAL",1200)
EscapeArea()
~ UNSOLVED_JOURNAL #19272 /* ~Madulf wants to make a deal with the village

I informed Minister Lloyd about Madulf's offer, and the mayor was not entirely opposed to the idea. He has agreed to talk to the ogre and see what sort of arrangement can be made.~ */ EXIT
END

IF ~~ THEN BEGIN 72 // from: 69.1
  SAY #32293 /* ~Very well... you are welcome to stay in Imnesvale as long as you like, however.~ */
  IF ~~ THEN EXIT
END

IF WEIGHT #9 /* Triggers after states #: 144 128 even though they appear after this state */
~  GlobalGT("RangerProtector","GLOBAL",0)
!GlobalGT("RangerProtector","GLOBAL",4)
!Global("UmarPlot","GLOBAL",1)
!Global("OgronAttack","GLOBAL",1)
!InPartySlot(LastTalkedToBy,0)
~ THEN BEGIN 73 // from:
  SAY #38073 /* ~Greetings, <GABBER>. We have not forgotten what you or our ranger have done for us, certainly... you are welcome to stay in our village as long as you like.~ */
  IF ~~ THEN EXIT
END

IF WEIGHT #10 /* Triggers after states #: 144 128 even though they appear after this state */
~  Global("UmarPlot","GLOBAL",1)
!InPartySlot(LastTalkedToBy,0)
~ THEN BEGIN 74 // from:
  SAY #38078 /* ~Actually... this is a matter I really must talk to our <PRO_LADYLORD> ranger about, my <LADYLORD>. No offense...~ */
  IF ~~ THEN EXIT
END

IF WEIGHT #11 /* Triggers after states #: 144 128 even though they appear after this state */
~  Global("OgronAttack","GLOBAL",1)
!InPartySlot(LastTalkedToBy,0)
~ THEN BEGIN 75 // from:
  SAY #38079 /* ~Actually... the matter of the ogrons is something I really must talk to our <PRO_LADYLORD> ranger about, my <LADYLORD>. No offense...~ */
  IF ~~ THEN EXIT
END

IF WEIGHT #12 /* Triggers after states #: 144 128 even though they appear after this state */
~  GlobalGT("RangerProtector","GLOBAL",4)
!InPartySlot(LastTalkedToBy,0)
~ THEN BEGIN 76 // from:
  SAY #38086 /* ~Despite all you and our former ranger have done for us... you are no longer welcome within our village. It... it is a pity. I wish you all well.~ */
  IF ~~ THEN EXIT
END

IF WEIGHT #13 /* Triggers after states #: 144 128 even though they appear after this state */
~  Global("RangerProtector","GLOBAL",1)
Global("IgenPlot","GLOBAL",0)
InPartySlot(LastTalkedToBy,0)
~ THEN BEGIN 77 // from:
  SAY #38087 /* ~Greetings, my <PRO_LADYLORD> ranger. I trust all goes well in your cabin and your adventures elsewhere? Feel free to come and go as you like, of course.~ */
  IF ~  OR(3)
!Global("ogrealliance","GLOBAL",0)
!Global("MadulfJob","GLOBAL",1)
Dead("Madulf")
~ THEN EXIT
  IF ~  Global("ogrealliance","GLOBAL",0)
Global("MadulfJob","GLOBAL",1)
!Dead("Madulf")
~ THEN REPLY #61930 /* ~Actually, Madulf sent me with a proposition... he and his people will provide protection for the village in exchange for peaceful relations and a bit of trade.~ */ GOTO 59
END

IF WEIGHT #14 /* Triggers after states #: 144 128 even though they appear after this state */
~  Global("RangerProtector","GLOBAL",1)
Global("IgenPlot","GLOBAL",1)
InPartySlot(LastTalkedToBy,0)
Global("Minister1","LOCALS",0)
~ THEN BEGIN 78 // from:
  SAY #38099 /* ~Greetings, my <PRO_LADYLORD> ranger... I trust you have already been approached by the forest spirit? I am afraid there is little that I can do.~ */
  IF ~~ THEN DO ~SetGlobal("Minister1","LOCALS",1)
~ GOTO 79
END

IF ~~ THEN BEGIN 79 // from: 78.0
  SAY #38101 /* ~The spirit spoke of Lord Igen Tombelthen of Athkatla. He claims an ancestor left a cache of mithral in the west... He intends to tear the land apart to find it.~ */
  IF ~~ THEN GOTO 80
END

IF ~~ THEN BEGIN 80 // from: 79.0
  SAY #38102 /* ~We have lived in peace with the spirits of the forest... I am afraid what this lord might do. Do you... intend to stop him, my <PRO_LADYLORD>?~ */
  IF ~~ THEN REPLY #38103 /* ~I will do what I can, Minister.~ */ GOTO 81
  IF ~~ THEN REPLY #38104 /* ~I will cut him to ribbons if he doesn't stop this nonsense.~ */ GOTO 82
  IF ~~ THEN REPLY #38105 /* ~No, I have no intention of doing anything of the sort.~ */ GOTO 85
END

IF ~~ THEN BEGIN 81 // from: 80.0 85.2
  SAY #38106 /* ~That is good... I am very relieved. Lord Igen is currently in the same area as those... that Shade Lord was earlier. I suggest you go quickly.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 82 // from: 80.1
  SAY #38107 /* ~That is... a little more than I expected, my <PRO_LADYLORD>. But, I suppose you are correct... Lord Igen must be stopped, no matter what occurs.~ */
  IF ~~ THEN GOTO 83
END

IF ~~ THEN BEGIN 83 // from: 82.0
  SAY #38108 /* ~But... be careful, my <PRO_LADYLORD> ranger. You must adhere to a code of conduct, no? I would not want you to become a fallen ranger on my account.~ */
  IF ~~ THEN GOTO 84
END

IF ~~ THEN BEGIN 84 // from: 83.0
  SAY #38109 /* ~Go swiftly, then, and be safe... Lord Igen is in the land that the Shade Lord was in until recently... to the west.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 85 // from: 80.2
  SAY #38110 /* ~But... you cannot simply stand idly by! You... you are a ranger, my <PRO_LADYLORD>! Have you... have you not already told this spirit you would do this?~ */
  IF ~~ THEN REPLY #38111 /* ~Regardless, I intend to do nothing. And I never agreed to perform any duties for you, remember?~ */ GOTO 87
  IF ~~ THEN REPLY #38112 /* ~Very well... I will keep my word. This time.~ */ GOTO 86
  IF ~~ THEN REPLY #38113 /* ~Of course you are right, Minister... please forgive me.~ */ GOTO 81
END

IF ~~ THEN BEGIN 86 // from: 85.1
  SAY #38114 /* ~As... as you say, my <PRO_LADYLORD>. The Lord Igen is in the lands to the west of here... in the area once occupied by that Shade Lord. Be... be careful.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 87 // from: 85.0 99.0 102.0 103.0 104.2 111.0 112.0
  SAY #38115 /* ~Then... then you are unworthy to be the ranger of our village! By Mielikki, I've never seen a ranger of your sort! How you are not fallen is beyond me!~ */
  IF ~~ THEN GOTO 88
END

IF ~~ THEN BEGIN 88 // from: 87.0
  SAY #38116 /* ~Go, then, and leave us be. The cabin is no longer yours, my <PRO_LADYLORD>. We will find another ranger who believes in their duty.~ */
  IF ~~ THEN DO ~EraseJournalEntry(2939)
EraseJournalEntry(3013)
EraseJournalEntry(3017)
EraseJournalEntry(3024)
SetGlobal("RangerProtector","GLOBAL",6)
~ SOLVED_JOURNAL #3027 /* ~Ranger-Protector of the Umar Hills

A witch claiming to be Umar has threatened Imnesvale, but I have no time to go to their rescue. The mayor of Imnesvale was angry enough that he stripped me of my position and the use of the cabin.~ */ EXIT
END

IF WEIGHT #15 /* Triggers after states #: 144 128 even though they appear after this state */
~  Global("RangerProtector","GLOBAL",1)
GlobalGT("IgenPlot","GLOBAL",0)
InPartySlot(LastTalkedToBy,0)
Global("Minister1","LOCALS",1)
~ THEN BEGIN 89 // from:
  SAY #38117 /* ~Go, my <PRO_LADYLORD> ranger! Go to the lands in the west and aid the forest spirit, as you have promised!~ */
  IF ~  OR(3)
!Global("ogrealliance","GLOBAL",0)
!Global("MadulfJob","GLOBAL",1)
Dead("Madulf")
~ THEN EXIT
  IF ~  Global("ogrealliance","GLOBAL",0)
Global("MadulfJob","GLOBAL",1)
!Dead("Madulf")
~ THEN REPLY #61931 /* ~Actually, Madulf sent me with a proposition... he and his people will provide protection for the village in exchange for peaceful relations and a bit of trade.~ */ GOTO 59
END

IF WEIGHT #16 /* Triggers after states #: 144 128 even though they appear after this state */
~  Global("RangerProtector","GLOBAL",2)
InPartySlot(LastTalkedToBy,0)
Global("OgronAttack","GLOBAL",0)
!Dead("rigen01")
~ THEN BEGIN 90 // from:
  SAY #38118 /* ~I am grateful, <CHARNAME>, that you sent away Lord Igen without bloodshed. I could not be more pleased than to have you as our ranger.~ */
  IF ~~ THEN EXIT
END

IF WEIGHT #17 /* Triggers after states #: 144 128 even though they appear after this state */
~  Global("RangerProtector","GLOBAL",2)
InPartySlot(LastTalkedToBy,0)
Global("OgronAttack","GLOBAL",0)
Dead("rigen01")
~ THEN BEGIN 91 // from:
  SAY #38119 /* ~It is too bad you had to resort to violence with Lord Igen... but at least the sacred land of the forest spirit has been preserved. I am grateful, <CHARNAME>.~ */
  IF ~~ THEN EXIT
END

IF WEIGHT #18 /* Triggers after states #: 144 128 even though they appear after this state */
~  Global("RangerProtector","GLOBAL",2)
Global("OgronAttack","GLOBAL",1)
InPartySlot(LastTalkedToBy,0)
Global("Minister2","LOCALS",0)
~ THEN BEGIN 92 // from:
  SAY #38120 /* ~It is a relief to see you, my <PRO_LADYLORD> ranger... Delon is safe? We are in danger, <CHARNAME>. Ogrons have come down from the hills to attack the village.~ */
  IF ~  Global("OgreAlliance","GLOBAL",1)
!Dead("Madulf")
!Global("MadulfLeft","GLOBAL",1)
~ THEN GOTO 93
  IF ~  Global("OgreAlliance","GLOBAL",0)
!Dead("Madulf")
!Global("MadulfLeft","GLOBAL",1)
~ THEN GOTO 94
  IF ~  OR(2)
Dead("Madulf")
Global("MadulfLeft","GLOBAL",1)
~ THEN GOTO 95
END

IF ~~ THEN BEGIN 93 // from: 92.0
  SAY #38121 /* ~Madulf has kept his promise and kept them from crossing the river, until now. I believe things go badly for the ogre, however...~ */
  IF ~  !Dead("Atta")
~ THEN GOTO 96
  IF ~  Dead("Atta")
~ THEN GOTO 98
END

IF ~~ THEN BEGIN 94 // from: 92.1
  SAY #38122 /* ~We would already have been attacked... but that ogre, Madulf, and his followers drove the ogrons back briefly... although I fear things go badly for the ogre...~ */
  IF ~  !Dead("Atta")
~ THEN GOTO 96
  IF ~  Dead("Atta")
~ THEN GOTO 98
END

IF ~~ THEN BEGIN 95 // from: 92.2
  SAY #38123 /* ~The ogron band is collected outside of the cave... on the north shore of the river. I beg of you, <CHARNAME>... please deal with this menace!~ */
  IF ~~ THEN REPLY #38128 /* ~I have no desire to fight ogrons... deal with this yourselves.~ */ GOTO 99
  IF ~~ THEN REPLY #38129 /* ~Very well, Minister... I will do what I can.~ */ GOTO 101
END

IF ~~ THEN BEGIN 96 // from: 93.0 94.0
  SAY #38124 /* ~...he is trapped in a cave with one of our shepherd boys, Atta, who wandered into the area. Madulf scooped the boy up and took refuge in the cave.~ */
  IF ~~ THEN GOTO 97
END

IF ~~ THEN BEGIN 97 // from: 96.0
  SAY #38125 /* ~The boy must be saved, <CHARNAME>... and Madulf must not die in vain! Please... deal with this menace, I beg you! Or we will all be forced to flee our village!~ */
  IF ~~ THEN REPLY #38142 /* ~I have no interest in fighting these ogrons, Minister.~ */ GOTO 102
  IF ~~ THEN REPLY #38143 /* ~I'm sure Madulf can handle himself. I'm not needed here.~ */ GOTO 103
  IF ~~ THEN REPLY #38144 /* ~Very well, Minister... I will help, if I can.~ */ GOTO 101
END

IF ~~ THEN BEGIN 98 // from: 93.1 94.1
  SAY #38126 /* ~...the fighting has driven him back into a cave. Rescue him, <CHARNAME>, and deal with this menace... or the whole village must flee for our lives!~ */
  IF ~~ THEN REPLY #38152 /* ~Sorry, I have no interest in fighting ogrons, Minister.~ */ GOTO 104
  IF ~~ THEN REPLY #38153 /* ~I'm not about to rescue an ogre, Minister. Let him deal with it himself.~ */ GOTO 104
  IF ~~ THEN REPLY #38154 /* ~Very well... I will help, if I can.~ */ GOTO 101
END

IF ~~ THEN BEGIN 99 // from: 95.0
  SAY #38131 /* ~But... but, <CHARNAME>! You are our ranger! You... you must help us out—we are in desperate need!~ */
  IF ~~ THEN REPLY #38132 /* ~That's too bad. I'll be going now.~ */ GOTO 87
  IF ~~ THEN REPLY #38134 /* ~Very well... I'll see what I can do.~ */ GOTO 100
  IF ~~ THEN REPLY #38137 /* ~Of course you are right, Minister. I will help, if I can.~ */ GOTO 101
END

IF ~~ THEN BEGIN 100 // from: 99.1 102.1 104.0
  SAY #38138 /* ~The village would be grateful, <CHARNAME>... Go, then... the cave is on the north shore of the river. I... I do not know how many ogrons there are... Good luck.~ */
  IF ~~ THEN DO ~SetGlobal("Minister2","LOCALS",1)
~ EXIT
END

IF ~~ THEN BEGIN 101 // from: 95.1 97.2 98.2 99.2 102.2 103.1 104.1
  SAY #38140 /* ~I am most relieved! Go, <CHARNAME>... the cave is on the north shore of the river! I do not know how many ogrons there are, but I wish you well.~ */
  IF ~~ THEN DO ~SetGlobal("Minister2","LOCALS",1)
~ EXIT
END

IF ~~ THEN BEGIN 102 // from: 97.0
  SAY #38145 /* ~But... but <CHARNAME>, there is a boy whose life is in danger! And you are a ranger, are you not? How can you abandon us like this?~ */
  IF ~~ THEN REPLY #38146 /* ~That's tough, isn't it? I'll be on my way.~ */ GOTO 87
  IF ~~ THEN REPLY #38147 /* ~*sigh* Very well, then... I'll see what I can do.~ */ GOTO 100
  IF ~~ THEN REPLY #38148 /* ~Of course you are right, Minister. I apologize. I will help, if I can.~ */ GOTO 101
END

IF ~~ THEN BEGIN 103 // from: 97.1
  SAY #38149 /* ~I... I do not believe he can, <CHARNAME>. Please... a boy is in danger, and the ogre must not die for helping us. You are a ranger... will you not aid us?~ */
  IF ~~ THEN REPLY #38150 /* ~Sorry, no can do.~ */ GOTO 87
  IF ~~ THEN REPLY #38151 /* ~Very well. I'll see what I can do.~ */ GOTO 101
END

IF ~~ THEN BEGIN 104 // from: 98.0 98.1
  SAY #38155 /* ~But the ogre is in danger, <CHARNAME>... and he fought valiantly to aid us! You... you are a ranger? Have you less honor than an ogre? Will you not help us?~ */
  IF ~~ THEN REPLY #38160 /* ~Very well, Minister... I will see what I can do.~ */ GOTO 100
  IF ~~ THEN REPLY #38161 /* ~Of course you are right, Minister... I apologize. I will help, if I can.~ */ GOTO 101
  IF ~~ THEN REPLY #38163 /* ~Sorry, I have better things to do.~ */ GOTO 87
END

IF WEIGHT #19 /* Triggers after states #: 144 128 even though they appear after this state */
~  Global("RangerProtector","GLOBAL",2)
Global("OgronAttack","GLOBAL",1)
InPartySlot(LastTalkedToBy,0)
Global("Minister2","LOCALS",1)
~ THEN BEGIN 105 // from:
  SAY #38166 /* ~The cave is on the north side of the river, <CHARNAME>, not far to the northwest of here... you will find the ogrons there. Go quickly!~ */
  IF ~~ THEN EXIT
END

IF WEIGHT #20 /* Triggers after states #: 144 128 even though they appear after this state */
~  Global("RangerProtector","GLOBAL",3)
Global("UmarPlot","GLOBAL",0)
InPartySlot(LastTalkedToBy,0)
~ THEN BEGIN 106 // from:
  SAY #38171 /* ~We are more than grateful for your handling of the ogrons, my <PRO_LADYLORD> ranger. No doubt they will think twice before coming again. I commend you, truly.~ */
  IF ~~ THEN EXIT
END

IF WEIGHT #21 /* Triggers after states #: 144 128 even though they appear after this state */
~  Global("RangerProtector","GLOBAL",3)
Global("UmarPlot","GLOBAL",1)
InPartySlot(LastTalkedToBy,0)
Global("Minister3","GLOBAL",0)
~ THEN BEGIN 107 // from:
  SAY #38173 /* ~<CHARNAME>, we are in dire straits. Umar—or someone claiming to be her—has returned. She came several days ago, ordering all the villagers to leave at once.~ */
  IF ~~ THEN DO ~SetGlobal("Minister3","GLOBAL",1)
~ GOTO 108
END

IF ~~ THEN BEGIN 108 // from: 107.0
  SAY #38174 /* ~We were unsure what to do. This... this sorceress shot great balls of black flame from her hands, my <PRO_LADYLORD>... and summoned demons to stand at her side.~ */
  IF ~~ THEN GOTO 109
END

IF ~~ THEN BEGIN 109 // from: 108.0
  SAY #38176 /* ~Everyone was so frightened... This Umar then shouted with a great booming voice, saying she was reclaiming her land and that we were trespassers...~ */
  IF ~~ THEN GOTO 110
END

IF ~~ THEN BEGIN 110 // from: 109.0
  SAY #38177 /* ~She has given us only a few days, my <PRO_LADYLORD>. A few days to leave forever, or she will kill us. You... you will help us, yes?~ */
  IF ~~ THEN REPLY #38180 /* ~Sorry, Minister, but this isn't my fight.~ */ GOTO 111
  IF ~~ THEN REPLY #38181 /* ~What kind of reward might I be looking at for this?~ */ GOTO 112
  IF ~~ THEN REPLY #38183 /* ~I'll do what I can... where can this supposed "Umar" be found?~ */ GOTO 113
END

IF ~~ THEN BEGIN 111 // from: 110.0
  SAY #38184 /* ~But you are a ranger, <CHARNAME>... you are our protector. How can you abandon us now? We cannot fight a force such as this!~ */
  IF ~~ THEN REPLY #38185 /* ~I cannot keep coming to your rescue, Minister. You'll just have to deal with it.~ */ GOTO 87
  IF ~~ THEN REPLY #38186 /* ~Well, I might change my mind with a reward...~ */ GOTO 112
  IF ~~ THEN REPLY #38187 /* ~You are right, Minister. I will help, of course. Where can I find this sorceress?~ */ GOTO 113
END

IF ~~ THEN BEGIN 112 // from: 110.1 111.1
  SAY #38188 /* ~A... a reward? Did you become a ranger to become rich, <CHARNAME>? You have a duty! Will you abandon us now and leave us to face this witch?~ */
  IF ~~ THEN REPLY #38189 /* ~I will, unless you can cough up some kind of reward.~ */ GOTO 87
  IF ~~ THEN REPLY #38190 /* ~I suppose you're right... I'll see what I can do. Where is this "Umar"?~ */ GOTO 113
  IF ~~ THEN REPLY #38191 /* ~Of course not... I'm sorry, Minister. Where can I find this sorceress?~ */ GOTO 113
END

IF ~~ THEN BEGIN 113 // from: 110.2 111.2 112.1 112.2
  SAY #38192 /* ~Shepherds followed her to the lands in the west. She... went into the dungeon where you found the Shade Lord. That is where you should start.~ */
  IF ~~ THEN GOTO 114
END

IF ~~ THEN BEGIN 114 // from: 113.0
  SAY #38193 /* ~I am grateful for your aid, <CHARNAME>... I trust the gods will look out for you... and Imnesvale... once again.~ */
  IF ~~ THEN UNSOLVED_JOURNAL #3024 /* ~Ranger-Protector of the Umar Hills

The mayor of Imnesvale told me that Umar, or whoever is claiming to be her, has set up in the Shadow Portal dungeon to the west and threatens to destroy the village unless the inhabitants leave.~ */ EXIT
END

IF WEIGHT #22 /* Triggers after states #: 144 128 even though they appear after this state */
~  Global("RangerProtector","GLOBAL",3)
OR(2)
Global("UmarPlot","GLOBAL",1)
Global("UmarPlot","GLOBAL",2)
InPartySlot(LastTalkedToBy,0)
Global("Minister3","GLOBAL",1)
~ THEN BEGIN 115 // from:
  SAY #38195 /* ~There is not much time, <CHARNAME>! Please... go to the dungeon in the west, where you found the Shade Lord, and stop her before she carries out her threat!~ */
  IF ~~ THEN EXIT
END

IF WEIGHT #23 /* Triggers after states #: 144 128 even though they appear after this state */
~  Global("RangerProtector","GLOBAL",4)
InPartySlot(LastTalkedToBy,0)
~ THEN BEGIN 116 // from:
  SAY #38197 /* ~You have saved my village time after time, <CHARNAME>. You are welcome to the cabin, and we are proud to have you as our ranger.~ */
  IF ~~ THEN EXIT
END

IF WEIGHT #24 /* Triggers after states #: 144 128 even though they appear after this state */
~  GlobalGT("RangerProtector","GLOBAL",4)
InPartySlot(LastTalkedToBy,0)
~ THEN BEGIN 117 // from:
  SAY #38201 /* ~Despite all that you have done for us, <CHARNAME>, you are not worthy of your ranger status.~ */
  IF ~  GlobalGT("OgronAttack","GLOBAL",4)
Global("MinisterScold","LOCALS",0)
~ THEN GOTO 126
  IF ~  Global("MinisterScold","LOCALS",1)
~ THEN GOTO 127
END

IF WEIGHT #25 /* Triggers after states #: 144 128 even though they appear after this state */
~  Global("RangerProtector","GLOBAL",2)
Global("MadulfOgronDone","GLOBAL",1)
Global("OgronAttack","GLOBAL",3)
Global("UmarPlot","GLOBAL",0)
InPartySlot(LastTalkedToBy,0)
!Dead("Atta")
~ THEN BEGIN 118 // from:
  SAY #38519 /* ~I am relieved, my <PRO_LADYLORD>! You have saved us again! And... that ogre, Madulf, saved Atta. I was surprised enough to see him protecting the village!~ */
  IF ~~ THEN GOTO 119
END

IF ~~ THEN BEGIN 119 // from: 118.0 121.0
  SAY #38520 /* ~Maybe we were wrong about him and his... his followers. There may be a chance of an alliance... I will speak to him about it when I see him next.~ */
  IF ~~ THEN DO ~EraseJournalEntry(2971)
EraseJournalEntry(2972)
EraseJournalEntry(2973)
~ SOLVED_JOURNAL #2974 /* ~Ranger-Protector of the Umar Hills

I came to the village and saved it from attack by a clan of orcs that had come down from the hills. Madulf the ogre, it seems, protected the village despite not having an alliance. The mayor was surprised and is going to speak to the ogre about the possibility now.~ */ GOTO 120
END

IF ~~ THEN BEGIN 120 // from: 119.0
  SAY #38521 /* ~Thank you again, <CHARNAME>... the gods have smiled on us indeed to allow us you as our ranger.~ */
  IF ~~ THEN DO ~AddexperienceParty(25000)
SetGlobal("RangerProtector","GLOBAL",3)
SetGlobalTimer("UmarAssault","GLOBAL",FIVE_DAYS)
~ EXIT
END

IF WEIGHT #26 /* Triggers after states #: 144 128 even though they appear after this state */
~  Global("RangerProtector","GLOBAL",2)
Global("MadulfOgronDone","GLOBAL",1)
Global("OgronAttack","GLOBAL",3)
Global("UmarPlot","GLOBAL",0)
InPartySlot(LastTalkedToBy,0)
Dead("Atta")
~ THEN BEGIN 121 // from:
  SAY #38522 /* ~I am relieved, my <PRO_LADYLORD>! You have saved us! And... that ogre, Madulf, fought to protect us! I was shocked to see it with my own eyes!~ */
  IF ~~ THEN DO ~SetGlobal("Minister4","LOCALS",1)
~ GOTO 119
END

IF WEIGHT #27 /* Triggers after states #: 144 128 even though they appear after this state */
~  Global("RangerProtector","GLOBAL",2)
Global("MadulfOgronDone","GLOBAL",1)
Global("OgronAttack","GLOBAL",2)
Global("UmarPlot","GLOBAL",0)
InPartySlot(LastTalkedToBy,0)
~ THEN BEGIN 122 // from:
  SAY #38523 /* ~I am relieved, my <PRO_LADYLORD>! You have saved us again! And Madulf and his friends kept their word... they repelled the first wave, before you arrived.~ */
  IF ~  !Dead("Atta")
~ THEN GOTO 123
  IF ~  Dead("Atta")
~ THEN DO ~SetGlobal("RangerProtector","GLOBAL",3)
SetGlobalTimer("UmarAssault","GLOBAL",FIVE_DAYS)
~ GOTO 124
END

IF ~~ THEN BEGIN 123 // from: 122.0
  SAY #38524 /* ~And he saved little Atta. This changes my mind about him, and others in the village will feel the same. We are blessed to have him, and you, as protectors.~ */
  IF ~~ THEN DO ~AddexperienceParty(25000)
EraseJournalEntry(2971)
EraseJournalEntry(2972)
EraseJournalEntry(2973)
SetGlobal("RangerProtector","GLOBAL",3)
SetGlobalTimer("UmarAssault","GLOBAL",FIVE_DAYS)
~ SOLVED_JOURNAL #2975 /* ~Ranger-Protector of the Umar Hills

I have saved Imnesvale from a marauding band of orcs that came down from the hills. Madulf the ogre has, it seems, lived up to his original bargain and did his best to protect the town.~ */ EXIT
END

IF ~~ THEN BEGIN 124 // from: 122.1
  SAY #38525 /* ~Well... this changes my mind about him, and I hope others in the village will feel the same. We are blessed, truly, to have him... and you... as our protectors.~ */
  IF ~~ THEN DO ~AddexperienceParty(20000)
EraseJournalEntry(2971)
EraseJournalEntry(2972)
EraseJournalEntry(2973)
SetGlobal("RangerProtector","GLOBAL",3)
SetGlobalTimer("UmarAssault","GLOBAL",FIVE_DAYS)
~ SOLVED_JOURNAL #2975 /* ~Ranger-Protector of the Umar Hills

I have saved Imnesvale from a marauding band of orcs that came down from the hills. Madulf the ogre has, it seems, lived up to his original bargain and did his best to protect the town.~ */ EXIT
END

IF WEIGHT #28 /* Triggers after states #: 144 128 even though they appear after this state */
~  Global("RangerProtector","GLOBAL",2)
Global("OgronAttack","GLOBAL",4)
Global("UmarPlot","GLOBAL",0)
InPartySlot(LastTalkedToBy,0)
~ THEN BEGIN 125 // from:
  SAY #38526 /* ~I am very relieved, my <PRO_LADYLORD>! You have saved us yet again! Truly we are blessed to have you as our ranger and protector!~ */
  IF ~~ THEN DO ~AddexperienceParty(20000)
EraseJournalEntry(2971)
EraseJournalEntry(2972)
EraseJournalEntry(2973)
SetGlobal("RangerProtector","GLOBAL",3)
SetGlobalTimer("UmarAssault","GLOBAL",FIVE_DAYS)
~ SOLVED_JOURNAL #2993 /* ~Ranger-Protector of the Umar Hills

Imnesvale was threatened by a clan of orcs that had come down from the hills, but I was able to repel them and save the village.~ */ EXIT
END

IF ~~ THEN BEGIN 126 // from: 117.0
  SAY #38527 /* ~We had to call the Knights of the Most Noble Order of the Radiant Heart to help... but they arrived too late to save many. You could have done much to prevent it.~ */
  IF ~~ THEN DO ~EraseJournalEntry(2939)
EraseJournalEntry(2971)
EraseJournalEntry(2972)
EraseJournalEntry(2973)
SetGlobal("MinisterScold","LOCALS",1)
~ SOLVED_JOURNAL #2996 /* ~Ranger-Protector of the Umar Hills

I did not arrive at the Umar Hills quickly enough to help them with their attack by orcs. The villagers were forced to call on the Order of the Radiant Heart to save them, and the mayor has stripped me of the position and the use of the cabin.~ */ GOTO 127
END

IF ~~ THEN BEGIN 127 // from: 117.1 126.0
  SAY #38528 /* ~You are not welcome here, any longer, and the cabin is no longer yours to occupy. I think it would be best if you just left.~ */
  IF ~~ THEN EXIT
END

IF WEIGHT #0 ~  Global("ogrealliance","GLOBAL",1)
!Dead("Madulf")
Global("lloydmadealliance","LOCALS",0)
~ THEN BEGIN 128 // from:
  SAY #42855 /* ~Well... I've spoken with the, er... with Madulf. They just want to live in peace, and in exchange, we'll have someone to protect us.~ */
  IF ~~ THEN DO ~SetGlobal("lloydmadealliance","LOCALS",1)
~ GOTO 129
END

IF ~~ THEN BEGIN 129 // from: 128.0
  SAY #42861 /* ~And the... the merchants are looking forward to it, too. Madulf wants to come to town to purchase, ah, supplies and things. That should be quite a sight!~ */
  IF ~~ THEN GOTO 130
END

IF ~~ THEN BEGIN 130 // from: 129.0
  SAY #42862 /* ~But... thank you, <CHARNAME>. I wouldn't have thought of... negotiating... with those creatures. This will be better for Imnesvale all around.~ */
  IF ~  OR(2)
!Dead("SHADEL")
Global("villagesaved","GLOBAL",1)
~ THEN DO ~EraseJournalEntry(2118)
EraseJournalEntry(19272)
~ SOLVED_JOURNAL #6288 /* ~Madulf and the village make an arrangement

A peaceful arrangement has been set up between Madulf and his fellow deserters and the village of Imnesvale. The deserters will protect the village, and the village will allow them to live in peace and perhaps even trade with them once in a while. Overall, a satisfactory arrangement.~ */ EXIT
  IF ~  Dead("SHADEL")
Global("villagesaved","GLOBAL",0)
OR(3)
!InParty("Mazzy")
Dead("Mazzy")
!See("Mazzy")
~ THEN DO ~EraseJournalEntry(2118)
EraseJournalEntry(19272)
~ SOLVED_JOURNAL #6288 /* ~Madulf and the village make an arrangement

A peaceful arrangement has been set up between Madulf and his fellow deserters and the village of Imnesvale. The deserters will protect the village, and the village will allow them to live in peace and perhaps even trade with them once in a while. Overall, a satisfactory arrangement.~ */ GOTO 148
  IF ~  Dead("SHADEL")
Global("villagesaved","GLOBAL",0)
InParty("Mazzy")
!Dead("Mazzy")
See("Mazzy")
~ THEN DO ~EraseJournalEntry(2118)
EraseJournalEntry(19272)
~ SOLVED_JOURNAL #6288 /* ~Madulf and the village make an arrangement

A peaceful arrangement has been set up between Madulf and his fellow deserters and the village of Imnesvale. The deserters will protect the village, and the village will allow them to live in peace and perhaps even trade with them once in a while. Overall, a satisfactory arrangement.~ */ GOTO 147
END

IF ~~ THEN BEGIN 131 // from:
  SAY #43671 /* ~Oh, <CHARNAME>, I shall have someone go to Merella's cabin... uh, YOUR cabin... and clean and stock it with things the grateful townsfolk will offer.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 132 // from: 137.0
  SAY #46057 /* ~Or go north from here to the river and find that Madulf and his beasts. I have little doubt that they are responsible for all of this, but we must be sure!~ */
  IF ~~ THEN GOTO 133
END

IF ~~ THEN BEGIN 133 // from: 132.0
  SAY #46058 /* ~I am relieved you have decided to help us. You have the run of the village, my <PRO_LADYLORD>. If you... need anything else... do not hesitate to come to me.~ */
  IF ~  !IfValidForPartyDialogue("Minsc")
~ THEN EXIT
  IF ~  IfValidForPartyDialogue("Minsc")
~ THEN EXTERN ~MINSCJ~ 229
END

IF ~~ THEN BEGIN 134 // from: 12.0
  SAY #46061 /* ~Several men went to her cabin southwest of the village... and they found no sign of her. It is not like her to be absent for so long. I... I fear the worst.~ */
  IF ~~ THEN GOTO 135
END

IF ~~ THEN BEGIN 135 // from: 134.0
  SAY #46062 /* ~Soon after, shepherds and farmers from the outlying holds began disappearing. People heard strange noises at night... and we have no ranger to turn to!~ */
  IF ~~ THEN GOTO 13
END

IF ~~ THEN BEGIN 136 // from:
  SAY #46064 /* ~I am trying to do something! I just... Everyone remain calm! Panic will not help! I... I am going to return to my home now. Everyone, go home... please...~ */
  IF ~~ THEN DO ~SetGlobal("CrowdDisperse","AR1100",1)
SetGlobal("UmarCut","Global",1)
~ UNSOLVED_JOURNAL #15722 /* ~Investigate the deaths in the Umar Hills

I reached Imnesvale in the Umar Hills and witnessed a gathering of panicky folk being addressed by the mayor. Apparently, there have been killings that no one knows the cause of. A band of adventurers was sent out previously, but they have not returned. The mayor tried to get everyone to calm down and return to their homes, before returning to his own just northeast of the village square.~ */ EXIT
END

IF ~~ THEN BEGIN 137 // from: 22.0
  SAY #46065 /* ~Her cabin is west of the village, in the valley. It... it should not be hard to find. There are other, older cabins in the hills... abandoned for many years.~ */
  IF ~~ THEN GOTO 132
END

IF ~~ THEN BEGIN 138 // from: 21.3 139.2
  SAY #49518 /* ~Well, I never! This sort of bluster is not welcome here. If you don't like the pay, don't take the job. Come back when you've found a bit of civility.~ */
  IF ~  !IfValidForPartyDialogue("Keldorn")
!IfValidForPartyDialogue("Aerie")
!IfValidForPartyDialogue("Nalia")
!IfValidForPartyDialogue("Korgan")
~ THEN EXIT
  IF ~  IfValidForPartyDialogue("Keldorn")
~ THEN EXTERN ~KELDORJ~ 223
  IF ~  !IfValidForPartyDialogue("Keldorn")
IfValidForPartyDialogue("Aerie")
~ THEN EXTERN ~AERIEJ~ 168
  IF ~  !IfValidForPartyDialogue("Keldorn")
!IfValidForPartyDialogue("Aerie")
IfValidForPartyDialogue("Nalia")
~ THEN EXTERN ~NALIAJ~ 290
  IF ~  !IfValidForPartyDialogue("Keldorn")
!IfValidForPartyDialogue("Aerie")
!IfValidForPartyDialogue("Nalia")
IfValidForPartyDialogue("Korgan")
~ THEN EXTERN ~KORGANJ~ 163
END

IF ~~ THEN BEGIN 139 // from: 21.2
  SAY #49519 /* ~This is a... selfish way of doing business. I suppose things are done differently in the city. Very well, I am authorized to offer you 300 gold coins in advance.~ */
  IF ~  Global("ministertoldkillings","GLOBAL",0)
~ THEN REPLY #49520 /* ~It is hardly an appropriate amount, but it shall have to do. You should tell me what is going on.~ */ DO ~GiveGoldForce(300)
SetGlobal("MayorPay","GLOBAL",1)
~ GOTO 11
  IF ~  Global("ministertoldkillings","GLOBAL",1)
~ THEN REPLY #59549 /* ~It is hardly an appropriate amount, but it shall have to do.~ */ DO ~GiveGoldForce(300)
SetGlobal("MayorPay","GLOBAL",1)
~ GOTO 22
  IF ~~ THEN REPLY #49521 /* ~What an insult! I am a highly regarded adventurer! I should hardly be expected to wallow about in the countryside filth for a mere 300 gold!~ */ GOTO 138
END

IF ~~ THEN BEGIN 140 // from: 31.2
  SAY #49558 /* ~I suppose that our business is done. We thank you for your services, mercenary though they were. I would appreciate it if you left now. I have paid you.~ */
  IF ~~ THEN REPLY #49560 /* ~Not so fast. The money you gave me before was an advance only. I expect more than an aged suit of armor. Pay me now before I become angry.~ */ GOTO 141
  IF ~~ THEN REPLY #49564 /* ~No need to get angry. Asking for payment in advance is a standard practice, and you must admit that I am capable.~ */ GOTO 142
END

IF ~~ THEN BEGIN 141 // from: 140.0
  SAY #49566 /* ~We are but a poor village. Have you no mercy? I have given the most valuable thing that I own.~ */
  IF ~  !IfValidForPartyDialogue("Keldorn")
!IfValidForPartyDialogue("Mazzy")
!IfValidForPartyDialogue("Aerie")
~ THEN REPLY #49569 /* ~I wouldn't want to leave you destitute. I will leave.~ */ GOTO 142
  IF ~  !IfValidForPartyDialogue("Keldorn")
!IfValidForPartyDialogue("Mazzy")
!IfValidForPartyDialogue("Aerie")
~ THEN REPLY #49570 /* ~The village would be doomed without me. Give me what I want or suffer the consequences.~ */ GOTO 143
  IF ~  IfValidForPartyDialogue("Keldorn")
~ THEN EXTERN ~KELDORJ~ 224
  IF ~  !IfValidForPartyDialogue("Keldorn")
IfValidForPartyDialogue("Mazzy")
~ THEN EXTERN ~MAZZYJ~ 184
  IF ~  !IfValidForPartyDialogue("Keldorn")
!IfValidForPartyDialogue("Mazzy")
IfValidForPartyDialogue("Aerie")
~ THEN EXTERN ~AERIEJ~ 169
END

IF ~~ THEN BEGIN 142 // from: 140.1 141.0
  SAY #49571 /* ~Very well. I don't mean to be rude. Things are not done with such abruptness and selfishness in our town. Thank you and goodbye.~ */
  IF ~~ THEN DO ~AddexperienceParty(25000)
~ EXIT
END

IF ~~ THEN BEGIN 143 // from: 141.1
  SAY #49574 /* ~You... you are a cruel <PRO_MANWOMAN>. I will pay. Here, this is every penny that I have. Just leave town and don't hurt anyone. Please...~ */
  IF ~~ THEN DO ~ReputationInc(-1)
GiveGoldForce(267)
SetGlobal("MayorPay","GLOBAL",2)
AddexperienceParty(25000)
~ EXIT
END

IF WEIGHT #8 ~  Global("MayorPay","GLOBAL",2)
Global("VillageSaved","GLOBAL",1)
~ THEN BEGIN 144 // from:
  SAY #49585 /* ~Please leave us alone. We don't want any trouble, and I've already given you everything of value that I own.~ */
  IF ~  OR(3)
!Global("ogrealliance","GLOBAL",0)
!Global("MadulfJob","GLOBAL",1)
Dead("Madulf")
~ THEN EXIT
  IF ~  Global("ogrealliance","GLOBAL",0)
Global("MadulfJob","GLOBAL",1)
!Dead("Madulf")
~ THEN REPLY #61929 /* ~Actually, Madulf sent me with a proposition... he and his people will provide protection for the village in exchange for peaceful relations and a bit of trade.~ */ GOTO 59
END

IF ~~ THEN BEGIN 145 // from:
  SAY #50912 /* ~I shall return in a few hours, perhaps longer if the talks with Madulf go well. Come and talk to me then.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 146 // from: 18.6
  SAY #59550 /* ~And I'm afraid that is about all there is to know, really, my <LADYLORD>.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 147 // from: 130.2
  SAY #61217 /* ~But that is little news beside what you have obviously been through. I... I see you have returned with none other than our halfling heroine! I am relieved to see you well, Mazzy.~ */
  IF ~~ THEN EXTERN ~MAZZYJ~ 88
END

IF ~~ THEN BEGIN 148 // from: 130.1
  SAY #61218 /* ~But... but I babble on so. My apologies. Was there aught that you needed, <CHARNAME>?~ */
  IF ~~ THEN REPLY #61219 /* ~I wished to tell you a Shade Lord was responsible. It had possessed the body of Merella, your ranger... who died once the shade was destroyed.~ */ GOTO 30
END

IF WEIGHT #29 ~  Global("RangerProtector","GLOBAL",2)
Global("MadulfOgronDone","GLOBAL",0)
OR(2)
Global("OgronAttack","GLOBAL",2)
Global("OgronAttack","GLOBAL",3)
Global("UmarPlot","GLOBAL",0)
InPartySlot(LastTalkedToBy,0)
!Dead("Atta")
~ THEN BEGIN 149 // from:
  SAY #61733 /* ~The ogrons have been stopped! Blessed <PRO_MANWOMAN>! But... but what has become of Madulf and Atta? Please, <CHARNAME>... go to the cave and find out! Quickly!~ */
  IF ~~ THEN EXIT
END

IF WEIGHT #30 ~  Global("RangerProtector","GLOBAL",2)
Global("MadulfOgronDone","GLOBAL",0)
OR(2)
Global("OgronAttack","GLOBAL",2)
Global("OgronAttack","GLOBAL",3)
Global("UmarPlot","GLOBAL",0)
InPartySlot(LastTalkedToBy,0)
Dead("Atta")
~ THEN BEGIN 150 // from:
  SAY #61734 /* ~The ogrons have been stopped! Blessed <PRO_MANWOMAN>! But... but what has become of Madulf? Please, <CHARNAME>... go to the cave and find out! Quickly!~ */
  IF ~~ THEN EXIT
END
