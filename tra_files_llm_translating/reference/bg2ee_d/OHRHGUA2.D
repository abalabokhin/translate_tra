// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : OHRHGUA2.DLG
// source   : data/Rasaad.bif
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~OHRHGUA2~

IF ~  NumberOfTimesTalkedTo(0)
Global("OHR_TEMPLE_PASS","LOCALS",0)
~ THEN BEGIN 0 // from:
  SAY #79022 /* ~Halt! What's your business here?~ */
  IF ~~ THEN REPLY #79023 /* ~I seek truth in both shadows and the light.~ */ GOTO 1
  IF ~~ THEN REPLY #79024 /* ~I've come to join the Twofold Trust.~ */ GOTO 18
  IF ~  Global("OHR_CULT_PASSW","GLOBAL",1)
~ THEN REPLY #79025 /* ~The brightest light casts the darkest shadow.~ */ GOTO 22
  IF ~~ THEN REPLY #79026 /* ~I have an appointment with Collus Darathon.~ */ GOTO 5
END

IF ~~ THEN BEGIN 1 // from: 0.0
  SAY #79027 /* ~Many do.~ */
  IF ~~ THEN REPLY #79028 /* ~Is this not the Temple of the Twofold Goddess?~ */ GOTO 3
  IF ~~ THEN REPLY #79029 /* ~I would become a part of the Twofold Trust.~ */ GOTO 18
  IF ~~ THEN REPLY #79030 /* ~And many fail. But I will not.~ */ GOTO 2
END

IF ~~ THEN BEGIN 2 // from: 1.2
  SAY #79031 /* ~Boastful words will serve you ill in this place, <PRO_RACE>.~ */
  IF ~~ THEN GOTO 18
  IF ~  IfValidForPartyDialogue("VICONIA")
~ THEN EXTERN ~VICONIJ~ 300
END

IF ~~ THEN BEGIN 3 // from: 1.0
  SAY #79032 /* ~It is.~ */
  IF ~~ THEN REPLY #79033 /* ~May I enter?~ */ GOTO 7
  IF ~~ THEN REPLY #79034 /* ~Not exactly a talkative sort, are you?~ */ GOTO 4
  IF ~~ THEN REPLY #79035 /* ~Then stand aside.~ */ GOTO 7
END

IF ~~ THEN BEGIN 4 // from: 3.1
  SAY #79036 /* ~I can be, when I've something to say.~ */
  IF ~~ THEN REPLY #79037 /* ~I wish to enter the temple. Have you anything to say about that?~ */ GOTO 7
  IF ~~ THEN REPLY #79038 /* ~I'd be ever so appreciative if you were to say something like, "Welcome, go on in!"~ */ GOTO 5
  IF ~~ THEN REPLY #79039 /* ~What would you say were I to tell you to stand aside?~ */ GOTO 7
END

IF ~~ THEN BEGIN 5 // from: 0.3 4.1 7.1
  SAY #79040 /* ~This is no place for jesters. Begone.~ */
  IF ~~ THEN REPLY #79041 /* ~In all seriousness, then: I have come to join the Twofold Trust.~ */ GOTO 6
  IF ~~ THEN REPLY #79042 /* ~This is no joke. I want into the temple.~ */ GOTO 15
  IF ~  InParty("rasaad")
~ THEN REPLY #79043 /* ~All right.~ */ DO ~AddJournalEntry(85041,INFO)
~ EXIT
  IF ~  !InParty("rasaad")
~ THEN REPLY #79043 /* ~All right.~ */ DO ~AddJournalEntry(85042,INFO)
~ EXIT
END

IF ~~ THEN BEGIN 6 // from: 5.0
  SAY #79044 /* ~Now there's a joke worthy of a laugh.~ */
  IF ~~ THEN GOTO 18
  IF ~  IfValidForPartyDialogue("VICONIA")
~ THEN EXTERN ~VICONIJ~ 301
END

IF ~~ THEN BEGIN 7 // from: 3.0 3.2 4.0 4.2
  SAY #79045 /* ~No.~ */
  IF ~~ THEN REPLY #79046 /* ~What gives you the right to stand between me and the Twofold Goddess?~ */ GOTO 8
  IF ~~ THEN REPLY #79047 /* ~Not even if I said pretty please?~ */ GOTO 5
  IF ~~ THEN REPLY #79048 /* ~Would you die to bar my way?~ */ GOTO 11
END

IF ~~ THEN BEGIN 8 // from: 7.0
  SAY #79049 /* ~Collus Darathon bid me hold this door closed for all but those who know the darkness and the light.~ */
  IF ~~ THEN REPLY #79050 /* ~I know them well.~ */ GOTO 18
  IF ~~ THEN REPLY #79051 /* ~So Collus Darathon is here?~ */ GOTO 9
  IF ~  CheckStatGT(Player1,15,STR)
~ THEN REPLY #79052 /* ~If you don't stand aside, you're going to get to know the darkness intimately.~ */ GOTO 9
  IF ~  CheckStatLT(Player1,16,STR)
~ THEN REPLY #79052 /* ~If you don't stand aside, you're going to get to know the darkness intimately.~ */ GOTO 13
  IF ~  InParty("rasaad")
~ THEN REPLY #79053 /* ~Well, I can't really argue with that.~ */ DO ~AddJournalEntry(85041,INFO)
~ EXIT
  IF ~  !InParty("rasaad")
~ THEN REPLY #79053 /* ~Well, I can't really argue with that.~ */ DO ~AddJournalEntry(85042,INFO)
~ EXIT
END

IF ~~ THEN BEGIN 9 // from: 8.1 8.2 15.5
  SAY #79054 /* ~You're wasting my time, <PRO_RACE>. Begone.~ */
  IF ~  InParty("rasaad")
~ THEN REPLY #79055 /* ~All right.~ */ DO ~AddJournalEntry(85041,INFO)
~ EXIT
  IF ~  !InParty("rasaad")
~ THEN REPLY #79055 /* ~All right.~ */ DO ~AddJournalEntry(85042,INFO)
~ EXIT
  IF ~~ THEN REPLY #79056 /* ~I'd be more than happy to leave you alone—once you let me pass.~ */ GOTO 10
  IF ~  OR(2)
CheckStatGT(Player1,14,CHR)
CheckStatGT(Player1,15,STR)
~ THEN REPLY #79057 /* ~Come now. There must be some compromise we can find that will leave us both satisfied. Perhaps we could come to some sort of financial arrangement?~ */ GOTO 14
  IF ~  !CheckStatGT(Player1,14,CHR)
!CheckStatGT(Player1,15,STR)
~ THEN REPLY #79057 /* ~Come now. There must be some compromise we can find that will leave us both satisfied. Perhaps we could come to some sort of financial arrangement?~ */ GOTO 13
  IF ~  CheckStatGT(Player1,14,DEX)
~ THEN REPLY #79058 /* ~Tch. And you've so little time left...~ */ GOTO 12
  IF ~  CheckStatLT(Player1,15,DEX)
~ THEN REPLY #79058 /* ~Tch. And you've so little time left...~ */ GOTO 13
END

IF ~~ THEN BEGIN 10 // from: 9.2
  SAY #79059 /* ~Leave this place, <PRO_RACE>. I'll not tell you again.~ */
  IF ~~ THEN REPLY #79060 /* ~Would that I could. But I'll not leave this place as anything but a sworn <PRO_BROTHERSISTER> of the Twofold Trust.~ */ GOTO 18
  IF ~  InParty("rasaad")
~ THEN REPLY #79061 /* ~Nor will you need to.~ */ DO ~AddJournalEntry(85041,INFO)
~ EXIT
  IF ~  !InParty("rasaad")
~ THEN REPLY #79061 /* ~Nor will you need to.~ */ DO ~AddJournalEntry(85042,INFO)
~ EXIT
  IF ~  CheckStatGT(Player1,14,DEX)
~ THEN REPLY #79062 /* ~Tell it to the spirits of the dead. You're about to join them.~ */ GOTO 12
  IF ~  CheckStatLT(Player1,15,DEX)
~ THEN REPLY #79062 /* ~Tell it to the spirits of the dead. You're about to join them.~ */ GOTO 13
END

IF ~~ THEN BEGIN 11 // from: 7.2
  SAY #79063 /* ~If need be.~ */
  IF ~  CheckStatGT(Player1,15,INT)
~ THEN REPLY #79064 /* ~I wish to join the Twofold Trust. Does the goddess have so many followers that she can reject anyone you're not personally familiar with out of hand?~ */ GOTO 21
  IF ~  CheckStatLT(Player1,16,INT)
~ THEN REPLY #79065 /* ~I admire your stoicism. I wish to join the Twofold Trust.~ */ GOTO 18
  IF ~  OR(2)
CheckStatGT(Player1,14,CHR)
CheckStatGT(Player1,15,STR)
~ THEN REPLY #79057 /* ~Come now. There must be some compromise we can find that will leave us both satisfied. Perhaps we could come to some sort of financial arrangement?~ */ GOTO 14
  IF ~  OR(2)
CheckStatLT(Player1,15,CHR)
CheckStatLT(Player1,16,STR)
~ THEN REPLY #79057 /* ~Come now. There must be some compromise we can find that will leave us both satisfied. Perhaps we could come to some sort of financial arrangement?~ */ GOTO 13
  IF ~  InParty("rasaad")
~ THEN REPLY #79067 /* ~All right then. I guess I'll just be going.~ */ DO ~AddJournalEntry(85041,INFO)
~ EXIT
  IF ~  !InParty("rasaad")
~ THEN REPLY #79067 /* ~All right then. I guess I'll just be going.~ */ DO ~AddJournalEntry(85042,INFO)
~ EXIT
  IF ~  CheckStatGT(Player1,14,DEX)
~ THEN REPLY #79068 /* ~Then prepare to meet whatever goddess you serve face to face, fool.~ */ GOTO 12
  IF ~  CheckStatLT(Player1,15,DEX)
~ THEN REPLY #79068 /* ~Then prepare to meet whatever goddess you serve face to face, fool.~ */ GOTO 13
END

IF ~~ THEN BEGIN 12 // from: 9.5 10.3 11.6 16.5 17.5 18.3 20.3
  SAY #79069 /* ~The temple is attacked!~ */
  IF ~~ THEN DO ~AddJournalEntry(85044,INFO)
Enemy()
~ EXIT
END

IF ~~ THEN BEGIN 13 // from: 8.3 9.4 9.6 10.4 11.3 11.7 14.6 16.4 16.6 17.4 17.6 18.4 20.4
  SAY #79070 /* ~Die, <PRO_RACE>!~ */
  IF ~~ THEN DO ~AddJournalEntry(85044,INFO)
Enemy()
~ EXIT
END

IF ~~ THEN BEGIN 14 // from: 9.3 11.2 16.3 17.3
  SAY #79071 /* ~I should kill you for even suggesting that, <PRO_RACE>.~ */
  IF ~  IfValidForPartyDialogue("VICONIA")
~ THEN REPLY #79072 /* ~Stay your hand, worthy one. I'll leave.~ */ EXTERN ~VICONIJ~ 302
  IF ~  !IfValidForPartyDialogue("VICONIA")
InParty("rasaad")
~ THEN REPLY #79072 /* ~Stay your hand, worthy one. I'll leave.~ */ DO ~AddJournalEntry(85041,INFO)
~ EXIT
  IF ~  !IfValidForPartyDialogue("VICONIA")
!InParty("rasaad")
~ THEN REPLY #79072 /* ~Stay your hand, worthy one. I'll leave.~ */ DO ~AddJournalEntry(85042,INFO)
~ EXIT
  IF ~  IfValidForPartyDialogue("VICONIA")
~ THEN REPLY #79073 /* ~Let's not do something I'd regret here. I'll leave you to your labors. Farewell.~ */ EXTERN ~VICONIJ~ 302
  IF ~  !IfValidForPartyDialogue("VICONIA")
InParty("rasaad")
~ THEN REPLY #79073 /* ~Let's not do something I'd regret here. I'll leave you to your labors. Farewell.~ */ DO ~AddJournalEntry(85041,INFO)
~ EXIT
  IF ~  !IfValidForPartyDialogue("VICONIA")
!InParty("rasaad")
~ THEN REPLY #79073 /* ~Let's not do something I'd regret here. I'll leave you to your labors. Farewell.~ */ DO ~AddJournalEntry(85042,INFO)
~ EXIT
  IF ~~ THEN REPLY #79074 /* ~I'd like to see you try.~ */ GOTO 13
END

IF ~~ THEN BEGIN 15 // from: 5.1
  SAY #79075 /* ~Selûne or Shar? Which one did you serve?~ */
  IF ~~ THEN REPLY #79076 /* ~I would serve both now.~ */ GOTO 18
  IF ~  CheckStatGT(Player1,13,STR)
~ THEN REPLY #79077 /* ~Selûne.~ */ GOTO 18
  IF ~  CheckStatLT(Player1,14,STR)
~ THEN REPLY #79077 /* ~Selûne.~ */ GOTO 16
  IF ~  CheckStatGT(Player1,13,STR)
~ THEN REPLY #79078 /* ~Shar.~ */ GOTO 18
  IF ~  CheckStatLT(Player1,14,STR)
~ THEN REPLY #79078 /* ~Shar.~ */ GOTO 17
  IF ~~ THEN REPLY #79079 /* ~I serve no one but myself.~ */ GOTO 9
END

IF ~~ THEN BEGIN 16 // from: 15.2
  SAY #79080 /* ~Return to the Moonmaiden's temple, <PRO_RACE>. Enjoy your false goddess's grace while you may.~ */
  IF ~~ THEN REPLY #79081 /* ~I will serve a false goddess no longer. Let me in the temple.~ */ GOTO 18
  IF ~  InParty("rasaad")
~ THEN REPLY #79082 /* ~Yeah, all right.~ */ DO ~AddJournalEntry(85041,INFO)
~ EXIT
  IF ~  !InParty("rasaad")
~ THEN REPLY #79082 /* ~Yeah, all right.~ */ DO ~AddJournalEntry(85042,INFO)
~ EXIT
  IF ~  OR(2)
CheckStatGT(Player1,14,CHR)
CheckStatGT(Player1,15,STR)
~ THEN REPLY #79057 /* ~Come now. There must be some compromise we can find that will leave us both satisfied. Perhaps we could come to some sort of financial arrangement?~ */ GOTO 14
  IF ~  OR(2)
CheckStatLT(Player1,15,CHR)
CheckStatLT(Player1,16,STR)
~ THEN REPLY #79057 /* ~Come now. There must be some compromise we can find that will leave us both satisfied. Perhaps we could come to some sort of financial arrangement?~ */ GOTO 13
  IF ~  CheckStatGT(Player1,14,DEX)
~ THEN REPLY #79068 /* ~Then prepare to meet whatever goddess you serve face to face, fool.~ */ GOTO 12
  IF ~  CheckStatLT(Player1,15,DEX)
~ THEN REPLY #79068 /* ~Then prepare to meet whatever goddess you serve face to face, fool.~ */ GOTO 13
END

IF ~~ THEN BEGIN 17 // from: 15.4
  SAY #79085 /* ~Go back to your false goddess, <PRO_RACE>. Enjoy her cold embrace while you're still able, but know the Twofold's day is dawning.~ */
  IF ~~ THEN REPLY #79086 /* ~No longer will I serve the whims of a false goddess. Stand aside.~ */ GOTO 18
  IF ~  InParty("rasaad")
~ THEN REPLY #79087 /* ~I'll look forward to that. And a pleasant day to you, sir.~ */ DO ~AddJournalEntry(85041,INFO)
~ EXIT
  IF ~  !InParty("rasaad")
~ THEN REPLY #79087 /* ~I'll look forward to that. And a pleasant day to you, sir.~ */ DO ~AddJournalEntry(85042,INFO)
~ EXIT
  IF ~  OR(2)
CheckStatGT(Player1,14,CHR)
CheckStatGT(Player1,15,STR)
~ THEN REPLY #79088 /* ~Is there nothing that can sway you? Perhaps we might come to some sort of financial agreement?~ */ GOTO 14
  IF ~  OR(2)
CheckStatLT(Player1,15,CHR)
CheckStatLT(Player1,16,STR)
~ THEN REPLY #79088 /* ~Is there nothing that can sway you? Perhaps we might come to some sort of financial agreement?~ */ GOTO 13
  IF ~  CheckStatGT(Player1,14,DEX)
~ THEN REPLY #79089 /* ~Before it dawns, you'll know the cold embrace of death!~ */ GOTO 12
  IF ~  CheckStatLT(Player1,15,DEX)
~ THEN REPLY #79089 /* ~Before it dawns, you'll know the cold embrace of death!~ */ GOTO 13
END

IF ~~ THEN BEGIN 18 // from: 0.1 1.1 2.0 6.0 8.0 10.0 11.1 15.0 15.1 15.3 16.0 17.0
  SAY #79090 /* ~If you are truly here to join the Trust, tell me what you know of light and shadow.~ */
  IF ~  IfValidForPartyDialogue("RASAAD")
~ THEN REPLY #79091 /* ~What would you know of it?~ */ EXTERN ~RASAADJ~ 507
  IF ~  !IfValidForPartyDialogue("RASAAD")
~ THEN REPLY #79091 /* ~What would you know of it?~ */ GOTO 20
  IF ~  Global("OHR_CULT_PASSW","GLOBAL",1)
~ THEN REPLY #79092 /* ~The brightest light casts the darkest shadow.~ */ DO ~SetGlobal("OHR_TEMPLE_PASS","LOCALS",1)
~ GOTO 22
  IF ~  CheckStatGT(Player1,14,DEX)
~ THEN REPLY #79093 /* ~I know there is no light where you are going.~ */ GOTO 12
  IF ~  CheckStatLT(Player1,15,DEX)
~ THEN REPLY #79093 /* ~I know there is no light where you are going.~ */ GOTO 13
END

IF ~~ THEN BEGIN 19 // from:
  SAY #79095 /* ~Selûnite and Sharran leaders betrayed their followers to gain more power for themselves.~ */
  IF ~~ THEN EXTERN ~RASAADJ~ 508
END

IF ~~ THEN BEGIN 20 // from: 18.1
  SAY #79097 /* ~You lack the most basic knowledge required to join the Trust. Begone.~ */
  IF ~~ THEN REPLY #79098 /* ~Does the goddess have so many followers that she can reject any who would do her work out of hand?~ */ GOTO 21
  IF ~  InParty("rasaad")
~ THEN REPLY #79099 /* ~My ignorance shames me. I bid you good day, sir.~ */ DO ~AddJournalEntry(85041,INFO)
~ EXIT
  IF ~  !InParty("rasaad")
~ THEN REPLY #79099 /* ~My ignorance shames me. I bid you good day, sir.~ */ DO ~AddJournalEntry(85042,INFO)
~ EXIT
  IF ~  CheckStatGT(Player1,14,DEX)
~ THEN REPLY #79100 /* ~I may lack the required knowledge, but at least I'm still breathing. Which is more than you'll be able to say come tomorrow.~ */ GOTO 12
  IF ~  CheckStatLT(Player1,15,DEX)
~ THEN REPLY #79100 /* ~I may lack the required knowledge, but at least I'm still breathing. Which is more than you'll be able to say come tomorrow.~ */ GOTO 13
END

IF ~~ THEN BEGIN 21 // from: 11.0 20.0
  SAY #79101 /* ~You make a valid point, <PRO_RACE>.~ */
  IF ~~ THEN GOTO 22
END

IF ~~ THEN BEGIN 22 // from: 0.2 18.2 21.0
  SAY #79102 /* ~Enter.~ */
  IF ~~ THEN DO ~SetGlobal("OHR_TEMPLE_PASS","LOCALS",1)
Unlock("DOOR01")
OpenDoor("DOOR01")
MoveToPointNoInterrupt([2793.1975])
Face(S)
~ EXIT
  IF ~  IfValidForPartyDialogue("VICONIA")
~ THEN DO ~SetGlobal("OHR_TEMPLE_PASS","LOCALS",1)
AddJournalEntry(85040,INFO)
Unlock("DOOR01")
OpenDoor("DOOR01")
MoveToPointNoInterrupt([2793.1975])
Face(S)
~ EXTERN ~VICONIJ~ 303
END

IF ~  Global("OHR_TEMPLE_PASS","LOCALS",1)
~ THEN BEGIN 23 // from:
  SAY #86567 /* ~Well, traveler? Did you find what you were seeking?~ */
  IF ~~ THEN REPLY #86568 /* ~Not yet, but I'm getting closer.~ */ GOTO 24
  IF ~~ THEN REPLY #86569 /* ~No. I seek Collus Darathon. Where is he?~ */ GOTO 25
  IF ~~ THEN REPLY #86570 /* ~I'm looking for a dead guard. Deep in my bones, I feel I'm very close to finding one.~ */ GOTO 26
END

IF ~~ THEN BEGIN 24 // from: 23.0
  SAY #86571 /* ~The Twofold Truth can be elusive. Stay the course, and you'll get where you want to go.~ */
  IF ~~ THEN EXIT
  IF ~  IfValidForPartyDialogue("VICONIA")
~ THEN EXTERN ~VICONIJ~ 263
END

IF ~~ THEN BEGIN 25 // from: 23.1
  SAY #86573 /* ~I'm just a guard, <PRO_RACE>. Do you seriously think they tell me anything?~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 26 // from: 23.2
  SAY #86574 /* ~Perhaps not as close as you think!~ */
  IF ~~ THEN DO ~Enemy()
~ EXIT
END

IF ~  NumberOfTimesTalkedTo(1)
Global("OHR_TEMPLE_PASS","LOCALS",0)
~ THEN BEGIN 27 // from:
  SAY #86575 /* ~What're you still doing here? Begone!~ */
  IF ~~ THEN REPLY #86576 /* ~Forgive me. I seem to have gotten lost.~ */ GOTO 29
  IF ~~ THEN REPLY #86577 /* ~I'm begoing! I'm begoing!~ */ GOTO 28
  IF ~~ THEN REPLY #86578 /* ~I go where I will, when I will, with the decapitated heads of who I will. I'm here regarding the latter.~ */ GOTO 30
END

IF ~~ THEN BEGIN 28 // from: 27.1 29.0
  SAY #86579 /* ~Next time I see you, you'll get worse than a talking to, you hear me?~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 29 // from: 27.0
  SAY #86580 /* ~Lost? The bridge is right over there, you half-blind nitwit! Go, use it.~ */
  IF ~~ THEN GOTO 28
END

IF ~~ THEN BEGIN 30 // from: 27.2
  SAY #86581 /* ~You give me cheek? Guess I need to teach you a lesson.~ */
  IF ~~ THEN DO ~AddJournalEntry(85044,INFO)
Enemy()
~ EXIT
END

IF ~  NumTimesTalkedToGT(1)
Global("OHR_TEMPLE_PASS","LOCALS",0)
~ THEN BEGIN 31 // from:
  SAY #86582 /* ~You brought this on yourself, <PRO_RACE>! You can't say you weren't warned.~ */
  IF ~~ THEN DO ~AddJournalEntry(85044,INFO)
Enemy()
~ EXIT
END
