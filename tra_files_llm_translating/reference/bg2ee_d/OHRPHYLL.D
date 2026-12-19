// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : OHRPHYLL.DLG
// source   : data/Rasaad.bif
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~OHRPHYLL~

IF ~  NumberOfTimesTalkedTo(0)
~ THEN BEGIN 0 // from:
  SAY #82868 /* ~Praise be to Sha— Wait. I don't know you. Who are you?~ */
  IF ~~ THEN REPLY #82869 /* ~Praise Shar. My name is <CHARNAME>.~ */ GOTO 5
  IF ~~ THEN REPLY #82870 /* ~I'm no more nor less than you are, sir—a humble servant of Shar.~ */ GOTO 1
  IF ~~ THEN REPLY #82871 /* ~I'd tell you, but then I'd have to kill you. I'm <CHARNAME>.~ */ GOTO 5
END

IF ~~ THEN BEGIN 1 // from: 0.1 13.1
  SAY #82872 /* ~"Sir"?~ */
  IF ~~ THEN REPLY #82873 /* ~Is there a problem, sir?~ */ GOTO 2
  IF ~~ THEN REPLY #82874 /* ~Forgive me, I'm new to the order. Should I call you "Your Holiness," or something else?~ */ GOTO 2
  IF ~~ THEN REPLY #82875 /* ~You'd have me call you something else?~ */ GOTO 6
END

IF ~~ THEN BEGIN 2 // from: 1.0 1.1
  SAY #82876 /* ~Are you blind, <PRO_MANWOMAN>? Do I look like a man?~ */
  IF ~  CheckStatGT(Player1,13,CHR)
~ THEN REPLY #82877 /* ~My deepest apologies, ma'am.~ */ GOTO 4
  IF ~  CheckStatLT(Player1,14,CHR)
~ THEN REPLY #82877 /* ~My deepest apologies, ma'am.~ */ GOTO 3
  IF ~~ THEN REPLY #82878 /* ~You're saying you're a woman? Really...? Are you sure?~ */ GOTO 3
  IF ~~ THEN REPLY #82879 /* ~Yes. A dead one.~ */ GOTO 12
END

IF ~~ THEN BEGIN 3 // from: 2.1 2.2 6.0 6.1
  SAY #82880 /* ~The cheek! Alorgoth will hear of this, believe you me.~ */
  IF ~~ THEN REPLY #82881 /* ~I'm sure my reprimand will be harsh, but fair. Good <DAYNIGHTALL> to you.~ */ GOTO 9
  IF ~~ THEN REPLY #82882 /* ~Of that I've little doubt, though not for the reasons you may think.~ */ GOTO 8
  IF ~~ THEN REPLY #82883 /* ~You're right about that, dead ma—woman.~ */ GOTO 12
END

IF ~~ THEN BEGIN 4 // from: 2.0
  SAY #82884 /* ~"Sir"...! Of all the nerve. Be on your way. Go, get out of my sight!~ */
  IF ~~ THEN DO ~AddJournalEntry(93967,INFO)
~ EXIT
END

IF ~~ THEN BEGIN 5 // from: 0.0 0.2 13.0 13.2
  SAY #82885 /* ~<CHARNAME>? But that's the name of— Shar's teeth! You're a mad <PRO_MANWOMAN>!~ */
  IF ~~ THEN GOTO 12
END

IF ~~ THEN BEGIN 6 // from: 1.2
  SAY #82886 /* ~"Ma'am." CLEARLY.~ */
  IF ~~ THEN REPLY #82887 /* ~"Ma'am"? I am so, so sorry. For multiple reasons.~ */ GOTO 3
  IF ~~ THEN REPLY #82888 /* ~That may not be as clear as you think, milady.~ */ GOTO 3
  IF ~~ THEN REPLY #82889 /* ~Clearly a dead ma'am.~ */ GOTO 7
END

IF ~~ THEN BEGIN 7 // from: 6.2 9.3 10.1
  SAY #82890 /* ~What are you—?~ */
  IF ~~ THEN GOTO 12
END

IF ~~ THEN BEGIN 8 // from: 3.1 9.1
  SAY #82891 /* ~You're not one of the order.~ */
  IF ~~ THEN GOTO 12
END

IF ~~ THEN BEGIN 9 // from: 3.0
  SAY #82892 /* ~Don't move, <PRO_SIRMAAM>. Not another step. I'm not done with you.~ */
  IF ~  CheckStatGT(Player1,15,CHR)
~ THEN REPLY #82893 /* ~I have business in another part of the clanhold that really can't wait.~ */ GOTO 10
  IF ~  CheckStatLT(Player1,16,CHR)
~ THEN REPLY #82893 /* ~I have business in another part of the clanhold that really can't wait.~ */ GOTO 8
  IF ~~ THEN REPLY #82894 /* ~Oh, I really think you are done with me. And everything else, with the possible exception of bleeding.~ */ GOTO 12
  IF ~~ THEN REPLY #82895 /* ~I gave you a chance, woman.~ */ GOTO 7
END

IF ~~ THEN BEGIN 10 // from: 9.0
  SAY #82896 /* ~What kind of business?~ */
  IF ~~ THEN REPLY #82897 /* ~Urgent business.~ */ GOTO 11
  IF ~~ THEN REPLY #82898 /* ~It's a matter of life and death. Specifically, yours.~ */ GOTO 7
END

IF ~~ THEN BEGIN 11 // from: 10.0
  SAY #82899 /* ~All right then, be off with you. But don't think you've heard the last of this.~ */
  IF ~~ THEN DO ~AddJournalEntry(93967,INFO)
~ EXIT
END

IF ~~ THEN BEGIN 12 // from: 2.3 3.2 5.0 7.0 8.0 9.2
  SAY #82900 /* ~GUARDS! GUARDS! HELP ME!~ */
  IF ~~ THEN DO ~SetGlobal("OHR_TOB_SHRN_ALARM","GLOBAL",1)
AddJournalEntry(93967,INFO)
Enemy()
PlaySound("ALARM1")
~ EXIT
END

IF ~  NumTimesTalkedToGT(0)
~ THEN BEGIN 13 // from:
  SAY #94878 /* ~Praise be to Shar. I still do not recognize you. Who are you?~ */
  IF ~~ THEN REPLY #82869 /* ~Praise Shar. My name is <CHARNAME>.~ */ GOTO 5
  IF ~~ THEN REPLY #82870 /* ~I'm no more nor less than you are, sir—a humble servant of Shar.~ */ GOTO 1
  IF ~~ THEN REPLY #82871 /* ~I'd tell you, but then I'd have to kill you. I'm <CHARNAME>.~ */ GOTO 5
END
