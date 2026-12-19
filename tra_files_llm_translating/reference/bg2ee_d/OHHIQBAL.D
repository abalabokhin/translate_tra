// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : OHHIQBAL.DLG
// source   : data/Hexxat.bif
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~OHHIQBAL~

IF ~~ THEN BEGIN 0 // from:
  SAY #84091 /* ~"Zakharan magicians," she says. As though that even begins to encompass the glory of Hawal's greatest sha'irs.~ [OH84091] */
  IF ~~ THEN REPLY #84092 /* ~You seem to be alive. How is that possible?~ */ GOTO 2
  IF ~~ THEN REPLY #84093 /* ~Forgive her, please. She's not used to being in the presence of such awe-inspiring power.~ */ GOTO 4
  IF ~~ THEN REPLY #84094 /* ~You seem to be alive. Allow me to rectify that.~ */ GOTO 1
END

IF ~~ THEN BEGIN 1 // from: 0.2
  SAY #84095 /* ~You did NOT just address me in such a disrespectful manner. Even vermin as ignorant as you could not be so foolish as to threaten the greatest sha'ir of the Hawalan caliphate.~ [OH84095] */
  IF ~~ THEN EXTERN ~OHHHAFIZ~ 22
END

IF ~~ THEN BEGIN 2 // from: 0.0
  SAY #84096 /* ~Our lifespans were extended far beyond normal men's, that we might better guard the library and... the remains.~ [OH84096] */
  IF ~~ THEN EXTERN ~OHHHAFIZ~ 1
END

IF ~~ THEN BEGIN 3 // from:
  SAY #84098 /* ~I know only that it would not have seemed so long without your constant complaints, Diya.~ [OH84098] */
  IF ~~ THEN EXTERN ~OHHQAIS~ 0
END

IF ~~ THEN BEGIN 4 // from: 0.1
  SAY #84100 /* ~That's understandable. There are few indeed who may gaze upon the visages of the cream of Hawal and find themselves untouched.~ [OH84100] */
  IF ~~ THEN EXTERN ~OHHHAFIZ~ 2
END

IF ~~ THEN BEGIN 5 // from:
  SAY #84130 /* ~You have a serpent's tongue, <PRO_RACE>. Nothing can extinguish the glory that is Iqbal al-Din!~ [OH84130] */
  IF ~~ THEN EXTERN ~OHHHAFIZ~ 10
END

IF ~~ THEN BEGIN 6 // from:
  SAY #84132 /* ~You compare yourself to me, al-Hafiz? It is to laugh!~ [OH84132] */
  IF ~  CheckStatLT(Player1,12,CHR)
~ THEN REPLY #84133 /* ~You're clearly all great and powerful men. Does it truly matter who's greatest and most powerful?~ */ EXTERN ~OHHHAFIZ~ 18
  IF ~  CheckStatGT(Player1,11,CHR)
~ THEN REPLY #84133 /* ~You're clearly all great and powerful men. Does it truly matter who's greatest and most powerful?~ */ EXTERN ~OHHQAIS~ 6
  IF ~~ THEN REPLY #84134 /* ~He did more than compare himself to you. I heard him say he was by far your superior.~ */ GOTO 9
  IF ~~ THEN REPLY #84135 /* ~You're all laughable. And my patience with your nonsense is at an end.~ */ GOTO 8
END

IF ~~ THEN BEGIN 7 // from:
  SAY #84138 /* ~You call me insane, Hafiz?~ [OH84138] */
  IF ~~ THEN EXTERN ~OHHQAIS~ 3
END

IF ~~ THEN BEGIN 8 // from: 6.3
  SAY #84139 /* ~You mock the greatest sha'irs of the legendary caliphate of Hawal? Die a thousand and one deaths, you absurd insect!~ [OH84139] */
  IF ~~ THEN DO ~AddJournalEntry(85178,INFO)
Enemy()
ActionOverride("OHHHAFIZ",Enemy())
ActionOverride("OHHQAIS",Enemy())
~ EXIT
END

IF ~~ THEN BEGIN 9 // from: 6.2 12.1
  SAY #84140 /* ~Is this true, al-Hafiz?~ [OH84140] */
  IF ~~ THEN EXTERN ~OHHHAFIZ~ 13
END

IF ~~ THEN BEGIN 10 // from:
  SAY #84145 /* ~Defend yourself, you arrogant mongrel!~ [OH84145] */
  IF ~~ THEN EXTERN ~OHHQAIS~ 3
END

IF ~~ THEN BEGIN 11 // from:
  SAY #84150 /* ~You seek the treasure of the Prophet Unproved?~ [OH84150] */
  IF ~~ THEN REPLY #84156 /* ~Not his treasure, just his shroud.~ */ EXTERN ~OHHHAFIZ~ 15
  IF ~~ THEN REPLY #84159 /* ~Is that a trick question?~ */ EXTERN ~OHHHAFIZ~ 16
  IF ~~ THEN REPLY #84161 /* ~I do.~ */ EXTERN ~OHHHAFIZ~ 15
END

IF ~~ THEN BEGIN 12 // from:
  SAY #84176 /* ~I alone could destroy you in more ways than there are stars in the sky. None can stand against my might combined with the skills of Ra'id and al-Hafiz.~ [OH84176] */
  IF ~~ THEN REPLY #84178 /* ~I'm afraid I cannot leave without the Shroud.~ */ GOTO 14
  IF ~~ THEN REPLY #84179 /* ~You really think you're that good? Al-Hafiz said you were mediocre at best.~ */ GOTO 9
  IF ~~ THEN REPLY #84180 /* ~I should like to test that claim.~ */ EXTERN ~OHHHAFIZ~ 15
END

IF ~~ THEN BEGIN 13 // from:
  SAY #84222 /* ~No concern of ours? We are the honor guard of the Unproved, you wretched clod! Divining the reason for your presence here is our ONLY concern.~ [OH84222] */
  IF ~~ THEN EXTERN ~OHHQAIS~ 7
END

IF ~~ THEN BEGIN 14 // from: 12.0
  SAY #84224 /* ~Are... are you refusing to do as I bid you?~ [OH84224] */
  IF ~~ THEN REPLY #84225 /* ~I'm afraid I am.~ */ GOTO 18
  IF ~~ THEN REPLY #84226 /* ~Are... are you as stupid as you sound?~ */ GOTO 15
  IF ~~ THEN REPLY #84238 /* ~I am no man's servant.~ */ GOTO 15
END

IF ~~ THEN BEGIN 15 // from: 14.1 14.2
  SAY #84245 /* ~Your hubris is your destruction, you repugnant simpleton!~ [OH84245] */
  IF ~~ THEN DO ~AddJournalEntry(85178,INFO)
Enemy()
ActionOverride("OHHHAFIZ",Enemy())
ActionOverride("OHHQAIS",Enemy())
~ EXIT
END

IF ~~ THEN BEGIN 16 // from:
  SAY #84248 /* ~What monumental delusion makes you think for even a second that your opinion means anything? To anyone at all, never mind the greatest mystical minds of the mighty caliphate of Hawal?~ [OH84248] */
  IF ~~ THEN EXTERN ~OHHHAFIZ~ 19
END

IF ~~ THEN BEGIN 17 // from:
  SAY #84256 /* ~And now you threaten us. Were you a child, I'd find your impertinence amusing.~ [OH84256] */
  IF ~~ THEN EXTERN ~OHHQAIS~ 9
END

IF ~~ THEN BEGIN 18 // from: 14.0
  SAY #84261 /* ~Were you a child, I'd find your impertinence amusing.~ [OH84261] */
  IF ~~ THEN EXTERN ~OHHQAIS~ 9
END

IF ~  Global("OHH_shairs_iqbal","OH7200",1)
~ THEN BEGIN 19 // from:
  SAY #84151 /* ~You have fought valiantly on my behalf. As a reward, I shall grant you one boon. What would you have?~ [OH84151] */
  IF ~~ THEN REPLY #84152 /* ~I seek only to explore the tomb.~ */ DO ~SetGlobal("OHH_shairs_iqbal","OH7200",2)
~ GOTO 22
  IF ~~ THEN REPLY #84153 /* ~A way out of here.~ */ DO ~SetGlobal("OHH_shairs_iqbal","OH7200",2)
~ GOTO 20
  IF ~~ THEN REPLY #84154 /* ~I want the Shroud of the Unproved.~ */ DO ~SetGlobal("OHH_shairs_iqbal","OH7200",2)
~ GOTO 21
END

IF ~~ THEN BEGIN 20 // from: 19.1
  SAY #84155 /* ~I have only one to offer you.~ [OH84155] */
  IF ~~ THEN DO ~AddJournalEntry(85182,INFO)
Enemy()
~ EXIT
END

IF ~~ THEN BEGIN 21 // from: 19.2
  SAY #84157 /* ~Unfortunately, I cannot give you that. I am sworn to defend the Unproved from those who covet his treasure. So while I thank you for your assistance in dealing with the other sha'irs, I must also destroy you. You have my sincere gratitude and heartfelt apologies.~ [OH84157] */
  IF ~~ THEN DO ~AddJournalEntry(85182,INFO)
Enemy()
~ EXIT
END

IF ~~ THEN BEGIN 22 // from: 19.0
  SAY #84158 /* ~I am sworn to defend the crypt from those who would purloin the Unproved's treasure. What is your purpose in wanting to pass?~ [OH84158] */
  IF ~~ THEN REPLY #84160 /* ~I seek the Shroud of the Unproved.~ */ GOTO 23
  IF ~  CheckStatLT(Player1,14,CHR)
~ THEN REPLY #84162 /* ~I'm an explorer. I just want to see how other cultures deal with their respected dead.~ */ GOTO 24
  IF ~  CheckStatGT(Player1,13,CHR)
~ THEN REPLY #84162 /* ~I'm an explorer. I just want to see how other cultures deal with their respected dead.~ */ GOTO 27
  IF ~  CheckStatLT(Player1,14,CHR)
~ THEN REPLY #84163 /* ~I seek only to pay my respects to the Prophet Unproved and his mother.~ */ GOTO 24
  IF ~  CheckStatGT(Player1,13,CHR)
~ THEN REPLY #84163 /* ~I seek only to pay my respects to the Prophet Unproved and his mother.~ */ GOTO 27
END

IF ~~ THEN BEGIN 23 // from: 22.0
  SAY #84165 /* ~That is unfortunate. Knowing that, I cannot allow you to pass. Or indeed to live. Make peace with whatever gods you worship, <PRO_RACE>.~ [OH84165] */
  IF ~~ THEN DO ~AddJournalEntry(85182,INFO)
Enemy()
~ EXIT
END

IF ~~ THEN BEGIN 24 // from: 22.1 22.3
  SAY #84166 /* ~I am sorry, <PRO_RACE>, but I cannot risk letting anyone pass into the crypt. Go back from whence you came.~ [OH84166] */
  IF ~~ THEN REPLY #84169 /* ~I will, once I have the Shroud.~ */ GOTO 25
  IF ~~ THEN REPLY #84170 /* ~All right.~ */ DO ~AddJournalEntry(85181,INFO)
~ EXIT
  IF ~~ THEN REPLY #84172 /* ~You just made your final mistake, Iqbal.~ */ GOTO 26
END

IF ~~ THEN BEGIN 25 // from: 24.0
  SAY #84174 /* ~All you will receive from this place is death.~ [OH84174] */
  IF ~~ THEN DO ~AddJournalEntry(85182,INFO)
Enemy()
~ EXIT
END

IF ~~ THEN BEGIN 26 // from: 24.2
  SAY #84175 /* ~Insolent dog! Those words will be your last!~ [OH84175] */
  IF ~~ THEN DO ~AddJournalEntry(85182,INFO)
Enemy()
~ EXIT
END

IF ~~ THEN BEGIN 27 // from: 22.2 22.4
  SAY #84177 /* ~I shall allow you to pass, but take care. The prophet has many protectors. Not all are as reasonable, charitable, and humble as I.~ [OH84177] */
  IF ~~ THEN DO ~AddJournalEntry(85181,INFO)
~ EXIT
END

IF ~~ THEN BEGIN 28 // from:
  SAY #84110 /* ~You are nothing of the sort! All fall short of the glory of Iqbal al-Din!~ [OH84110] */
  IF ~~ THEN EXTERN ~OHHQAIS~ 25
END

IF ~~ THEN BEGIN 29 // from:
  SAY #84112 /* ~You dare compare yourself to me, Ra'id?~ [OH84112] */
  IF ~~ THEN EXTERN ~OHHQAIS~ 26
END
