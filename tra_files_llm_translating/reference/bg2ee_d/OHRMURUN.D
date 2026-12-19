// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : OHRMURUN.DLG
// source   : data/Rasaad.bif
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~OHRMURUN~

IF ~  NumberOfTimesTalkedTo(0)
~ THEN BEGIN 0 // from:
  SAY #82841 /* ~Let it out, dwarf. Scream out all the anger and the hate. You will leave this place broken in body or spirit or both. Surrender yourself to the anguish, let it wash over you, and know this is resistance's only reward.~ [OH82841] */
  IF ~~ THEN GOTO 1
END

IF ~~ THEN BEGIN 1 // from: 0.0
  SAY #82842 /* ~You're early. This one's still got a couple of hours left in him. Wait. You're not Dellan. Who are you?~ [OH82842] */
  IF ~  IfValidForPartyDialogue("RASAAD")
~ THEN REPLY #82843 /* ~I am <CHARNAME>.~ */ EXTERN ~RASAA25J~ 213
  IF ~  !IfValidForPartyDialogue("RASAAD")
~ THEN REPLY #82843 /* ~I am <CHARNAME>.~ */ GOTO 2
  IF ~~ THEN REPLY #82844 /* ~Dellan broke his foot. I've come to get the prisoner.~ */ GOTO 6
  IF ~~ THEN REPLY #82845 /* ~One who can teach you a thing or two about suffering.~ */ GOTO 10
END

IF ~~ THEN BEGIN 2 // from: 1.1
  SAY #82847 /* ~I know that name... Where do I know that name from?~ [OH82847] */
  IF ~~ THEN REPLY #82848 /* ~Give it a moment. It'll come to you.~ */ GOTO 3
  IF ~~ THEN REPLY #82849 /* ~You don't know the name of the <PRO_MANWOMAN> who killed you? What're they teaching you in this cult?~ */ GOTO 4
  IF ~~ THEN REPLY #82850 /* ~Ask around when you get to hell. I've sent many of your kind there.~ */ GOTO 5
END

IF ~~ THEN BEGIN 3 // from: 2.0
  SAY #82851 /* ~Wait. You're the one who— Kill them! Kill them now!~ [OH82851] */
  IF ~~ THEN DO ~SetGlobal("OHR_TOB_SHRN_ALARM","GLOBAL",1)
AddJournalEntry(93963,INFO)
Enemy()
PlaySound("ALARM1")
~ EXIT
END

IF ~~ THEN BEGIN 4 // from: 2.1
  SAY #82852 /* ~Cult—? Heretic! Kill them!~ [OH82852] */
  IF ~~ THEN DO ~SetGlobal("OHR_TOB_SHRN_ALARM","GLOBAL",1)
AddJournalEntry(93963,INFO)
Enemy()
PlaySound("ALARM1")
~ EXIT
END

IF ~~ THEN BEGIN 5 // from: 2.2
  SAY #82853 /* ~Then you'll have company when you arrive, fool!~ [OH82853] */
  IF ~~ THEN DO ~SetGlobal("OHR_TOB_SHRN_ALARM","GLOBAL",1)
AddJournalEntry(93963,INFO)
Enemy()
PlaySound("ALARM1")
~ EXIT
END

IF ~~ THEN BEGIN 6 // from: 1.2
  SAY #82854 /* ~No, no, you can't take my toy. I've not broken it yet.~ [OH82854] */
  IF ~~ THEN REPLY #82855 /* ~Toys? You call your victims toys?~ */ GOTO 8
  IF ~~ THEN REPLY #82856 /* ~I'll break you, torturer.~ */ GOTO 7
  IF ~~ THEN REPLY #82857 /* ~You're about to lose more than a toy, zealot.~ */ GOTO 9
END

IF ~~ THEN BEGIN 7 // from: 6.1
  SAY #82858 /* ~Torturer? I am an artist. Have you no appreciation for—no, I can see that you do not. You're not of the Dark Moon. Kill <PRO_HIMHER>! Kill <PRO_HIMHER>!~ [OH82858] */
  IF ~~ THEN DO ~SetGlobal("OHR_TOB_SHRN_ALARM","GLOBAL",1)
AddJournalEntry(93963,INFO)
Enemy()
PlaySound("ALARM1")
~ EXIT
END

IF ~~ THEN BEGIN 8 // from: 6.0
  SAY #82859 /* ~Victims? Such an ugly term. I prefer to think of them as—wait. You're not of the Dark Moon. Kill <PRO_HIMHER>!~ [OH82859] */
  IF ~~ THEN DO ~SetGlobal("OHR_TOB_SHRN_ALARM","GLOBAL",1)
AddJournalEntry(93963,INFO)
Enemy()
PlaySound("ALARM1")
~ EXIT
END

IF ~~ THEN BEGIN 9 // from: 6.2
  SAY #82860 /* ~There's no sin in the zealous execution of one's duty. Ah, wait. I understand. You're not one of us, are you?~ [OH82860] */
  IF ~~ THEN DO ~SetGlobal("OHR_TOB_SHRN_ALARM","GLOBAL",1)
AddJournalEntry(93963,INFO)
Enemy()
PlaySound("ALARM1")
~ EXIT
END

IF ~~ THEN BEGIN 10 // from: 1.3
  SAY #82861 /* ~Bold words. Let's put them to the test.~ [OH82861] */
  IF ~~ THEN DO ~SetGlobal("OHR_TOB_SHRN_ALARM","GLOBAL",1)
AddJournalEntry(93963,INFO)
Enemy()
PlaySound("ALARM1")
~ EXIT
END
