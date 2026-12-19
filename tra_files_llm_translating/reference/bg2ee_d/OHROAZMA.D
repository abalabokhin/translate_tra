// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : OHROAZMA.DLG
// source   : data/Rasaad.bif
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~OHROAZMA~

IF ~  NumberOfTimesTalkedTo(0)
~ THEN BEGIN 0 // from:
  SAY #82965 /* ~Hail Shar!~ [OH82965] */
  IF ~~ THEN REPLY #82966 /* ~And all those who serve her. I've been ordered to transfer the slaves.~ */ GOTO 2
  IF ~~ THEN REPLY #82967 /* ~I'd really rather not.~ */ GOTO 1
  IF ~~ THEN REPLY #82968 /* ~No, I won't be doing that.~ */ GOTO 1
END

IF ~~ THEN BEGIN 1 // from: 0.1 0.2
  SAY #82970 /* ~You insult the goddess? Die!~ [OH82970] */
  IF ~~ THEN DO ~SetGlobal("OHR_TOB_SHRN_ALARM_2","OH4220",1)
SetGlobal("OHR_TOB_SHRN_ALARM","GLOBAL",1)
Enemy()
PlaySound("ALARM1")
~ EXIT
  IF ~  IfValidForPartyDialogue("RASAAD")
~ THEN EXTERN ~RASAA25J~ 209
END

IF ~~ THEN BEGIN 2 // from: 0.0
  SAY #82971 /* ~What? Where?~ [OH82971] */
  IF ~  CheckStatGT(Player1,15,CHR)
~ THEN REPLY #82972 /* ~Deeper into the mines. Alorgoth commands it.~ */ GOTO 4
  IF ~  CheckStatLT(Player1,16,CHR)
~ THEN REPLY #82972 /* ~Deeper into the mines. Alorgoth commands it.~ */ GOTO 8
  IF ~~ THEN REPLY #82973 /* ~Outside. We're to free them.~ */ GOTO 9
  IF ~  IfValidForPartyDialogue("RASAAD")
~ THEN REPLY #82974 /* ~You needn't concern yourself with that. You've much more pressing things to concern yourself with.~ */ EXTERN ~RASAA25J~ 209
  IF ~  !IfValidForPartyDialogue("RASAAD")
~ THEN REPLY #82974 /* ~You needn't concern yourself with that. You've much more pressing things to concern yourself with.~ */ DO ~SetGlobal("OHR_TOB_SHRN_ALARM_2","OH4220",1)
SetGlobal("OHR_TOB_SHRN_ALARM","GLOBAL",1)
PlaySound("ALARM1")
~ EXIT
END

IF ~~ THEN BEGIN 3 // from:
  SAY #82975 /* ~You're not of the Dark Moon. Kill them! For Alorgoth!~ [OH82975] */
  IF ~~ THEN DO ~SetGlobal("OHR_TOB_SHRN_ALARM_2","OH4220",1)
SetGlobal("OHR_TOB_SHRN_ALARM","GLOBAL",1)
Enemy()
PlaySound("ALARM1")
~ EXIT
END

IF ~~ THEN BEGIN 4 // from: 2.0
  SAY #82976 /* ~All right, you wretched lumps. You're being moved. Line up, line up, quickly, move it.~ [OH82976] */
  IF ~~ THEN GOTO 5
END

IF ~~ THEN BEGIN 5 // from: 4.0
  SAY #82977 /* ~Where am I to take them?~ [OH82977] */
  IF ~~ THEN REPLY #82978 /* ~I'll take the prisoners. You're to remain here.~ */ GOTO 6
  IF ~~ THEN REPLY #82979 /* ~No one told you? Well, isn't that typical? All right, I'll take the prisoners with me and see what's up. You stay here.~ */ GOTO 8
  IF ~~ THEN REPLY #82980 /* ~Straight to Hell, bootlicker.~ */ GOTO 7
END

IF ~~ THEN BEGIN 6 // from: 5.0 9.3
  SAY #82981 /* ~And with that, your treachery stands revealed. Kill them!~ [OH82981] */
  IF ~~ THEN DO ~SetGlobal("OHR_TOB_SHRN_ALARM_2","OH4220",1)
SetGlobal("OHR_TOB_SHRN_ALARM","GLOBAL",1)
Enemy()
PlaySound("ALARM1")
~ EXIT
  IF ~  IfValidForPartyDialogue("RASAAD")
~ THEN EXTERN ~RASAA25J~ 209
END

IF ~~ THEN BEGIN 7 // from: 5.2
  SAY #82982 /* ~To Hell, you say? You go first, <PRO_RACE>!~ [OH82982] */
  IF ~~ THEN DO ~SetGlobal("OHR_TOB_SHRN_ALARM_2","OH4220",1)
SetGlobal("OHR_TOB_SHRN_ALARM","GLOBAL",1)
Enemy()
PlaySound("ALARM1")
~ EXIT
  IF ~  IfValidForPartyDialogue("RASAAD")
~ THEN EXTERN ~RASAA25J~ 209
END

IF ~~ THEN BEGIN 8 // from: 2.1 5.1
  SAY #82983 /* ~I think not. Did you really think you could fool me, <PRO_RACE>? Kill them!~ [OH82983] */
  IF ~~ THEN DO ~SetGlobal("OHR_TOB_SHRN_ALARM_2","OH4220",1)
SetGlobal("OHR_TOB_SHRN_ALARM","GLOBAL",1)
Enemy()
PlaySound("ALARM1")
~ EXIT
  IF ~  IfValidForPartyDialogue("RASAAD")
~ THEN EXTERN ~RASAA25J~ 209
END

IF ~~ THEN BEGIN 9 // from: 2.2
  SAY #82984 /* ~What—? That makes no sense.~ [OH82984] */
  IF ~  CheckStatGT(Player1,17,CHR)
~ THEN REPLY #82985 /* ~I don't disagree, but who am I to question the will of the master?~ */ GOTO 10
  IF ~~ THEN REPLY #82986 /* ~So few things do, when religion's involved.~ */ GOTO 13
  IF ~  IfValidForPartyDialogue("RASAAD")
~ THEN REPLY #82987 /* ~It'll make more sense after I've finished caving your skull in.~ */ EXTERN ~RASAA25J~ 209
  IF ~  !IfValidForPartyDialogue("RASAAD")
~ THEN REPLY #82987 /* ~It'll make more sense after I've finished caving your skull in.~ */ GOTO 6
END

IF ~~ THEN BEGIN 10 // from: 9.0
  SAY #82988 /* ~I—very well.~ [OH82988] */
  IF ~~ THEN REPLY #82989 /* ~It's not just your lot we're to free, either. Tell the others upstairs to send the dwarves out of Deepstone.~ */ GOTO 12
  IF ~~ THEN REPLY #82990 /* ~You are a good and worthy servant of Alorgoth. I'll be sure to point it out to him.~ */ GOTO 11
  IF ~~ THEN REPLY #82991 /* ~Well, don't just stand there. Do as Alorgoth commands.~ */ GOTO 12
END

IF ~~ THEN BEGIN 11 // from: 10.1
  SAY #82992 /* ~I thank you for that.~ [OH82992] */
  IF ~~ THEN DO ~SetGlobal("OHR_Azmadi_Done","OH4220",1)
~ EXIT
  IF ~  IfValidForPartyDialogue("RASAAD")
~ THEN EXTERN ~RASAA25J~ 210
  IF ~  IfValidForPartyDialogue("HEXXAT")
~ THEN EXTERN ~HEXXA25J~ 6
END

IF ~~ THEN BEGIN 12 // from: 10.0 10.2
  SAY #82993 /* ~It will be done.~ [OH82993] */
  IF ~~ THEN DO ~SetGlobal("OHR_Azmadi_Done","OH4220",1)
~ EXIT
  IF ~  IfValidForPartyDialogue("RASAAD")
~ THEN EXTERN ~RASAA25J~ 210
  IF ~  IfValidForPartyDialogue("HEXXAT")
~ THEN EXTERN ~HEXXA25J~ 6
END

IF ~~ THEN BEGIN 13 // from: 9.1
  SAY #83000 /* ~No follower of the Dark Moon would speak so. Kill them!~ [OH83000] */
  IF ~~ THEN DO ~SetGlobal("OHR_TOB_SHRN_ALARM_2","OH4220",1)
SetGlobal("OHR_TOB_SHRN_ALARM","GLOBAL",1)
Enemy()
PlaySound("ALARM1")
~ EXIT
  IF ~  IfValidForPartyDialogue("RASAAD")
~ THEN EXTERN ~RASAA25J~ 209
END

IF ~  True()
~ THEN BEGIN 14 // from:
  SAY #82964 /* ~You disgust me! I've seen legless men move faster!~ [OH82964] */
  IF ~~ THEN EXIT
END
