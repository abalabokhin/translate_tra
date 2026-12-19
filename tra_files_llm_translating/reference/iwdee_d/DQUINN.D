// creator  : /tmp/.mount_NearInhFdnjM/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Icewind Dale Enhanced Edition
// resource : DQUINN.DLG
// source   : data/DLGFILE.bif
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~DQUINN~

IF ~  NumberOfTimesTalkedTo(0)
~ THEN BEGIN 0 // from:
  SAY #21776 /* ~Welcome, travelers, to the Golden Lodge, shrine to Waukeen. I am Grand Syndar Quinn Silverfinger... but my friends just call me Quinn. What can I do for you on this fine, chilly day?~ */
  IF ~~ THEN REPLY #21777 /* ~What do you do here?~ */ GOTO 1
  IF ~~ THEN REPLY #21778 /* ~Could you provide me with healing services?~ */ DO ~StartStore("Waukeen",LastTalkedToBy)
~ EXIT
  IF ~~ THEN REPLY #21662 /* ~What do you know about Lonelywood and the barbarian threat?~ */ GOTO 2
  IF ~~ THEN REPLY #21780 /* ~Nothing right now, Quinn. Farewell.~ */ EXIT
END

IF ~~ THEN BEGIN 1 // from: 0.0 8.0
  SAY #21781 /* ~Well, I do what all good priests of Waukeen do. I maintain relations with the craftsmen in town, monitor trade, and provide encouragement to enterprising businessmen.~ */
  IF ~  !Race(LastTalkedToBy,HALFLING)
!Class(LastTalkedToBy,CLERIC_ALL)
OR(2)
!Class(LastTalkedToBy,PALADIN_ALL)
Kit(LastTalkedToBy,Blackguard)
~ THEN REPLY #21782 /* ~Is it common for halflings to become priests of Waukeen?~ */ GOTO 3
  IF ~  OR(2)
Class(LastTalkedToBy,CLERIC_ALL)
Race(LastTalkedToBy,HALFLING)
~ THEN REPLY #21783 /* ~Isn't Icewind Dale an odd place for a temple to Waukeen?~ */ GOTO 4
  IF ~  !Race(LastTalkedToBy,HALFLING)
Class(LastTalkedToBy,PALADIN_ALL)
!Kit(LastTalkedToBy,Blackguard)
~ THEN REPLY #21783 /* ~Isn't Icewind Dale an odd place for a temple to Waukeen?~ */ GOTO 4
  IF ~  Global("Tybald_Work","GLOBAL",1)
Global("Quinn_Tybald","GLOBAL",0)
~ THEN REPLY #21872 /* ~I was speaking to the cooper, Tybald Dunn. It seems to me his business could use some encouragement.~ */ DO ~SetGlobal("Quinn_Tybald","GLOBAL",1)
~ GOTO 9
  IF ~~ THEN REPLY #21778 /* ~Could you provide me with healing services?~ */ DO ~StartStore("Waukeen",LastTalkedToBy)
~ EXIT
  IF ~~ THEN REPLY #21662 /* ~What do you know about Lonelywood and the barbarian threat?~ */ GOTO 2
  IF ~~ THEN REPLY #21787 /* ~Interesting. Farewell, Quinn.~ */ EXIT
END

IF ~~ THEN BEGIN 2 // from: 0.2 1.5 3.2 4.2 8.3
  SAY #21788 /* ~Hrmph. Not much. All I know is that buffoon of a man, Baldemar, is probably handling the situation with the political grace of a walrus.~ */
  IF ~~ THEN REPLY #21789 /* ~Why do you believe that?~ */ GOTO 5
  IF ~~ THEN REPLY #21778 /* ~Could you provide me with healing services?~ */ DO ~StartStore("Waukeen",LastTalkedToBy)
~ EXIT
  IF ~~ THEN REPLY #21791 /* ~Thank you, Quinn. Farewell.~ */ EXIT
END

IF ~~ THEN BEGIN 3 // from: 1.0
  SAY #21792 /* ~No, it is actually quite rare. I joined the church because, unlike my plump kin, I have the ambition and dedication to succeed at business. I was quite successful at the Goldenspires in Amn.~ */
  IF ~~ THEN REPLY #21793 /* ~Why did you found a shrine in Lonelywood?~ */ GOTO 4
  IF ~~ THEN REPLY #21778 /* ~Could you provide me with healing services?~ */ DO ~StartStore("Waukeen",LastTalkedToBy)
~ EXIT
  IF ~~ THEN REPLY #21662 /* ~What do you know about Lonelywood and the barbarian threat?~ */ GOTO 2
  IF ~~ THEN REPLY #21791 /* ~Thank you, Quinn. Farewell.~ */ EXIT
END

IF ~~ THEN BEGIN 4 // from: 1.1 1.2 3.0
  SAY #21797 /* ~Icewind Dale is one of the most remote areas in Faerûn. I felt it was my challenge and duty to bring trade and commerce to this desolate place. I see a golden future in these icy wastes.~ */
  IF ~~ THEN REPLY #21778 /* ~Could you provide me with healing services?~ */ DO ~StartStore("Waukeen",LastTalkedToBy)
~ EXIT
  IF ~  Global("Tybald_Work","GLOBAL",1)
Global("Quinn_Tybald","GLOBAL",0)
~ THEN REPLY #21872 /* ~I was speaking to the cooper, Tybald Dunn. It seems to me his business could use some encouragement.~ */ DO ~SetGlobal("Quinn_Tybald","GLOBAL",1)
~ GOTO 9
  IF ~~ THEN REPLY #21662 /* ~What do you know about Lonelywood and the barbarian threat?~ */ GOTO 2
  IF ~~ THEN REPLY #21791 /* ~Thank you, Quinn. Farewell.~ */ EXIT
END

IF ~~ THEN BEGIN 5 // from: 2.0
  SAY #21801 /* ~Baldemar is a country-grown man, simple as dirt. He likes to think he's above everyone else because he's got some coin. Someday I'd like to see a smart halfling come in here and show these bumpkins a thing or two about how to run a small town.~ */
  IF ~  Class(LastTalkedToBy,DRUID_ALL)
!Class(LastTalkedToBy,SHAMAN)
~ THEN REPLY #21802 /* ~There's nothing wrong with being simple as dirt. Without soil, we wouldn't be here.~ */ GOTO 6
  IF ~  Class(LastTalkedToBy,RANGER_ALL)
~ THEN REPLY #21802 /* ~There's nothing wrong with being simple as dirt. Without soil, we wouldn't be here.~ */ GOTO 6
  IF ~  Class(LastTalkedToBy,PALADIN_ALL)
!Kit(LastTalkedToBy,Blackguard)
~ THEN REPLY #21804 /* ~There is humility in simplicity, Quinn.~ */ GOTO 7
  IF ~  Class(LastTalkedToBy,CLERIC_ALL)
~ THEN REPLY #21804 /* ~There is humility in simplicity, Quinn.~ */ GOTO 7
  IF ~~ THEN REPLY #21778 /* ~Could you provide me with healing services?~ */ DO ~StartStore("Waukeen",LastTalkedToBy)
~ EXIT
  IF ~~ THEN REPLY #21791 /* ~Thank you, Quinn. Farewell.~ */ EXIT
END

IF ~~ THEN BEGIN 6 // from: 5.0 5.1
  SAY #21808 /* ~Oh, I wasn't speaking *literally*. He's just an idiot, that's all. He likes to think he's important, but he's just the representative of the smallest of the Ten Towns. Marketplaces in Amn dwarf this burg.~ */
  IF ~~ THEN REPLY #21778 /* ~Could you provide me with healing services?~ */ DO ~StartStore("Waukeen",LastTalkedToBy)
~ EXIT
  IF ~~ THEN REPLY #21791 /* ~Thank you, Quinn. Farewell.~ */ EXIT
END

IF ~~ THEN BEGIN 7 // from: 5.2 5.3
  SAY #21811 /* ~You're right, but Baldemar's certainly not humble. He's just a dolt. He likes to think he's important, but he's only the representative of the smallest of the Ten Towns. Marketplaces in Amn dwarf this burg.~ */
  IF ~~ THEN REPLY #21778 /* ~Could you provide me with healing services?~ */ DO ~StartStore("Waukeen",LastTalkedToBy)
~ EXIT
  IF ~~ THEN REPLY #21791 /* ~Thank you, Quinn. Farewell.~ */ EXIT
END

IF ~  NumTimesTalkedToGT(0)
~ THEN BEGIN 8 // from:
  SAY #21814 /* ~Welcome back to the Golden Lodge, my friend. What can I do for you?~ */
  IF ~~ THEN REPLY #21777 /* ~What do you do here?~ */ GOTO 1
  IF ~~ THEN REPLY #21778 /* ~Could you provide me with healing services?~ */ DO ~StartStore("Waukeen",LastTalkedToBy)
~ EXIT
  IF ~  Global("Tybald_Work","GLOBAL",1)
Global("Quinn_Tybald","GLOBAL",0)
~ THEN REPLY #21872 /* ~I was speaking to the cooper, Tybald Dunn. It seems to me his business could use some encouragement.~ */ DO ~SetGlobal("Quinn_Tybald","GLOBAL",1)
~ GOTO 9
  IF ~~ THEN REPLY #21662 /* ~What do you know about Lonelywood and the barbarian threat?~ */ GOTO 2
  IF ~~ THEN REPLY #21780 /* ~Nothing right now, Quinn. Farewell.~ */ EXIT
END

IF ~~ THEN BEGIN 9 // from: 1.3 4.1 8.2
  SAY #21873 /* ~Ah, Tybald Dunn! Yes, I was meaning to speak to him. I've heard that Targos to the south is making plans to expand their shipping trade. They would undoubtedly be in need of skilled coopers.~ */
  IF ~~ THEN REPLY #18582 /* ~I'm sure he'll appreciate the advice. Before I go, could you provide me with healing services?~ */ DO ~StartStore("Waukeen",LastTalkedToBy)
AddJournalEntry(34112,QUEST)
~ EXIT
  IF ~~ THEN REPLY #21874 /* ~I'll mention it to him, Quinn. Farewell.~ */ DO ~AddJournalEntry(34112,QUEST)
~ EXIT
END
