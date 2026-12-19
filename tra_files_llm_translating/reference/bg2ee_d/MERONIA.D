// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : MERONIA.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~MERONIA~

IF ~True()
~ THEN BEGIN 0 // from:
  SAY #23048 /* ~Greetings to you, my friend. Is there something that I can help you with?~ */
  IF ~~ THEN REPLY #23051 /* ~Could you perhaps tell me a little about the Harpers?~ */ GOTO 1
  IF ~~ THEN REPLY #23052 /* ~Who are you and what do you do here?~ */ GOTO 3
  IF ~~ THEN REPLY #23053 /* ~What is this place?~ */ GOTO 4
  IF ~GlobalLT("chapter","GLOBAL",4)
~ THEN REPLY #42573 /* ~A friend of mine has been captured by the Cowled Wizards... do you have any information on them?~ */ GOTO 11
  IF ~~ THEN REPLY #42574 /* ~What do you know about the Shadow Thieves?~ */ GOTO 16
  IF ~~ THEN REPLY #23054 /* ~I don't think so. Thank you anyway.~ */ GOTO 6
END

IF ~~ THEN BEGIN 1 // from: 0.0 3.0 5.1 9.1 10.0 15.0 19.0
  SAY #23061 /* ~A little, but it may not make total sense. Harpers follow the Code and maintain the balance. Both great evil and great good must be kept from getting out of hand.~ */
  IF ~!IsValidForPartyDialog("Edwin")
!IsValidForPartyDialog("Anomen")
!IsValidForPartyDialog("Yoshimo")~ THEN GOTO 2
  IF ~IsValidForPartyDialog("Edwin")~ THEN EXTERN ~EDWINJ~ 67
  IF ~!IsValidForPartyDialog("Edwin")
IsValidForPartyDialog("Anomen")~ THEN EXTERN ~ANOMENJ~ 216
  IF ~!IsValidForPartyDialog("Edwin")
!IsValidForPartyDialog("Anomen")
IsValidForPartyDialog("Yoshimo")~ THEN EXTERN ~YOSHJ~ 67
END

IF ~~ THEN BEGIN 2 // from: 1.0
  SAY #23070 /* ~We respect wisdom, not power or station. A good king that expands his realm too far puts others at risk as surely as an evil king who terrorizes. We intervene to maintain balance.~ */
  IF ~~ THEN REPLY #23071 /* ~You're right, I don't understand.~ */ GOTO 7
  IF ~~ THEN REPLY #23073 /* ~How do you organize all of that?~ */ GOTO 8
  IF ~~ THEN REPLY #23074 /* ~It sounds like a foolish and prideful undertaking, if you ask me.~ */ GOTO 7
END

IF ~~ THEN BEGIN 3 // from: 0.1 5.2 7.0 8.0 9.2 10.1 15.1 19.1
  SAY #23075 /* ~I am Meronia, a Harper stationed here. You can identify us by the amulets we wear, though that is only in this city. Exactly what I do here, that is Harper business.~ */
  IF ~~ THEN REPLY #23077 /* ~I see. Could you perhaps tell me a little about the Harpers?~ */ GOTO 1
  IF ~~ THEN REPLY #23078 /* ~Could you tell me a little about this place?~ */ GOTO 4
  IF ~GlobalLT("chapter","GLOBAL",4)
~ THEN REPLY #42605 /* ~A friend of mine has been captured by the Cowled Wizards... do you have any information on them?~ */ GOTO 11
  IF ~~ THEN REPLY #42614 /* ~What do you know about the Shadow Thieves?~ */ GOTO 16
  IF ~~ THEN REPLY #23081 /* ~I see. Well, I'll be on my way.~ */ GOTO 6
END

IF ~~ THEN BEGIN 4 // from: 0.2 3.1 7.1 8.1 15.2 19.2
  SAY #23082 /* ~We use this building as our base in the city, of course. Don't speak of it, as secrecy is our weapon. Many think us meddlers and would give much to end our existence.~ */
  IF ~OR(4)
Dead("Jaheira")
!InParty("Jaheira")
!See("Jaheira")
StateCheck("Jaheira",STATE_SLEEPING)~ THEN GOTO 5
  IF ~!Dead("Jaheira")
InParty("Jaheira")
See("Jaheira")
!StateCheck("Jaheira",STATE_SLEEPING)~ THEN EXTERN ~JAHEIRAJ~ 392
END

IF ~~ THEN BEGIN 5 // from: 4.0
  SAY #23090 /* ~But aside from secrecy concerns, this is the safest place for us to be. Powerful magic protects the building, and there are guardians to ward against intruders.~ */
  IF ~~ THEN REPLY #23091 /* ~Guardians? What sort of guardians?~ */ GOTO 9
  IF ~~ THEN REPLY #23092 /* ~Could you perhaps tell me a little about the Harpers?~ */ GOTO 1
  IF ~~ THEN REPLY #23094 /* ~Who are you, then, and what do you do here?~ */ GOTO 3
  IF ~GlobalLT("chapter","GLOBAL",4)
~ THEN REPLY #42606 /* ~A friend of mine has been captured by the Cowled Wizards... do you have any information on them?~ */ GOTO 11
  IF ~~ THEN REPLY #42616 /* ~What do you know about the Shadow Thieves?~ */ GOTO 16
  IF ~~ THEN REPLY #23095 /* ~I suppose I'll be on my way, then.~ */ GOTO 6
END

IF ~~ THEN BEGIN 6 // from: 0.5 3.4 5.5 7.4 8.4 9.5 10.4 15.4 19.4
  SAY #23097 /* ~Farewell to you, then.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 7 // from: 2.0 2.2
  SAY #23098 /* ~As I said, it does not mean much to one that does not study the Code. We have a simple attitude on life and maintaining the balance, but not everyone agrees.~ */
  IF ~~ THEN REPLY #23099 /* ~Perhaps you could tell me who you are and what you do here.~ */ GOTO 3
  IF ~~ THEN REPLY #23100 /* ~What is this place, then?~ */ GOTO 4
  IF ~GlobalLT("chapter","GLOBAL",4)
~ THEN REPLY #42608 /* ~A friend of mine has been captured by the Cowled Wizards... do you have any information on them?~ */ GOTO 11
  IF ~~ THEN REPLY #42617 /* ~What do you know about the Shadow Thieves?~ */ GOTO 16
  IF ~~ THEN REPLY #23101 /* ~Thanks, I'll be on my way.~ */ GOTO 6
END

IF ~~ THEN BEGIN 8 // from: 2.1
  SAY #23103 /* ~Our organization is our most important secret, dear one. If you ever happen to meet Galvarey, our leader here in the city, perhaps he will speak to you of it.~ */
  IF ~~ THEN REPLY #23104 /* ~Who are you, then, and what do you do here?~ */ GOTO 3
  IF ~~ THEN REPLY #23105 /* ~Tell me about this place, then.~ */ GOTO 4
  IF ~GlobalLT("chapter","GLOBAL",4)
~ THEN REPLY #42610 /* ~A friend of mine has been captured by the Cowled Wizards... do you have any information on them?~ */ GOTO 11
  IF ~~ THEN REPLY #42618 /* ~What do you know about the Shadow Thieves?~ */ GOTO 16
  IF ~~ THEN REPLY #23106 /* ~Perhaps. Thank you, I'll be on my way.~ */ GOTO 6
END

IF ~~ THEN BEGIN 9 // from: 5.0
  SAY #23107 /* ~The guardians will attack any who are not Harpers, so I would stay off the second floor if I were you. They do not kill, however, unless it is necessary.~ */
  IF ~~ THEN REPLY #23108 /* ~What do they do, then... say, to an intruder? Or a thief?~ */ UNSOLVED_JOURNAL #47866 /* ~Find out what happened to Montaron

In conversation with the Harpers, it was mentioned that the second floor is protected by guardians of some nature... who would not recognize me as a Harper and were very dangerous.~ */ GOTO 10
  IF ~~ THEN REPLY #23109 /* ~Could you tell me a little about the Harpers?~ */ UNSOLVED_JOURNAL #47866 /* ~Find out what happened to Montaron

In conversation with the Harpers, it was mentioned that the second floor is protected by guardians of some nature... who would not recognize me as a Harper and were very dangerous.~ */ GOTO 1
  IF ~~ THEN REPLY #23110 /* ~Tell me about yourself, then, and what you do here.~ */ UNSOLVED_JOURNAL #47866 /* ~Find out what happened to Montaron

In conversation with the Harpers, it was mentioned that the second floor is protected by guardians of some nature... who would not recognize me as a Harper and were very dangerous.~ */ GOTO 3
  IF ~GlobalLT("chapter","GLOBAL",4)
~ THEN REPLY #42611 /* ~A friend of mine has been captured by the Cowled Wizards... do you have any information on them?~ */ UNSOLVED_JOURNAL #47866 /* ~Find out what happened to Montaron

In conversation with the Harpers, it was mentioned that the second floor is protected by guardians of some nature... who would not recognize me as a Harper and were very dangerous.~ */ GOTO 11
  IF ~~ THEN REPLY #42619 /* ~What do you know about the Shadow Thieves?~ */ UNSOLVED_JOURNAL #47866 /* ~Find out what happened to Montaron

In conversation with the Harpers, it was mentioned that the second floor is protected by guardians of some nature... who would not recognize me as a Harper and were very dangerous.~ */ GOTO 16
  IF ~~ THEN REPLY #23111 /* ~I see. I'll be on my way, then.~ */ UNSOLVED_JOURNAL #47866 /* ~Find out what happened to Montaron

In conversation with the Harpers, it was mentioned that the second floor is protected by guardians of some nature... who would not recognize me as a Harper and were very dangerous.~ */ GOTO 6
END

IF ~~ THEN BEGIN 10 // from: 9.0
  SAY #23112 /* ~I do not know. That is for them to determine for themselves, I imagine. I have never asked them.~ */
  IF ~OR(4)
Dead("Jaheira")
!InParty("Jaheira")
!See("Jaheira")
StateCheck("Jaheira",STATE_SLEEPING)~ THEN REPLY #23113 /* ~Hmm. Could you tell me about the Harpers, then?~ */ GOTO 1
  IF ~OR(4)
Dead("Jaheira")
!InParty("Jaheira")
!See("Jaheira")
StateCheck("Jaheira",STATE_SLEEPING)~ THEN REPLY #23114 /* ~Tell me about yourself, then, and what you do here.~ */ GOTO 3
  IF ~OR(4)
Dead("Jaheira")
!InParty("Jaheira")
!See("Jaheira")
StateCheck("Jaheira",STATE_SLEEPING)
GlobalLT("chapter","GLOBAL",4)
~ THEN REPLY #42612 /* ~A friend of mine has been captured by the Cowled Wizards... do you have any information on them?~ */ GOTO 11
  IF ~OR(4)
Dead("Jaheira")
!InParty("Jaheira")
!See("Jaheira")
StateCheck("Jaheira",STATE_SLEEPING)~ THEN REPLY #42620 /* ~What do you know about the Shadow Thieves?~ */ GOTO 16
  IF ~OR(4)
Dead("Jaheira")
!InParty("Jaheira")
!See("Jaheira")
StateCheck("Jaheira",STATE_SLEEPING)~ THEN REPLY #23115 /* ~Thanks for the information. I'll be on my way.~ */ GOTO 6
  IF ~!Dead("Jaheira")
InParty("Jaheira")
See("Jaheira")
!StateCheck("Jaheira",STATE_SLEEPING)~ THEN EXTERN ~JAHEIRAJ~ 393
END

IF ~~ THEN BEGIN 11 // from: 0.3 3.2 5.3 7.2 8.2 9.3 10.2 19.3
  SAY #42576 /* ~The Cowled Wizards? A powerful and influential organization, which is hard to believe with the attitudes that exist in Amn against the use of magic.~ */
  IF ~~ THEN GOTO 12
END

IF ~~ THEN BEGIN 12 // from: 11.0
  SAY #42577 /* ~Not that people don't use magic. It requires a license from the Cowled Wizards, and they react harshly against those who practice without their permission.~ */
  IF ~~ THEN GOTO 21
END

IF ~~ THEN BEGIN 13 // from: 21.0
  SAY #42578 /* ~Their vigilance is likely just to eliminate competition, and they keep the location of their prisoners very secret. Wherever your friend is, no one will find them.~ */
  IF ~~ THEN GOTO 14
END

IF ~~ THEN BEGIN 14 // from: 13.0
  SAY #42579 /* ~But if you were foolish enough to move against the Cowled Wizards, now would be the time. They've snared the proverbial lion, a powerful wizard named Jon Irenicus.~ */
  IF ~~ THEN GOTO 15
END

IF ~~ THEN BEGIN 15 // from: 14.0
  SAY #42583 /* ~He's caused them all sorts of problems, I understand, and they've closed ranks, so no one knows anything about their weakness. But it's there, believe me.~ */
  IF ~~ THEN REPLY #42585 /* ~Could you perhaps tell me a little about the Harpers?~ */ GOTO 1
  IF ~~ THEN REPLY #42586 /* ~Who are you, and what do you do here?~ */ GOTO 3
  IF ~~ THEN REPLY #42588 /* ~What is this place?~ */ GOTO 4
  IF ~~ THEN REPLY #42589 /* ~What do you know about the Shadow Thieves?~ */ GOTO 16
  IF ~~ THEN REPLY #42590 /* ~I'll be going now.~ */ GOTO 6
END

IF ~~ THEN BEGIN 16 // from: 0.4 3.3 5.4 7.3 8.3 9.4 10.3 15.3
  SAY #42591 /* ~The Shadow Thieves are nearly equal to the council, perhaps even sitting as council members. They're under siege, though, by another group we know little about.~ */
  IF ~~ THEN GOTO 17
END

IF ~~ THEN BEGIN 17 // from: 16.0
  SAY #42592 /* ~Renal the Bloodscalp runs the guilds, but he is not in charge. Aran Linvail is the Shadowmaster of Amn, but you'll never see either unless they want you to.~ */
  IF ~~ THEN GOTO 18
END

IF ~~ THEN BEGIN 18 // from: 17.0
  SAY #42595 /* ~I am anxious about this new group. It is rumored that it is lead by a woman, but we know nothing of her, not even her name. ~ */
  IF ~~ THEN GOTO 19
END

IF ~~ THEN BEGIN 19 // from: 18.0
  SAY #42596 /* ~Better to know your enemy than not, I say. Others might feel differently... at the very least, we can hope that the Shadow Thieves are weakened by this.~ */
  IF ~~ THEN REPLY #42598 /* ~Could you perhaps tell me a little about the Harpers?~ */ GOTO 1
  IF ~~ THEN REPLY #42599 /* ~Who are you, and what do you do here?~ */ GOTO 3
  IF ~~ THEN REPLY #42600 /* ~What is this place?~ */ GOTO 4
  IF ~GlobalLT("chapter","GLOBAL",4)~ THEN REPLY #42601 /* ~A friend of mine has been captured by the Cowled Wizards... do you have any information on them?~ */ GOTO 11
  IF ~~ THEN REPLY #42602 /* ~I'll be going now.~ */ GOTO 6
END

IF ~~ THEN BEGIN 20 // from:
  SAY #49408 /* ~I would not advise it, Jaheira. The guardians might not recognize you without the proper... protection. It is best not to disturb them without a most vital reason.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 21 // from: 12.0
  SAY #61125 /* ~If you were interested, I'm sure Corneil in the government building in the Government District would be amenable to a large bribe. Such is how it works here.~ */
  IF ~~ THEN GOTO 13
END
