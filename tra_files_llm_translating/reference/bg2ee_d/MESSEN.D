// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : MESSEN.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~MESSEN~

IF ~NumTimesTalkedTo(0)~ THEN BEGIN 0 // from:
  SAY #16989 /* ~Oh, hullo, can I help you? Actually... hmmmn... perhaps you can help me.~ */
  IF ~~ THEN REPLY #16990 /* ~Help you? Who are you, and what do you mean?~ */ GOTO 2
  IF ~~ THEN REPLY #16991 /* ~I've no interest in speaking to you at the moment. Excuse me.~ */ GOTO 1
END

IF ~~ THEN BEGIN 1 // from: 0.1 2.2 4.4 5.5 6.3 8.4
  SAY #16992 /* ~Well, that's unfortunate. Perhaps another time, then.~ */
  IF ~~ THEN DO ~SetGlobal("TMAcceptance","GLOBAL",0)~ EXIT
END

IF ~~ THEN BEGIN 2 // from: 0.0 11.0
  SAY #16993 /* ~I am a messenger sent by the High Merchant of Trademeet to find someone to help our town. You look like adventurers... you might be just the sort of help we need.~ */
  IF ~~ THEN REPLY #16994 /* ~Who is this High Merchant?~ */ GOTO 4
  IF ~~ THEN REPLY #17001 /* ~What sort of trouble is this town in? What would I be expected to do?~ */ GOTO 5
  IF ~~ THEN REPLY #17002 /* ~I've no time to take on this sort of adventure. You'll have to excuse me.~ */ GOTO 1
  IF ~~ THEN REPLY #17003 /* ~Bah! More whining! Get lost!~ */ GOTO 3
END

IF ~~ THEN BEGIN 3 // from: 2.3 7.3
  SAY #17004 /* ~Well, I suppose I was mistaken, then. Sorry to have bothered you.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 4 // from: 2.0 5.1 6.0 8.0
  SAY #17006 /* ~He is Lord Logan Coprith, mayor and High Merchant of Trademeet. He's willing to offer a substantial reward for anyone who can help Trademeet out of its... difficulties.~ */
  IF ~OR(2)
!Global("chapter","GLOBAL",2)
!Global("ShadowWork","GLOBAL",1)~ THEN REPLY #17009 /* ~How much of a reward are we talking, here?~ */ GOTO 6
  IF ~Global("chapter","GLOBAL",2)
Global("ShadowWork","GLOBAL",1)~ THEN REPLY #46020 /* ~What is it worth? I need to save up enough coin to rescue a friend being held by the Cowled Wizards.~ */ GOTO 6
  IF ~~ THEN REPLY #17010 /* ~What kind of difficulties are you referring to?~ */ GOTO 5
  IF ~~ THEN REPLY #17011 /* ~Where is this town?~ */ GOTO 7
  IF ~~ THEN REPLY #17012 /* ~I'm not able to help out right now. Excuse me.~ */ GOTO 1
END

IF ~~ THEN BEGIN 5 // from: 2.1 4.2 6.1 12.0
  SAY #17007 /* ~The town is under attack by forest animals. The High Merchant thinks druids may be responsible, but we haven't the manpower to find them and stop it.~ */
  IF ~~ THEN REPLY #17019 /* ~Why would druids be attacking Trademeet? I've never heard of such a thing.~ */ GOTO 15
  IF ~~ THEN REPLY #17020 /* ~Who is this High Merchant you're talking about?~ */ GOTO 4
  IF ~OR(2)
!Global("chapter","GLOBAL",2)
!Global("ShadowWork","GLOBAL",1)~ THEN REPLY #17021 /* ~How much of a reward are we talking about, should I decide to help you out?~ */ GOTO 6
  IF ~Global("chapter","GLOBAL",2)
Global("ShadowWork","GLOBAL",1)~ THEN REPLY #46022 /* ~Is there a reward? I need to gather coin to aid a friend being held captive by the Cowled Wizards, you see.~ */ GOTO 6
  IF ~~ THEN REPLY #17022 /* ~Where is this town?~ */ GOTO 7
  IF ~~ THEN REPLY #17023 /* ~I don't think I can help you out right now. Excuse me.~ */ GOTO 1
END

IF ~~ THEN BEGIN 6 // from: 4.0 4.1 5.2 5.3 8.1 8.2 12.1
  SAY #17015 /* ~I'm not sure how much it is, but it will be a large one. Lord Logan is wealthy and desperate for some help, you see.~ */
  IF ~~ THEN REPLY #17026 /* ~Who is this Lord Logan again?~ */ GOTO 4
  IF ~~ THEN REPLY #17027 /* ~Tell me what help you need. Exactly what kind of trouble is this town in?~ */ GOTO 5
  IF ~~ THEN REPLY #17028 /* ~Where is this town?~ */ GOTO 7
  IF ~~ THEN REPLY #17029 /* ~Hm. I don't think I can help you right now. Excuse me.~ */ GOTO 1
END

IF ~~ THEN BEGIN 7 // from: 4.3 5.4 6.2 8.3
  SAY #17016 /* ~Here, I can show you on your map. Do you think you might be able to help us?~ */
  IF ~~ THEN REPLY #17030 /* ~Yes, I think I can. I've been known to deal with such things in the past.~ */ DO ~RevealAreaOnMap("AR2000")
~ GOTO 10
  IF ~~ THEN REPLY #17031 /* ~I don't know. I'll have to think about it.~ */ DO ~RevealAreaOnMap("AR2000")~ UNSOLVED_JOURNAL #54924 /* ~Animal trouble in Trademeet: Not interested

Flydian at the city gates was soliciting help for Trademeet. It's under an animal-based siege where druids are suspected. I told him I wasn't interested at this time.~ */ GOTO 9
  IF ~~ THEN REPLY #17033 /* ~I haven't the time right now. Excuse me.~ */ DO ~RevealAreaOnMap("AR2000")~ UNSOLVED_JOURNAL #54924 /* ~Animal trouble in Trademeet: Not interested

Flydian at the city gates was soliciting help for Trademeet. It's under an animal-based siege where druids are suspected. I told him I wasn't interested at this time.~ */ GOTO 9
  IF ~~ THEN REPLY #17034 /* ~No, I'm not interested.~ */ DO ~RevealAreaOnMap("AR2000")~ UNSOLVED_JOURNAL #54924 /* ~Animal trouble in Trademeet: Not interested

Flydian at the city gates was soliciting help for Trademeet. It's under an animal-based siege where druids are suspected. I told him I wasn't interested at this time.~ */ GOTO 3
END

IF ~~ THEN BEGIN 8 // from: 15.0
  SAY #17024 /* ~The townsfolk are growing angry, however, and Lord Logan wishes to resolve this before anything unfortunate occurs.~ */
  IF ~~ THEN REPLY #17040 /* ~Who is this Lord Logan you speak of?~ */ GOTO 4
  IF ~OR(2)
!Global("chapter","GLOBAL",2)
!Global("ShadowWork","GLOBAL",1)~ THEN REPLY #17041 /* ~Suppose I do decide to help you. How much compensation am I looking at?~ */ GOTO 6
  IF ~Global("chapter","GLOBAL",2)
Global("ShadowWork","GLOBAL",1)~ THEN REPLY #46024 /* ~Suppose I decide to help you. I need to gather coin to aid a friend being held by the Cowled Wizards... is there a reward involved?~ */ GOTO 6
  IF ~~ THEN REPLY #17042 /* ~Where is Trademeet?~ */ GOTO 7
  IF ~~ THEN REPLY #17043 /* ~I don't think I can help you right now. Excuse me.~ */ GOTO 1
END

IF ~~ THEN BEGIN 9 // from: 7.1 7.2 11.1
  SAY #17035 /* ~Well, I'll be here if you change your mind or if you need to ask any more questions. This is the first peace I've had since I left Trademeet. *sigh*~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 10 // from: 7.0
  SAY #17038 /* ~Excellent! I'll send word to Lord Logan to expect you. Thank you for your assistance.~ */
  IF ~!IsValidForPartyDialog("Minsc")
!IsValidForPartyDialog("Jan")
!IsValidForPartyDialog("Korgan")~ THEN DO ~SetGlobal("TMAcceptance","GLOBAL",1)
RevealAreaOnMap("AR2000")
EraseJournalEntry(54924)
EscapeArea()
~ UNSOLVED_JOURNAL #54895 /* ~Animal trouble in Trademeet

I have agreed to try and help Trademeet, which is southeast of Athkatla. They are suffering from a strange animal-based siege, and the local druids are suspected. High Merchant Lord Logan Coprith may have information for me.~ */ EXIT
  IF ~IsValidForPartyDialog("Minsc")~ THEN DO ~SetGlobal("TMAcceptance","GLOBAL",1)
RevealAreaOnMap("AR2000")
EraseJournalEntry(54924)
EscapeArea()
~ UNSOLVED_JOURNAL #54895 /* ~Animal trouble in Trademeet

I have agreed to try and help Trademeet, which is southeast of Athkatla. They are suffering from a strange animal-based siege, and the local druids are suspected. High Merchant Lord Logan Coprith may have information for me.~ */ EXTERN ~MINSCJ~ 79
  IF ~!IsValidForPartyDialog("Minsc")
IsValidForPartyDialog("Jan")~ THEN DO ~SetGlobal("TMAcceptance","GLOBAL",1)
RevealAreaOnMap("AR2000")
EraseJournalEntry(54924)
EscapeArea()
~ UNSOLVED_JOURNAL #54895 /* ~Animal trouble in Trademeet

I have agreed to try and help Trademeet, which is southeast of Athkatla. They are suffering from a strange animal-based siege, and the local druids are suspected. High Merchant Lord Logan Coprith may have information for me.~ */ EXTERN ~JANJ~ 87
  IF ~!IsValidForPartyDialog("Minsc")
!IsValidForPartyDialog("Jan")
IsValidForPartyDialog("Korgan")~ THEN DO ~SetGlobal("TMAcceptance","GLOBAL",1)
RevealAreaOnMap("AR2000")
EraseJournalEntry(54924)
EscapeArea()
~ UNSOLVED_JOURNAL #54895 /* ~Animal trouble in Trademeet

I have agreed to try and help Trademeet, which is southeast of Athkatla. They are suffering from a strange animal-based siege, and the local druids are suspected. High Merchant Lord Logan Coprith may have information for me.~ */ EXTERN ~KORGANJ~ 51
END

IF ~True()
Global("TMAcceptance","GLOBAL",0)~ THEN BEGIN 11 // from:
  SAY #17044 /* ~Eh? Er, hello again. Changed your mind, have you?~ */
  IF ~~ THEN REPLY #17045 /* ~I'm not sure. Tell me again who you are and what you're doing here.~ */ GOTO 2
  IF ~~ THEN REPLY #17047 /* ~No, not yet. Excuse me.~ */ GOTO 9
END

IF ~True()
Global("TMAcceptance","GLOBAL",1)~ THEN BEGIN 12 // from:
  SAY #17048 /* ~Ah! Hello again! Should you not be on your way to Trademeet, my friend?~ */
  IF ~~ THEN REPLY #17049 /* ~I need you to tell me again what is going on there.~ */ GOTO 5
  IF ~~ THEN REPLY #17050 /* ~How much is the reward, should I decide to help you out?~ */ GOTO 6
  IF ~~ THEN REPLY #17051 /* ~Yes, excuse me.~ */ GOTO 13
  IF ~~ THEN REPLY #17055 /* ~Actually, I've changed my mind. I can't help you out.~ */ GOTO 14
END

IF ~~ THEN BEGIN 13 // from: 12.2
  SAY #17057 /* ~Excellent news. Then I can stay and enjoy the ale of this marvelous place.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 14 // from: 12.3
  SAY #17058 /* ~Oh, that is unfortunate. Hm. Well, I'll send word, I suppose. Do let me know if you change your mind. The town really does need someone like you.~ */
  IF ~~ THEN DO ~SetGlobal("TMAcceptance","GLOBAL",0)~ EXIT
END

IF ~~ THEN BEGIN 15 // from: 5.0
  SAY #39401 /* ~Nobody knows why we're being attacked... we've done nothing to deserve this. We're not even positive the druids are responsible. They've never done anything like this before.~ */
  IF ~!IsValidForPartyDialog("Jaheira")~ THEN GOTO 8
  IF ~IsValidForPartyDialog("Jaheira")~ THEN EXTERN ~JAHEIRAJ~ 326
END
