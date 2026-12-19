// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : OHRBSM.DLG
// source   : data/Rasaad.bif
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~OHRBSM~

IF ~  Global("OHR_BLIND_TRIAL","OH4101",0)
~ THEN BEGIN 0 // from:
  SAY #79859 /* ~Welcome, truthseeker. Through yonder door lies the Blinding Sun.~ [OH79859] */
  IF ~~ THEN REPLY #79860 /* ~What trial awaits me there?~ */ GOTO 1
  IF ~~ THEN REPLY #79861 /* ~I hope you don't mind my saying so, but you make that sound completely unappealing.~ */ EXIT
  IF ~~ THEN REPLY #79862 /* ~The Twofold Goddess would blind her servants?~ */ GOTO 2
END

IF ~~ THEN BEGIN 1 // from: 0.0 2.0
  SAY #79863 /* ~Within, you will learn the dark truth of the Twofold Goddess.~ [OH79863] */
  IF ~~ THEN REPLY #79864 /* ~I thought she was a goddess of light and darkness?~ */ GOTO 3
  IF ~~ THEN REPLY #79865 /* ~Dark truth? Pass.~ */ EXIT
  IF ~  CheckStatGT(Player1,13,DEX)
~ THEN REPLY #79866 /* ~While without, you will learn the dark truth of sudden death.~ */ GOTO 8
  IF ~  CheckStatLT(Player1,14,DEX)
~ THEN REPLY #79866 /* ~While without, you will learn the dark truth of sudden death.~ */ GOTO 9
END

IF ~~ THEN BEGIN 2 // from: 0.2
  SAY #79867 /* ~Only so they might better see.~ [OH79867] */
  IF ~~ THEN GOTO 1
END

IF ~~ THEN BEGIN 3 // from: 1.0
  SAY #79868 /* ~What you say is true. It is here that you will learn to value that darkness.~ [OH79868] */
  IF ~~ THEN GOTO 5
  IF ~  IfValidForPartyDialogue("RASAAD")
~ THEN EXTERN ~RASAADJ~ 591
END

IF ~~ THEN BEGIN 4 // from:
  SAY #79870 /* ~Few of those who come to us from the Sun Soul order do. That is why this room is critically important to your understanding of the Twofold.~ [OH79870] */
  IF ~~ THEN GOTO 5
END

IF ~~ THEN BEGIN 5 // from: 3.0 4.0
  SAY #79871 /* ~As the old saying goes, there are none so blind as those who will not see. The Trial of the Blinding Sun will teach you to see things in a new light.~ [OH79871] */
  IF ~~ THEN REPLY #79872 /* ~And a new darkness.~ */ GOTO 6
  IF ~~ THEN REPLY #79873 /* ~New lights? I'm more than satisfied with the old ones, thanks.~ */ EXIT
  IF ~  CheckStatGT(Player1,13,DEX)
~ THEN REPLY #79874 /* ~Another saying you might have heard: Death comes for us all. It's here for you right now.~ */ GOTO 8
  IF ~  CheckStatLT(Player1,14,DEX)
~ THEN REPLY #79874 /* ~Another saying you might have heard: Death comes for us all. It's here for you right now.~ */ GOTO 9
END

IF ~~ THEN BEGIN 6 // from: 5.0
  SAY #79875 /* ~If you succeed, yes. Will you take the test?~ [OH79875] */
  IF ~~ THEN REPLY #79876 /* ~I will.~ */ DO ~SetGlobal("OHR_BLIND_TRIAL","OH4101",1)
~ EXIT
  IF ~  IfValidForPartyDialogue("RASAAD")
~ THEN REPLY #79877 /* ~Maybe later. Or not at all.~ */ EXTERN ~RASAADJ~ 592
  IF ~  !IfValidForPartyDialogue("RASAAD")
~ THEN REPLY #79877 /* ~Maybe later. Or not at all.~ */ EXIT
  IF ~  CheckStatGT(Player1,13,DEX)
~ THEN REPLY #79878 /* ~I'll take your life first.~ */ GOTO 8
  IF ~  CheckStatLT(Player1,14,DEX)
~ THEN REPLY #79878 /* ~I'll take your life first.~ */ GOTO 9
END

IF ~~ THEN BEGIN 7 // from:
  SAY #79880 /* ~What say you, <PRO_SIRMAAM>?~ [OH79880] */
  IF ~~ THEN REPLY #79881 /* ~Very well. Show me your Blinding Sun.~ */ DO ~SetGlobal("OHR_BLIND_TRIAL","OH4101",1)
~ EXIT
  IF ~~ THEN REPLY #79882 /* ~I say good day. Have patience, Rasaad. There'll be other, better opportunities for vengeance.~ */ EXIT
  IF ~  CheckStatGT(Player1,13,DEX)
~ THEN REPLY #79883 /* ~I say you're a head too tall. Allow me to fix that for you. ~ */ GOTO 8
  IF ~  CheckStatLT(Player1,14,DEX)
~ THEN REPLY #79883 /* ~I say you're a head too tall. Allow me to fix that for you. ~ */ GOTO 9
END

IF ~~ THEN BEGIN 8 // from: 1.2 5.2 6.3 7.2
  SAY #79884 /* ~I'll have your eyes, you wretch!~ [OH79884] */
  IF ~~ THEN DO ~SetGlobal("OHR_TEMPLE_HOSTILE","GLOBAL",1)
Enemy()
~ EXIT
END

IF ~~ THEN BEGIN 9 // from: 1.3 5.3 6.4 7.3 18.3
  SAY #79885 /* ~Assassin! Assassin in the Blinding Sun! Help!~ [OH79885] */
  IF ~~ THEN DO ~SetGlobal("OHR_TEMPLE_HOSTILE","GLOBAL",1)
Enemy()
~ EXIT
END

IF ~  Global("OHR_BLIND_TRIAL","OH4101",8)
~ THEN BEGIN 10 // from:
  SAY #79886 /* ~Well done, <PRO_SIRMAAM>. In the blinding light, your darkness has triumphed, and in doing so, you have gained new insight into the Twofold Truth.~ [OH79886] */
  IF ~~ THEN REPLY #79887 /* ~The Twofold Goddess smiles upon my endeavors.~ */ DO ~SetGlobal("OHR_BLIND_TRIAL","OH4101",9)
~ GOTO 11
  IF ~~ THEN REPLY #79888 /* ~If you say so.~ */ DO ~SetGlobal("OHR_BLIND_TRIAL","OH4101",9)
~ GOTO 12
  IF ~~ THEN REPLY #79889 /* ~Yeah, whatever.~ */ DO ~SetGlobal("OHR_BLIND_TRIAL","OH4101",9)
AddJournalEntry(85072,INFO)
~ EXIT
  IF ~~ THEN REPLY #79890 /* ~Still your tongue or I'll give you new insight into dying.~ */ DO ~SetGlobal("OHR_BLIND_TRIAL","OH4101",9)
~ GOTO 16
END

IF ~~ THEN BEGIN 11 // from: 10.0
  SAY #79891 /* ~She truly does. Remember what you've learned here today, and walk with her always.~ [OH79891] */
  IF ~  IfValidForPartyDialogue("RASAAD")
~ THEN REPLY #79892 /* ~I shall.~ */ DO ~AddJournalEntry(85072,INFO)
~ EXTERN ~RASAADJ~ 593
  IF ~  !IfValidForPartyDialogue("RASAAD")
~ THEN REPLY #79892 /* ~I shall.~ */ DO ~AddJournalEntry(85072,INFO)
~ EXIT
  IF ~~ THEN REPLY #79893 /* ~All I've learned here today is that Collus Darathon is a sadistic madman.~ */ GOTO 18
  IF ~  CheckStatGT(Player1,13,DEX)
~ THEN REPLY #79894 /* ~I'll walk with your goddess, monk. But your walking days are over. Along with your breathing days and your not dying violently at my hand days.~ */ GOTO 14
  IF ~  CheckStatLT(Player1,14,DEX)
~ THEN REPLY #79894 /* ~I'll walk with your goddess, monk. But your walking days are over. Along with your breathing days and your not dying violently at my hand days.~ */ GOTO 15
END

IF ~~ THEN BEGIN 12 // from: 10.1
  SAY #79896 /* ~Remember what you've learned here today, and you will walk always with the goddess.~ [OH79896] */
  IF ~  IfValidForPartyDialogue("RASAAD")
~ THEN REPLY #79897 /* ~I shall hold this lesson in my heart until my dying day.~ */ DO ~AddJournalEntry(85072,INFO)
~ EXTERN ~RASAADJ~ 593
  IF ~  !IfValidForPartyDialogue("RASAAD")
~ THEN REPLY #79897 /* ~I shall hold this lesson in my heart until my dying day.~ */ DO ~AddJournalEntry(85072,INFO)
~ EXIT
  IF ~~ THEN REPLY #79898 /* ~I'll make sure to do that, once I figure out what exactly it was. Did it have something to do with bats?~ */ GOTO 13
  IF ~  CheckStatGT(Player1,13,DEX)
~ THEN REPLY #79899 /* ~I'll walk with your goddess, monk. But your walking days are over. Along with your breathing days and your not dying violently at my hand days.~ */ GOTO 14
  IF ~  CheckStatLT(Player1,14,DEX)
~ THEN REPLY #79899 /* ~I'll walk with your goddess, monk. But your walking days are over. Along with your breathing days and your not dying violently at my hand days.~ */ GOTO 15
END

IF ~~ THEN BEGIN 13 // from: 12.2
  SAY #79900 /* ~Bats?~ [OH79900] */
  IF ~~ THEN REPLY #79901 /* ~Yes, because they don't need light to see... Oh, forget it.~ */ DO ~AddJournalEntry(85072,INFO)
~ EXIT
END

IF ~~ THEN BEGIN 14 // from: 11.3 12.3 16.1 16.3 18.2
  SAY #79902 /* ~Vile <PRO_RACE>! You take the Twofold gift and spit in the goddess's face! I'll see you dead for the insult!~ [OH79902] */
  IF ~~ THEN DO ~SetGlobal("OHR_TEMPLE_HOSTILE","GLOBAL",1)
Enemy()
~ EXIT
END

IF ~~ THEN BEGIN 15 // from: 11.4 12.4 16.2 16.4
  SAY #79903 /* ~Traitor! A betrayer to the Trust is in the temple! Help me!~ [OH79903] */
  IF ~~ THEN DO ~SetGlobal("OHR_TEMPLE_HOSTILE","GLOBAL",1)
Enemy()
~ EXIT
END

IF ~~ THEN BEGIN 16 // from: 10.3
  SAY #79904 /* ~You threaten a member of the Trust?~ [OH79904] */
  IF ~~ THEN REPLY #79905 /* ~Forgive me, brother. The Blinding Sun... It awakes the passions.~ */ GOTO 17
  IF ~  CheckStatGT(Player1,13,DEX)
~ THEN REPLY #79906 /* ~Didn't I just tell you to be silent?~ */ GOTO 14
  IF ~  CheckStatLT(Player1,14,DEX)
~ THEN REPLY #79906 /* ~Didn't I just tell you to be silent?~ */ GOTO 15
  IF ~  CheckStatGT(Player1,13,DEX)
~ THEN REPLY #79907 /* ~You noticed. I guess the sun wasn't so blinding after all.~ */ GOTO 14
  IF ~  CheckStatLT(Player1,14,DEX)
~ THEN REPLY #79907 /* ~You noticed. I guess the sun wasn't so blinding after all.~ */ GOTO 15
END

IF ~~ THEN BEGIN 17 // from: 16.0 18.0
  SAY #79908 /* ~I understand. May the Twofold see you to your destination.~ [OH79908] */
  IF ~~ THEN DO ~AddJournalEntry(85072,INFO)
~ EXIT
  IF ~  IfValidForPartyDialogue("RASAAD")
~ THEN DO ~AddJournalEntry(85072,INFO)
~ EXTERN ~RASAADJ~ 593
END

IF ~~ THEN BEGIN 18 // from: 11.2
  SAY #79909 /* ~You dare mock he who imparted the Twofold Truth?~ [OH79909] */
  IF ~~ THEN REPLY #79910 /* ~Please forgive my impertinence. The experience of the Blinding Sun has left me a little... raw.~ */ GOTO 17
  IF ~~ THEN REPLY #79911 /* ~I dare mock he who nearly imparted me from my life.~ */ GOTO 19
  IF ~  CheckStatGT(Player1,13,DEX)
~ THEN REPLY #79912 /* ~I'll do more than insult him, monk.~ */ GOTO 14
  IF ~  CheckStatLT(Player1,14,DEX)
~ THEN REPLY #79912 /* ~I'll do more than insult him, monk.~ */ GOTO 9
END

IF ~~ THEN BEGIN 19 // from: 18.1
  SAY #79913 /* ~Go, then! Leave this place and never return, unbeliever!~ [OH79913] */
  IF ~~ THEN DO ~SetGlobal("OHR_BULLIES","OH4101",1)
SetGlobal("ohr_blind_trial_insult","locals",1)
~ EXIT
END

IF ~  Global("OHR_BLIND_TRIAL","OH4101",9)
Global("ohr_blind_trial_insult","locals",0)
~ THEN BEGIN 20 // from:
  SAY #79886 /* ~Well done, <PRO_SIRMAAM>. In the blinding light, your darkness has triumphed, and in doing so, you have gained new insight into the Twofold Truth.~ [OH79886] */
  IF ~~ THEN EXIT
END

IF ~  Global("OHR_BLIND_TRIAL","OH4101",9)
Global("ohr_blind_trial_insult","locals",1)
~ THEN BEGIN 21 // from:
  SAY #79913 /* ~Go, then! Leave this place and never return, unbeliever!~ [OH79913] */
  IF ~~ THEN EXIT
END
