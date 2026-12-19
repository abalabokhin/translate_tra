// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : LLARSH.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~LLARSH~

IF ~True()
~ THEN BEGIN 0 // from:
  SAY #18915 /* ~Yes, what is it? Can't you see that I'm quite busy?~ */
  IF ~~ THEN REPLY #18916 /* ~Who are you?~ */ GOTO 2
  IF ~  Global("CDMetBigV","GLOBAL",0)
PartyHasItem("misc7m")
!InParty("Valygar")
!Dead("Valygar")~ THEN REPLY #18917 /* ~I have a letter here that I would like to ask a question about.~ */ GOTO 4
  IF ~  Global("CDMetBigV","GLOBAL",0)
Global("TolgerErwade","GLOBAL",1)~ THEN REPLY #18918 /* ~I need to ask you a question.~ */ GOTO 5
  IF ~~ THEN REPLY #18919 /* ~Oh... pardon me. I'll be going.~ */ GOTO 1
END

IF ~~ THEN BEGIN 1 // from: 0.3 2.3 4.1 5.1 6.3 9.2 18.2
  SAY #18920 /* ~Perfect.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 2 // from: 0.0
  SAY #18921 /* ~Hmph. Well, you can't be a local, that's for sure. You are looking at the official herald for Athkatla, keeper of family crests and records. Now beat it.~ */
  IF ~  Global("CDMetBigV","GLOBAL",0)
PartyHasItem("MISC7M")
!InParty("Valygar")
!Dead("Valygar")~ THEN REPLY #18922 /* ~Wait, I have something I need to ask you about.~ */ GOTO 4
  IF ~  Global("CDMetBigV","GLOBAL",0)
Global("TolgerErwade","GLOBAL",1)~ THEN REPLY #18924 /* ~Wait, I need to ask a question of you.~ */ GOTO 5
  IF ~~ THEN REPLY #18925 /* ~You needn't be rude. Somebody more inclined might take your head off.~ */ GOTO 3
  IF ~~ THEN REPLY #18926 /* ~All right, I'm going.~ */ GOTO 1
END

IF ~~ THEN BEGIN 3 // from: 2.2
  SAY #18927 /* ~Hah! I'm a rather important person, silly <GIRLBOY>. Try it and you'll have the entire guard to deal with. Now begone.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 4 // from: 0.1 2.0
  SAY #18928 /* ~Oh, what is it? Be quick.~ */
  IF ~~ THEN REPLY #18929 /* ~I have a letter from you to Valygar Corthala, mentioning taxes that are due on his property and land. I need to know where his land is.~ */ GOTO 6
  IF ~~ THEN REPLY #18930 /* ~Never mind, I'll be leaving.~ */ GOTO 1
END

IF ~~ THEN BEGIN 5 // from: 0.2 2.1 6.2 9.1
  SAY #18931 /* ~*sigh* Everyone always has questions, don't they? Fine. What is it?~ */
  IF ~~ THEN REPLY #18934 /* ~I understand one of the Cowled Wizards by the name of Tolgerias has been speaking to you. I would like to know what he wanted.~ */ GOTO 7
  IF ~~ THEN REPLY #18935 /* ~Never mind, I'll be going.~ */ GOTO 1
END

IF ~~ THEN BEGIN 6 // from: 4.0
  SAY #18936 /* ~Corthala... Corthala. Ah, yes, I do remember that. I can give you the information, but the fee will be 100 gold pieces.~ */
  IF ~~ THEN REPLY #18937 /* ~100 gold pieces?! That's outrageous!~ */ GOTO 9
  IF ~PartyGoldGT(99)
~ THEN REPLY #18938 /* ~Very well, here it is.~ */ DO ~TakePartyGold(100)
~ GOTO 10
  IF ~Global("TolgerErwade","GLOBAL",1)~ THEN REPLY #18939 /* ~Never mind that. I have another question I need to ask of you.~ */ GOTO 5
  IF ~~ THEN REPLY #18940 /* ~Never mind, I'll be going.~ */ GOTO 1
END

IF ~~ THEN BEGIN 7 // from: 5.0
  SAY #18941 /* ~A Cowled Wizard? Oh, HIM. Yes, I remember that one. Thinks he's all so important and so forth. Couldn't stand him.~ */
  IF ~~ THEN GOTO 8
END

IF ~~ THEN BEGIN 8 // from: 7.0
  SAY #18942 /* ~I keep telling him there are no more members of the Corthala family in existence besides the one. Simply refuses to agree, the fool.~ */
  IF ~!IsGabber("Valygar")
!IsValidForPartyDialog("Valygar")~ THEN REPLY #18943 /* ~Why would he want to know about the Corthala family?~ */ GOTO 12
  IF ~OR(2)
IsGabber("Valygar")
IsValidForPartyDialog("Valygar")~ THEN EXTERN ~VALYGARJ~ 120
END

IF ~~ THEN BEGIN 9 // from: 6.0
  SAY #18944 /* ~Well, that's the fee. Can't go around giving out information on Athkatla's families for free now, can I? Take it or leave it.~ */
  IF ~PartyGoldGT(99)
~ THEN REPLY #18945 /* ~I guess I'll have to take it. Here you go.~ */ DO ~TakePartyGold(100)
~ GOTO 10
  IF ~Global("TolgerErwade","GLOBAL",1)~ THEN REPLY #18947 /* ~Let me ask you another question, then.~ */ GOTO 5
  IF ~~ THEN REPLY #18948 /* ~I'll have to leave it, then.~ */ GOTO 1
END

IF ~~ THEN BEGIN 10 // from: 6.1 9.0
  SAY #18949 /* ~Great, great. Let me flip through my files here... one second...~ */
  IF ~~ THEN GOTO 11
END

IF ~~ THEN BEGIN 11 // from: 10.0
  SAY #18950 /* ~Ah, yes. Hmm. I'd forgotten about that. Seems this Corthala family is related to the wizard Lavok. How dreadful.~ */
  IF ~~ THEN REPLY #18951 /* ~Lavok? Who is that?~ */ GOTO 14
  IF ~~ THEN REPLY #18952 /* ~Never mind that, tell me about the land.~ */ GOTO 15
END

IF ~~ THEN BEGIN 12 // from: 8.0
  SAY #18953 /* ~Oh, something about the necromancer Lavok from long ago, I think. He was looking for blood relatives; I have no idea why. That family was cursed, I tell you.~ */
  IF ~~ THEN GOTO 13
END

IF ~~ THEN BEGIN 13 // from: 12.0
  SAY #18954 /* ~One misfortune after another. Used to be one of the Great Families. Only that soldier fellow left, and he inherited only a house and some land outside the city. Tsk.~ */
  IF ~~ THEN REPLY #18955 /* ~Who is this Lavok?~ */ GOTO 17
  IF ~~ THEN REPLY #19050 /* ~Yes, yes, I know... Valygar is his name. What is this about land outside the city?~ */ GOTO 15
END

IF ~~ THEN BEGIN 14 // from: 11.0 15.0
  SAY #19051 /* ~Lavok, yes. Powerful sorcerer or some such from about five centuries ago. Has something to do with that big silver sphere that appeared in the slums, if you haven't seen it.~ */
  IF ~~ THEN REPLY #19126 /* ~I see. Tell me about the land, then.~ */ UNSOLVED_JOURNAL #23371 /* ~The hunt for Valygar Corthala

The clerk at the government building mentioned something about a connection between Valygar Corthala and an ancient sorcerer named Lavok that existed five centuries ago. He wasn't sure of the story, but thought it might have something to do with the huge sphere in the Slums District. Certainly something that might interest the Cowled Wizards...~ */ GOTO 15
  IF ~~ THEN REPLY #19127 /* ~Thanks for the information.~ */ UNSOLVED_JOURNAL #23371 /* ~The hunt for Valygar Corthala

The clerk at the government building mentioned something about a connection between Valygar Corthala and an ancient sorcerer named Lavok that existed five centuries ago. He wasn't sure of the story, but thought it might have something to do with the huge sphere in the Slums District. Certainly something that might interest the Cowled Wizards...~ */ GOTO 16
END

IF ~~ THEN BEGIN 15 // from: 11.1 13.1 14.0 18.0
  SAY #19052 /* ~Hmm. According to the files here, the Corthala family has a wee bit of land in the Umar Hills area. Dreadful area. Likely isn't worth much, all forested up as it is.~ */
  IF ~~ THEN REPLY #19125 /* ~Tell me about this Lavok.~ */ DO ~RevealAreaOnMap("AR1100")~ UNSOLVED_JOURNAL #20453 /* ~The hunt for Valygar Corthala

The clerk, Llarsh, mentioned that the Corthala family owns land in the Umar Hills.~ */ GOTO 14
  IF ~~ THEN REPLY #19128 /* ~Umar Hills, you say? Thanks for the information.~ */ DO ~RevealAreaOnMap("AR1100")~ UNSOLVED_JOURNAL #20453 /* ~The hunt for Valygar Corthala

The clerk, Llarsh, mentioned that the Corthala family owns land in the Umar Hills.~ */ GOTO 16
END

IF ~~ THEN BEGIN 16 // from: 14.1 15.1 17.1
  SAY #19130 /* ~Yeah, whatever. I'm still a busy man, so beat it.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 17 // from: 13.0 18.1
  SAY #19131 /* ~Lavok, yes. Powerful sorcerer or some-such from about five centuries ago. Has something to do with that big, black sphere that appeared in the slums, if you haven't seen it.~ */
  IF ~~ THEN REPLY #19149 /* ~I see. You mentioned something about the family having land outside the city... can you tell me where that is?~ */ UNSOLVED_JOURNAL #23371 /* ~The hunt for Valygar Corthala

The clerk at the government building mentioned something about a connection between Valygar Corthala and an ancient sorcerer named Lavok that existed five centuries ago. He wasn't sure of the story, but thought it might have something to do with the huge sphere in the Slums District. Certainly something that might interest the Cowled Wizards...~ */ GOTO 18
  IF ~~ THEN REPLY #19256 /* ~Well, thanks for the information.~ */ UNSOLVED_JOURNAL #23371 /* ~The hunt for Valygar Corthala

The clerk at the government building mentioned something about a connection between Valygar Corthala and an ancient sorcerer named Lavok that existed five centuries ago. He wasn't sure of the story, but thought it might have something to do with the huge sphere in the Slums District. Certainly something that might interest the Cowled Wizards...~ */ GOTO 16
END

IF ~~ THEN BEGIN 18 // from: 17.0
  SAY #19134 /* ~I can look it up. It'll cost you 100 gp, though.~ */
  IF ~PartyGoldGT(99)
~ THEN REPLY #19139 /* ~Very well, then. Here it is.~ */ DO ~TakePartyGold(100)
~ GOTO 15
  IF ~~ THEN REPLY #19143 /* ~Tell me about this Lavok, then, instead.~ */ GOTO 17
  IF ~~ THEN REPLY #19146 /* ~Never mind, I'll be going.~ */ GOTO 1
END

IF ~~ THEN BEGIN 19 // from:
  SAY #60934 /* ~You may think I don't know where this is going, but you're wrong. I'll not stand here and be made the victim of a snappy comeback. Begone, louts, all of you.~ */
  IF ~~ THEN DO ~EscapeArea()~ EXIT
END
