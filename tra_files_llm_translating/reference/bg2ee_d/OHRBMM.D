// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : OHRBMM.DLG
// source   : data/Rasaad.bif
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~OHRBMM~

IF ~  Global("OHR_MOON_TRIAL","OH4101",0)
~ THEN BEGIN 0 // from:
  SAY #79914 /* ~Welcome, stranger. Are you ready to face the Bright Moon?~ [OH79914] */
  IF ~~ THEN REPLY #79915 /* ~Can you tell me anything about what awaits me in the next room?~ */ GOTO 1
  IF ~~ THEN REPLY #79916 /* ~I can think of worse things to face.~ */ DO ~SetGlobal("OHR_MOON_TRIAL","OH4101",1)
~ EXIT
  IF ~~ THEN REPLY #79917 /* ~No. Nope. Uh-uh. Not even a little.~ */ EXIT
  IF ~~ THEN REPLY #79918 /* ~I am ready for anything.~ */ GOTO 4
END

IF ~~ THEN BEGIN 1 // from: 0.0
  SAY #79919 /* ~I can.~ [OH79919] */
  IF ~~ THEN REPLY #79920 /* ~Excellent.~ */ GOTO 2
  IF ~~ THEN REPLY #79921 /* ~I'd be most appreciative of any help you could give me.~ */ GOTO 7
  IF ~~ THEN REPLY #79922 /* ~Tell me, then.~ */ GOTO 7
END

IF ~~ THEN BEGIN 2 // from: 1.0
  SAY #79923 /* ~But I won't.~ [OH79923] */
  IF ~~ THEN REPLY #79924 /* ~Is there any way I can change your mind?~ */ GOTO 7
  IF ~  IfValidForPartyDialogue("RASAAD")
~ THEN REPLY #79925 /* ~Of course you won't.~ */ EXTERN ~RASAADJ~ 594
  IF ~  !IfValidForPartyDialogue("RASAAD")
~ THEN REPLY #79925 /* ~Of course you won't.~ */ GOTO 7
  IF ~  CheckStatGT(Player1,13,DEX)
~ THEN REPLY #79926 /* ~Then you're no longer of any use to me. Die, monk!~ */ GOTO 5
  IF ~  CheckStatLT(Player1,14,DEX)
~ THEN REPLY #79926 /* ~Then you're no longer of any use to me. Die, monk!~ */ GOTO 6
END

IF ~~ THEN BEGIN 3 // from:
  SAY #79928 /* ~Are you afraid, <PRO_SIRMAAM>? Do you tremble at the thought of the truths that are exposed in the bright moon's light?~ [OH79928] */
  IF ~~ THEN REPLY #79929 /* ~I have nothing to fear from the truth.~ */ EXIT
END

IF ~~ THEN BEGIN 4 // from: 0.3
  SAY #79930 /* ~Ha! Such bravado may serve you well in the Bright Moon, <PRO_SIRMAAM>. Of course, it might also spell your doom.~ [OH79930] */
  IF ~~ THEN REPLY #79931 /* ~I'll remember your words when I face the trials ahead, sister. Thank you for your wisdom.~ */ DO ~SetGlobal("OHR_MOON_TRIAL","OH4101",1)
~ EXIT
  IF ~~ THEN REPLY #79932 /* ~It's good to have options.~ */ DO ~SetGlobal("OHR_MOON_TRIAL","OH4101",1)
~ EXIT
  IF ~~ THEN REPLY #79933 /* ~I think I'll pass on finding out which for the moment.~ */ EXIT
  IF ~  CheckStatGT(Player1,13,DEX)
~ THEN REPLY #79934 /* ~Your disdain has spelled your doom, monk.~ */ GOTO 5
  IF ~  CheckStatLT(Player1,14,DEX)
~ THEN REPLY #79934 /* ~Your disdain has spelled your doom, monk.~ */ GOTO 6
END

IF ~~ THEN BEGIN 5 // from: 2.3 4.3 7.4
  SAY #79935 /* ~Show me what you've got, <PRO_RACE>!~ [OH79935] */
  IF ~~ THEN DO ~SetGlobal("OHR_TEMPLE_HOSTILE","GLOBAL",1)
Enemy()
~ EXIT
END

IF ~~ THEN BEGIN 6 // from: 2.4 4.4 7.5
  SAY #79936 /* ~I am attacked! Unbelievers have penetrated the temple! Guards! Guards!~ [OH79936] */
  IF ~~ THEN DO ~SetGlobal("OHR_TEMPLE_HOSTILE","GLOBAL",1)
Enemy()
~ EXIT
END

IF ~~ THEN BEGIN 7 // from: 1.1 1.2 2.0 2.2
  SAY #79937 /* ~There is nothing I can say that will make the Bright Moon trial any easier, for there is nothing I can say to change your heart. The truth you hold within it will lead you to triumph... or disaster.~ [OH79937] */
  IF ~  IfValidForPartyDialogue("RASAAD")
~ THEN REPLY #79938 /* ~I'll bear that in mind as I face the trial, sister. Thank you. ~ */ EXTERN ~RASAADJ~ 595
  IF ~  !IfValidForPartyDialogue("RASAAD")
~ THEN REPLY #79938 /* ~I'll bear that in mind as I face the trial, sister. Thank you. ~ */ DO ~SetGlobal("OHR_MOON_TRIAL","OH4101",1)
~ EXIT
  IF ~  IfValidForPartyDialogue("RASAAD")
~ THEN REPLY #79939 /* ~Seriously? That's all you've got for me? I don't know why I keep talking to monks, I really don't.~ */ EXTERN ~RASAADJ~ 595
  IF ~  !IfValidForPartyDialogue("RASAAD")
~ THEN REPLY #79939 /* ~Seriously? That's all you've got for me? I don't know why I keep talking to monks, I really don't.~ */ DO ~SetGlobal("OHR_MOON_TRIAL","OH4101",1)
~ EXIT
  IF ~  CheckStatGT(Player1,13,DEX)
~ THEN REPLY #79940 /* ~All I hold in my heart is contempt for you and your wretched cult. Undiluted, murderous contempt.~ */ GOTO 5
  IF ~  CheckStatLT(Player1,14,DEX)
~ THEN REPLY #79940 /* ~All I hold in my heart is contempt for you and your wretched cult. Undiluted, murderous contempt.~ */ GOTO 6
END

IF ~~ THEN BEGIN 8 // from:
  SAY #79942 /* ~You'll find out inside. May the goddess smile twice upon you.~ [OH79942] */
  IF ~~ THEN DO ~SetGlobal("OHR_MOON_TRIAL","OH4101",1)
~ EXIT
END

IF ~  Global("OHR_MOON_TRIAL","OH4101",7)
~ THEN BEGIN 9 // from:
  SAY #80121 /* ~Don't feel too bad, <CHARNAME>. Better people than you have tried to deceive that thing. All have failed. If it makes you feel better, most were killed.~ [OH80121] */
  IF ~~ THEN REPLY #80122 /* ~It's a blow, I'll admit, but I'll get over my failure in time.~ */ DO ~SetGlobal("OHR_MOON_TRIAL","OH4101",8)
SetGlobalTimer("ohr_moon_trial_reset","OH4101",14000)
~ GOTO 12
  IF ~~ THEN REPLY #80123 /* ~It does, actually.~ */ DO ~SetGlobal("OHR_MOON_TRIAL","OH4101",8)
SetGlobalTimer("ohr_moon_trial_reset","OH4101",14000)
~ EXIT
  IF ~  CheckStatGT(Player1,13,DEX)
~ THEN REPLY #80124 /* ~Killing you will make me feel substantially better.~ */ DO ~SetGlobal("OHR_MOON_TRIAL","OH4101",8)
~ GOTO 10
  IF ~  !CheckStatGT(Player1,13,DEX)
~ THEN REPLY #80124 /* ~Killing you will make me feel substantially better.~ */ DO ~SetGlobal("OHR_MOON_TRIAL","OH4101",8)
~ GOTO 11
END

IF ~~ THEN BEGIN 10 // from: 9.2
  SAY #80125 /* ~Show me what you've got!~ [OH80125] */
  IF ~~ THEN DO ~SetGlobal("OHR_TEMPLE_HOSTILE","GLOBAL",1)
Enemy()
~ EXIT
END

IF ~~ THEN BEGIN 11 // from: 9.3
  SAY #80126 /* ~I am attacked! Unbelievers have penetrated the temple! Guards! Guards!~ [OH80126] */
  IF ~~ THEN DO ~SetGlobal("OHR_TEMPLE_HOSTILE","GLOBAL",1)
Enemy()
~ EXIT
END

IF ~~ THEN BEGIN 12 // from: 9.0
  SAY #80810 /* ~See that you do so outside the temple. Some of my fellows are less tolerant towards failure than I.~ [OH80810] */
  IF ~~ THEN DO ~SetGlobal("OHR_BULLIES","OH4101",1)
~ EXIT
END

IF ~  Global("OHR_MOON_TRIAL","OH4101",8)
~ THEN BEGIN 13 // from:
  SAY #80121 /* ~Don't feel too bad, <CHARNAME>. Better people than you have tried to deceive that thing. All have failed. If it makes you feel better, most were killed.~ [OH80121] */
  IF ~~ THEN EXIT
END

IF ~  Global("OHR_MOON_TRIAL","OH4101",9)
~ THEN BEGIN 14 // from:
  SAY #80108 /* ~Congratulations, <CHARNAME>. You have proven yourself in the light of the Bright Moon.~ [OH80108] */
  IF ~~ THEN REPLY #80109 /* ~The light exposed my secrets and revealed the Truth. A Twofold blessing.~ */ EXIT
  IF ~~ THEN REPLY #80110 /* ~Well, hooray for me.~ */ EXIT
  IF ~~ THEN REPLY #80111 /* ~All that's been proven is your false goddess's failings.~ */ GOTO 15
END

IF ~~ THEN BEGIN 15 // from: 14.2
  SAY #80112 /* ~You speak ill of the Twofold?~ [OH80112] */
  IF ~~ THEN REPLY #80113 /* ~No, never. Forgive me—the Light of the Bright Moon has left me disoriented. I am not myself.~ */ GOTO 16
  IF ~~ THEN REPLY #80114 /* ~Who, me? I don't think so. Well, gotta go.~ */ EXIT
  IF ~  CheckStatGT(Player1,13,DEX)
~ THEN REPLY #80115 /* ~I'll do more than just speak ill of your sham deity, monk! Die!~ */ GOTO 17
  IF ~  CheckStatLT(Player1,14,DEX)
~ THEN REPLY #80115 /* ~I'll do more than just speak ill of your sham deity, monk! Die!~ */ GOTO 18
END

IF ~~ THEN BEGIN 16 // from: 15.0
  SAY #80116 /* ~It can do that. Take some time to reflect upon what you learned in the light. You'll feel better soon.~ [OH80116] */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 17 // from: 15.2
  SAY #80117 /* ~Show me what you've got!~ [OH80117] */
  IF ~~ THEN DO ~SetGlobal("OHR_TEMPLE_HOSTILE","GLOBAL",1)
AddJournalEntry(85077,INFO)
Enemy()
~ EXIT
END

IF ~~ THEN BEGIN 18 // from: 15.3
  SAY #80118 /* ~I am attacked! Unbelievers have penetrated the temple! Guards! Guards!~ [OH80118] */
  IF ~~ THEN DO ~SetGlobal("OHR_TEMPLE_HOSTILE","GLOBAL",1)
AddJournalEntry(85077,INFO)
Enemy()
~ EXIT
END
