// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : OHRHERAT.DLG
// source   : data/Rasaad.bif
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~OHRHERAT~

IF ~~ THEN BEGIN 0 // from:
  SAY #78863 /* ~I doubt that very much.~ [OH78863] */
  IF ~~ THEN REPLY #78864 /* ~What's your name? What happened to you?~ */ GOTO 1
  IF ~~ THEN REPLY #78865 /* ~You heard her. Let's be on our way.~ */ EXTERN ~RASAADJ~ 502
END

IF ~~ THEN BEGIN 1 // from: 0.0
  SAY #78866 /* ~I am Herath. What happened to me? I failed to prove my worth to the Twofold Goddess, that's what happened to me.~ [OH78866] */
  IF ~~ THEN REPLY #78867 /* ~How were you asked to prove your worth to her? Was the beating part of your trials or a consequence of failing it?~ */ EXTERN ~RASAADJ~ 503
  IF ~  IfValidForPartyDialogue("VICONIA")
~ THEN REPLY #78868 /* ~The Twofold Goddess beat you up?~ */ EXTERN ~VICONIJ~ 202
  IF ~  !IfValidForPartyDialogue("VICONIA")
~ THEN REPLY #78868 /* ~The Twofold Goddess beat you up?~ */ GOTO 2
  IF ~  IfValidForPartyDialogue("MINSC")
~ THEN REPLY #78869 /* ~It would seem Darathon has rigorous guidelines for whom he'll take into his trusts.~ */ EXTERN ~MINSCJ~ 245
  IF ~  !IfValidForPartyDialogue("MINSC")
~ THEN REPLY #78869 /* ~It would seem Darathon has rigorous guidelines for whom he'll take into his trusts.~ */ GOTO 2
END

IF ~~ THEN BEGIN 2 // from: 1.2 1.4
  SAY #78875 /* ~I lacked the resolve necessary to serve as a member of the Trust.~ [OH78875] */
  IF ~~ THEN REPLY #78876 /* ~And how did they test that resolve?~ */ GOTO 3
  IF ~~ THEN REPLY #78877 /* ~So they beat you up.~ */ GOTO 3
  IF ~~ THEN REPLY #78878 /* ~And yet they let you live. I'm not sure I approve.~ */ GOTO 5
END

IF ~~ THEN BEGIN 3 // from: 2.0 2.1
  SAY #78879 /* ~I held my tongue for three beatings in the Room of Pain. But the fourth broke me.~ [OH78879] */
  IF ~~ THEN REPLY #78880 /* ~The Room of Pain is part of the temple?~ */ DO ~SetGlobal("OHR_PAIN_ROOM","OH4100",1)
~ EXTERN ~RASAADJ~ 504
  IF ~~ THEN REPLY #78881 /* ~The Room of what now? "The Room of Pain"? Could you expand on that a bit, please?~ */ DO ~SetGlobal("OHR_PAIN_ROOM","OH4100",1)
~ GOTO 9
  IF ~~ THEN REPLY #78882 /* ~You were broken, but not killed?~ */ DO ~SetGlobal("OHR_PAIN_ROOM","OH4100",1)
~ GOTO 5
END

IF ~~ THEN BEGIN 4 // from:
  SAY #78884 /* ~Barbarism? Far from it. The Twofold trials clear the mind and allow one to focus oneself purely on the goddess's truth. The failure was mine and mine alone.~ [OH78884] */
  IF ~~ THEN GOTO 5
  IF ~  IfValidForPartyDialogue("VICONIA")
~ THEN EXTERN ~VICONIJ~ 203
END

IF ~~ THEN BEGIN 5 // from: 2.2 3.2 4.0
  SAY #78885 /* ~Unable to endure any more, I fled the temple, barely escaping with my life. I must get away from here before they find me.~ */
  IF ~~ THEN REPLY #78886 /* ~I take it they deal harshly with failure.~ */ GOTO 12
  IF ~~ THEN REPLY #78887 /* ~I guess things could be worse.~ */ GOTO 8
  IF ~~ THEN REPLY #78888 /* ~The Twofold Trust is merciful indeed.~ */ EXTERN ~RASAADJ~ 505
END

IF ~~ THEN BEGIN 6 // from: 7.0 11.1
  SAY #78893 /* ~You know not what you say. Collus Darathon is a great man.~ [OH78893] */
  IF ~~ THEN REPLY #78894 /* ~You've met him?~ */ GOTO 9
  IF ~~ THEN REPLY #78895 /* ~He had you beaten nigh unto death and you call him a great man?~ */ GOTO 9
END

IF ~~ THEN BEGIN 7 // from:
  SAY #78896 /* ~The Twofold Trust has a leader.~ [OH78896] */
  IF ~~ THEN REPLY #78897 /* ~Its leader is a vile dog who must be put down so the rest of his pack can prosper.~ */ GOTO 6
  IF ~~ THEN REPLY #78898 /* ~Yeah, well, we can fix that.~ */ GOTO 11
  IF ~~ THEN REPLY #78899 /* ~Not for long.~ */ GOTO 10
END

IF ~~ THEN BEGIN 8 // from: 5.1
  SAY #78900 /* ~Much worse.~ [OH78900] */
  IF ~~ THEN GOTO 12
END

IF ~~ THEN BEGIN 9 // from: 3.1 6.0 6.1
  SAY #78901 /* ~I don't want to talk about it. I've a long journey ahead of me. Let me be on my way.~ [OH78901] */
  IF ~~ THEN REPLY #78902 /* ~We sought only to help you, madam. Farewell.~ */ DO ~AddJournalEntry(85036,INFO)
EscapeArea()
~ EXIT
  IF ~~ THEN REPLY #78903 /* ~Can I come with you? I've got a feeling your company would be preferable to what awaits us at the temple.~ */ EXTERN ~RASAADJ~ 506
  IF ~~ THEN REPLY #78904 /* ~As you wish.~ */ DO ~AddJournalEntry(85036,INFO)
EscapeArea()
~ EXIT
END

IF ~~ THEN BEGIN 10 // from: 7.2
  SAY #78907 /* ~What are you saying—?~ [OH78907] */
  IF ~~ THEN REPLY #78908 /* ~Nothing with which you should concern yourself. Fare you well, Herath.~ */ DO ~AddJournalEntry(85036,INFO)
EscapeArea()
~ EXIT
  IF ~~ THEN REPLY #78909 /* ~Your mistreatment will soon be avenged.~ */ GOTO 11
  IF ~~ THEN REPLY #78910 /* ~Collus Darathon is a rabid dog. We'll not allow him to spread his sickness any further.~ */ GOTO 11
END

IF ~~ THEN BEGIN 11 // from: 7.1 10.1 10.2
  SAY #78911 /* ~No, you mustn't take up arms against the Trust.~ [OH78911] */
  IF ~~ THEN REPLY #78912 /* ~Why not?~ */ GOTO 13
  IF ~~ THEN REPLY #78913 /* ~Not the Trust. Just its leader.~ */ GOTO 6
  IF ~  CheckStatGT(Player1,13,STR)
~ THEN REPLY #78914 /* ~Darathon's fate is sealed.~ */ DO ~EscapeArea()
~ EXIT
  IF ~  CheckStatLT(Player1,14,STR)
~ THEN REPLY #78914 /* ~Darathon's fate is sealed.~ */ GOTO 19
END

IF ~~ THEN BEGIN 12 // from: 5.0 8.0
  SAY #78915 /* ~And so they should. I am not worthy of the Twofold's gift.~ */
  IF ~~ THEN GOTO 13
END

IF ~~ THEN BEGIN 13 // from: 11.0 12.0
  SAY #78917 /* ~The Twofold Truth was a revelation to me. I realized that the past was past, that I might finally know the light as I do the darkness.~ [OH78917] */
  IF ~~ THEN REPLY #78918 /* ~To know the light is a worthy goal.~ */ GOTO 14
  IF ~~ THEN REPLY #78919 /* ~Yet here you are, on the edge of the final darkness.~ */ GOTO 16
  IF ~~ THEN REPLY #78920 /* ~You failed the test. You walk in shadow still.~ */ GOTO 16
END

IF ~~ THEN BEGIN 14 // from: 13.0
  SAY #78921 /* ~Those who would join the Trust must know light and darkness both.~ [OH78921] */
  IF ~~ THEN GOTO 17
  IF ~  IfValidForPartyDialogue("VICONIA")
~ THEN EXTERN ~VICONIJ~ 205
END

IF ~~ THEN BEGIN 15 // from:
  SAY #87237 /* ~You still hold Shar's lies to your heart. I pity you.~ [OH87237] */
  IF ~~ THEN EXTERN ~VICONIJ~ 206
END

IF ~~ THEN BEGIN 16 // from: 13.1 13.2
  SAY #78922 /* ~I walk with hope. That is something the Dark Moon order never gave me.~ */
  IF ~~ THEN REPLY #78923 /* ~So even now, you would continue to follow the Twofold Truth?~ */ GOTO 17
END

IF ~~ THEN BEGIN 17 // from: 14.0 16.0
  SAY #78924 /* ~I will take time to heal, to commune with the Twofold Goddess, to find the resolve I lacked today.~ [OH78924] */
  IF ~~ THEN REPLY #78925 /* ~I wish you luck in your efforts.~ */ DO ~AddJournalEntry(85036,INFO)
EscapeArea()
~ EXIT
  IF ~~ THEN REPLY #78926 /* ~You're utterly, utterly mad.~ */ GOTO 18
  IF ~~ THEN REPLY #78927 /* ~You believe yourself worthy, even now? Allow me to dispel any notions of adequacy you cling to.~ */ GOTO 20
END

IF ~~ THEN BEGIN 18 // from: 17.1
  SAY #78928 /* ~Mad? No, at least I see things clearly. Now let me be on my way. I've a long journey ahead of me.~ [OH78928] */
  IF ~~ THEN REPLY #78929 /* ~Very long indeed.~ */ DO ~AddJournalEntry(85036,INFO)
EscapeArea()
~ EXIT
  IF ~~ THEN REPLY #78930 /* ~Don't let us stop you. Hell, I'm not sure anything could stop you, bloody lunatic that you are.~ */ DO ~AddJournalEntry(85036,INFO)
EscapeArea()
~ EXIT
  IF ~~ THEN REPLY #78931 /* ~Begone. I'll waste no more time with the likes of you.~ */ DO ~AddJournalEntry(85036,INFO)
EscapeArea()
~ EXIT
END

IF ~~ THEN BEGIN 19 // from: 11.3
  SAY #78932 /* ~No, no, no! I'll not stand idly by while you plot the death of a great man!~ [OH78932] */
  IF ~~ THEN DO ~AddJournalEntry(85037,INFO)
Enemy()
~ EXIT
END

IF ~~ THEN BEGIN 20 // from: 17.2
  SAY #78933 /* ~You'll not take me without a fight, vulture!~ [OH78933] */
  IF ~~ THEN DO ~AddJournalEntry(85037,INFO)
Enemy()
~ EXIT
END
