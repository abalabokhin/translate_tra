// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : OHRHMKEL.DLG
// source   : data/Rasaad.bif
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~OHRHMKEL~

IF ~~ THEN BEGIN 0 // from: 5.2 6.2 9.2 14.3 15.2 16.4 18.2
  SAY #77902 /* ~Assassins! There are assassins among us! Help me!~ [OH77902] */
  IF ~~ THEN DO ~SetGlobal("OHR_CULT_HOSTILE","GLOBAL",1)
Enemy()
~ EXIT
END

IF ~  NumberOfTimesTalkedTo(0)
~ THEN BEGIN 1 // from:
  SAY #77903 /* ~Hello, hello! And how are you this evening?~ [OH77903] */
  IF ~~ THEN REPLY #77904 /* ~We're doing fine.~ */ GOTO 2
  IF ~~ THEN REPLY #77905 /* ~Can't talk now. Meditating on heretical belief. Leave me be.~ */ EXIT
  IF ~  IfValidForPartyDialogue("VICONIA")
~ THEN REPLY #77906 /* ~Impatient.~ */ EXTERN ~VICONIJ~ 212
  IF ~  !IfValidForPartyDialogue("VICONIA")
~ THEN REPLY #77906 /* ~Impatient.~ */ GOTO 6
END

IF ~~ THEN BEGIN 2 // from: 1.0
  SAY #77907 /* ~I am glad to hear it. Someday soon, we will be able to hold these meetings in more auspicious surroundings. For now, I hope you're comfortable.~ [OH77907] */
  IF ~~ THEN REPLY #77908 /* ~We're fine.~ */ GOTO 4
  IF ~~ THEN REPLY #77909 /* ~I'd be more comfortable if I knew more about this Collus Darathon.~ */ GOTO 6
  IF ~~ THEN REPLY #77910 /* ~I would be, were it not for this monk who keeps badgering me about my comfort.~ */ GOTO 3
END

IF ~~ THEN BEGIN 3 // from: 2.2 4.2
  SAY #77911 /* ~I meant no offense. Have a good evening.~ [OH77911] */
  IF ~~ THEN EXIT
END

IF ~  !NumberOfTimesTalkedTo(0)
~ THEN BEGIN 4 // from: 2.0
  SAY #77912 /* ~Well, if there's anything I can do to help you, do let me know. My name is Kelner.~ [OH77912] */
  IF ~~ THEN REPLY #77913 /* ~Thank you, Kelner. We'll do that.~ */ EXIT
  IF ~~ THEN REPLY #77914 /* ~Well, now that you mention it, Kelner, there is something you can do to help me.~ */ GOTO 5
  IF ~~ THEN REPLY #77915 /* ~The only thing you can do to help me is leave. Now.~ */ GOTO 3
END

IF ~~ THEN BEGIN 5 // from: 4.1
  SAY #77916 /* ~Oh? What is that?~ [OH77916] */
  IF ~~ THEN REPLY #77917 /* ~I'd like to meet this Collus Darathon.~ */ GOTO 14
  IF ~~ THEN REPLY #77918 /* ~I'm a seeker, Kelner. I want something to believe in. The heresy—I mean, the Twofold Goddess's claims are so new. How can you have faith in Collus Darathon?~ */ GOTO 8
  IF ~~ THEN REPLY #77919 /* ~Die screaming.~ */ GOTO 0
END

IF ~~ THEN BEGIN 6 // from: 1.3 2.1
  SAY #77920 /* ~I understand your anxiety, <PRO_BROTHERSISTER>. Believe me when I say that what you learn tonight will be well worth the wait.~ [OH77920] */
  IF ~~ THEN REPLY #77921 /* ~I hope you're right.~ */ EXIT
  IF ~~ THEN REPLY #77922 /* ~I'm unconvinced that my life will be changed by exposure to heresy.~ */ GOTO 7
  IF ~~ THEN REPLY #77923 /* ~I'm done waiting. And you're done breathing.~ */ GOTO 0
END

IF ~~ THEN BEGIN 7 // from: 6.1
  SAY #77924 /* ~Rest assured, I know exactly what you're thinking.~ [OH77924] */
  IF ~~ THEN GOTO 8
  IF ~  IfValidForPartyDialogue("VICONIA")
~ THEN EXTERN ~VICONIJ~ 213
END

IF ~~ THEN BEGIN 8 // from: 5.1 7.0
  SAY #77925 /* ~After years in the Sun Soul order, you can imagine how hard it was for me to accept the truth of the Twofold into my heart.~ [OH77925] */
  IF ~~ THEN REPLY #77926 /* ~That's what I don't understand. How could you accept the her—I mean, the truth?~ */ GOTO 9
  IF ~~ THEN REPLY #77927 /* ~I look forward to hearing about it some other time.~ */ EXIT
  IF ~~ THEN REPLY #77928 /* ~It's amazing to me that Selûne and Shar haven't corrected this error years ago.~ */ GOTO 12
END

IF ~~ THEN BEGIN 9 // from: 8.0
  SAY #77929 /* ~I resisted at first. 'Twas Darathon who guided me to the Twofold revelation. He showed me the evidence of the Sharran and Selûnite suppression. Powerful forces have conspired to paint the Twofold Truth as heresy.~ [OH77929] */
  IF ~~ THEN REPLY #77930 /* ~Powerful forces? You speak of those who command the Sharrans and Selûnites?~ */ GOTO 10
  IF ~~ THEN REPLY #77931 /* ~But Collus Darathon knows the truth.~ */ GOTO 11
  IF ~~ THEN REPLY #77932 /* ~Powerful forces are also conspiring to paint this amphitheater with your blood.~ */ GOTO 0
END

IF ~~ THEN BEGIN 10 // from: 9.0
  SAY #77933 /* ~I do.~ [OH77933] */
  IF ~~ THEN GOTO 21
END

IF ~~ THEN BEGIN 11 // from: 9.1
  SAY #77934 /* ~He does. You'll see, <PRO_RACE>. After tonight, all will be revealed.~ [OH77934] */
  IF ~~ THEN EXIT
  IF ~  IfValidForPartyDialogue("VICONIA")
~ THEN EXTERN ~VICONIJ~ 214
END

IF ~~ THEN BEGIN 12 // from: 8.2
  SAY #77935 /* ~Powerful forces have conspired to obscure the truth.~ [OH77935] */
  IF ~~ THEN GOTO 21
END

IF ~~ THEN BEGIN 13 // from:
  SAY #77936 /* ~Revealing the truth of the Twofold Goddess has made Master Darathon many enemies. He is far from the city, in a safe place.~ [OH77936] */
  IF ~~ THEN REPLY #77937 /* ~A shame. I'd hoped to meet him.~ */ GOTO 14
  IF ~~ THEN REPLY #77938 /* ~Ah well. I'll meet him some other day, perhaps.~ */ EXIT
  IF ~~ THEN REPLY #77939 /* ~He lacks the conviction to stand up and take personal responsibility for his heresy?~ */ GOTO 17
END

IF ~~ THEN BEGIN 14 // from: 5.0 13.0
  SAY #77940 /* ~You may get the opportunity, if you choose to join the Twofold Trust.~ [OH77940] */
  IF ~  IfValidForPartyDialogue("VICONIA")
~ THEN REPLY #77941 /* ~How would I do that?~ */ EXTERN ~VICONIJ~ 215
  IF ~  !IfValidForPartyDialogue("VICONIA")
~ THEN REPLY #77941 /* ~How would I do that?~ */ GOTO 15
  IF ~~ THEN REPLY #77942 /* ~That's definitely something worth considering after I've exhausted all other available options.~ */ GOTO 17
  IF ~~ THEN REPLY #77943 /* ~Only a fool would willingly join in your heresy.~ */ GOTO 0
END

IF ~~ THEN BEGIN 15 // from: 14.1
  SAY #77944 /* ~After the meeting is finished, you will be invited to answer a few questions. Depending on your answers, you may be asked to join the Trust.~ [OH77944] */
  IF ~~ THEN REPLY #77945 /* ~I look forward to the opportunity.~ */ EXIT
  IF ~~ THEN REPLY #77946 /* ~What sort of questions?~ */ GOTO 18
  IF ~~ THEN REPLY #77947 /* ~The only answer I will have is to invite the questioner to join the dead.~ */ GOTO 0
END

IF ~~ THEN BEGIN 16 // from:
  SAY #77948 /* ~Why do you ask...?~ [OH77948] */
  IF ~  CheckStatGT(Player1,11,CHR)
~ THEN REPLY #77949 /* ~I seek the truth in the shadows and the light.~ */ GOTO 24
  IF ~  CheckStatLT(Player1,12,CHR)
~ THEN REPLY #77949 /* ~I seek the truth in the shadows and the light.~ */ GOTO 17
  IF ~  CheckStatGT(Player1,13,CHR)
~ THEN REPLY #77950 /* ~He's offended both the Sun Soul and Sharran philosophies. That's the kind of guy I want to know more about.~ */ GOTO 24
  IF ~  CheckStatLT(Player1,14,CHR)
~ THEN REPLY #77950 /* ~He's offended both the Sun Soul and Sharran philosophies. That's the kind of guy I want to know more about.~ */ GOTO 17
  IF ~~ THEN REPLY #77951 /* ~I would know everything there is to know about people I plan to kill.~ */ GOTO 0
END

IF ~~ THEN BEGIN 17 // from: 13.2 14.2 16.1 16.3
  SAY #77952 /* ~I don't like your attitude. Listen well to what's said here tonight—perhaps you'll learn something.~ [OH77952] */
  IF ~~ THEN DO ~EscapeArea()
~ EXIT
  IF ~  IfValidForPartyDialogue("VICONIA")
~ THEN EXTERN ~VICONIJ~ 216
END

IF ~~ THEN BEGIN 18 // from: 15.1
  SAY #77953 /* ~Nothing too difficult. You'll be asked what you know about the Twofold Goddess, why you would join in her service, and what you have to offer the Trust.~ [OH77953] */
  IF ~  Global("OHR_HAMMER_SPEECH","OH4000",0)
!Dead("OHRHHELM")
IfValidForPartyDialogue("RASAAD")
~ THEN REPLY #77954 /* ~I have spent my life searching for something I could believe in, to no avail. Yet something about this Twofold Goddess speaks to a deep part of me. I find myself compelled, as never before in my life, to serve her.~ */ GOTO 26
  IF ~~ THEN REPLY #77955 /* ~That could get difficult, seeing as I know nothing about the Twofold Goddess. Could you tell me more?~ */ GOTO 20
  IF ~~ THEN REPLY #77956 /* ~All I have to offer the Trust is its quick and well-deserved death.~ */ GOTO 0
END

IF ~~ THEN BEGIN 19 // from:
  SAY #77957 /* ~The Twofold Trust needs a <PRO_MANWOMAN> like you. I'll put in a good word for you with Hammerhelm.~ */
  IF ~~ THEN REPLY #77958 /* ~Many thanks.~ */ EXIT
END

IF ~~ THEN BEGIN 20 // from: 18.1
  SAY #77959 /* ~The idea that Selûne and Shar are but aspects of a Twofold Goddess originated with the goddess herself. It's well known that the so-called "sisters" originally believed themselves a single being.~ [OH77959] */
  IF ~  IfValidForPartyDialogue("VICONIA")
~ THEN REPLY #77960 /* ~So what happened to change that?~ */ EXTERN ~VICONIJ~ 217
  IF ~  !IfValidForPartyDialogue("VICONIA")
~ THEN REPLY #77960 /* ~So what happened to change that?~ */ GOTO 21
END

IF ~~ THEN BEGIN 21 // from: 10.0 12.0 20.1
  SAY #77961 /* ~The light-shadow duality inherent to the Twofold stands in stark contrast to Selûne worshippers' devotion to their so-called "illumination." And so the lie of the schism between the "sisters" was born—a lie told to keep the gullible from turning their backs on Selûne.~ */
  IF ~~ THEN REPLY #77962 /* ~And Shar's worshippers?~ */ DO ~AddJournalEntry(85018,INFO)
~ GOTO 23
  IF ~~ THEN REPLY #77963 /* ~That's easy to say, but where is the evidence?~ */ DO ~AddJournalEntry(85018,INFO)
~ GOTO 24
  IF ~  IfValidForPartyDialogue("VICONIA")
~ THEN REPLY #77964 /* ~One of many lies being told about Shar and Selûne, I suspect.~ */ DO ~AddJournalEntry(85018,INFO)
~ EXTERN ~VICONIJ~ 218
  IF ~  !IfValidForPartyDialogue("VICONIA")
~ THEN REPLY #77964 /* ~One of many lies being told about Shar and Selûne, I suspect.~ */ DO ~AddJournalEntry(85018,INFO)
~ GOTO 22
END

IF ~~ THEN BEGIN 22 // from: 21.3
  SAY #77965 /* ~Indeed. So many lies have been told of the Twofold Goddess that it was very difficult, nearly impossible, to determine the truth—until Collus discovered it.~ */
  IF ~  IfValidForPartyDialogue("VICONIA")
~ THEN REPLY #77966 /* ~How did he manage that?~ */ EXTERN ~VICONIJ~ 219
  IF ~  !IfValidForPartyDialogue("VICONIA")
~ THEN REPLY #77966 /* ~How did he manage that?~ */ GOTO 24
  IF ~~ THEN REPLY #77967 /* ~You've explained how Selûne's followers came to deny the Twofold Goddess. What of Shar's?~ */ GOTO 23
  IF ~~ THEN REPLY #77968 /* ~I look forward to hearing more about that.~ */ EXIT
END

IF ~~ THEN BEGIN 23 // from: 21.0 22.2
  SAY #77969 /* ~As with Selûne, Shar's servants originally worshipped the Twofold. Those who would become leaders of the Sharran sect also feared losing followers. To forestall such a loss, they embraced the Selûnites' lies. In the inquisition that followed, hundreds of the Twofold faithful were slaughtered. The Sharran's masters claimed they were purging their ranks of the weak, but the truth is they, like the Selûnites, acted out of fear of the truth.~ */
  IF ~~ THEN GOTO 24
END

IF ~~ THEN BEGIN 24 // from: 16.0 16.2 21.1 22.1 23.0 25.0
  SAY #77970 /* ~You'll learn more during the address. Excuse me.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 25 // from:
  SAY #86518 /* ~This drow's attitude is beginning to wear on me. The history and evidence of our faith will be put before you tonight.~ [OH86518] */
  IF ~~ THEN GOTO 24
END

IF ~~ THEN BEGIN 26 // from: 18.0
  SAY #78338 /* ~You speak earnestly and from the heart. Come with me. I've someone you should meet.~ */
  IF ~~ THEN DO ~SetGlobal("OHR_HAMMER_BACKSTAGE","OH4000",1)
ClearAllActions()
StartCutSceneMode()
StartCutScene("OHRCUT02")
~ EXIT
END

IF ~  RandomNum(4,1)
!Global("OHR_CULT_BERSERK","OH4000",0)
~ THEN BEGIN 27 // from:
  SAY #77892 /* ~Greetings, seeker.~ */
  IF ~~ THEN EXIT
END

IF ~  RandomNum(4,2)
!Global("OHR_CULT_BERSERK","OH4000",0)
~ THEN BEGIN 28 // from:
  SAY #77893 /* ~A good <DAYNIGHTALL> to you, <PRO_SIRMAAM>.~ */
  IF ~~ THEN EXIT
END

IF ~  RandomNum(4,3)
!Global("OHR_CULT_BERSERK","OH4000",0)
~ THEN BEGIN 29 // from:
  SAY #77896 /* ~May the goddess smile twice upon you.~ */
  IF ~~ THEN EXIT
END

IF ~  RandomNum(4,4)
!Global("OHR_CULT_BERSERK","OH4000",0)
~ THEN BEGIN 30 // from:
  SAY #77900 /* ~Huh. How disappointing. I thought the Trust had standards...~ */
  IF ~~ THEN EXIT
END
