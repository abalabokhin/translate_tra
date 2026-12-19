// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : OHRTRUTH.DLG
// source   : data/Rasaad.bif
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~OHRTRUTH~

IF ~  NumberOfTimesTalkedTo(0)
InParty("RASAAD")
False()
~ THEN BEGIN 0 // from:
  SAY #79944 /* ~Greetings, Rasaad.~ [OH79944] */
  IF ~~ THEN REPLY #79945 /* ~It knows your name?~ */ GOTO 1
  IF ~~ THEN REPLY #79946 /* ~Oh hey, have you two met before?~ */ GOTO 5
  IF ~~ THEN REPLY #79947 /* ~What new monstrosity has Darathon inflicted upon us now?~ */ GOTO 2
END

IF ~~ THEN BEGIN 1 // from: 0.0 2.0
  SAY #79948 /* ~I know all there is to know of you, <CHARNAME>.~ [OH79948] */
  IF ~~ THEN REPLY #79949 /* ~I believe you.~ */ EXTERN ~RASAADJ~ 597
  IF ~~ THEN REPLY #79950 /* ~Really? Great! Could you tell me where I left the keys to my apartment in Athkatla?~ */ GOTO 5
  IF ~~ THEN REPLY #79951 /* ~You know nothing of me, monster.~ */ GOTO 3
END

IF ~~ THEN BEGIN 2 // from: 0.2
  SAY #79952 /* ~You should not blame Darathon for your own actions. You came here of your own free will. Do not deny it.~ [OH79952] */
  IF ~~ THEN GOTO 1
END

IF ~~ THEN BEGIN 3 // from: 1.2
  SAY #79953 /* ~Then let us change that.~ [OH79953] */
  IF ~~ THEN REPLY #79954 /* ~How?~ */ EXTERN ~RASAADJ~ 597
  IF ~~ THEN REPLY #79955 /* ~Walked right into that one, didn't I?~ */ EXTERN ~RASAADJ~ 597
  IF ~~ THEN REPLY #79956 /* ~All you need know is that I am <CHARNAME>, and I am your death.~ */ GOTO 4
END

IF ~~ THEN BEGIN 4 // from: 3.2
  SAY #79957 /* ~I know you're an arrogant fool, who will now pay the price for that arrogance.~ [OH79957] */
  IF ~~ THEN DO ~CreateCreatureObject("ohrshado",Player1,0,0,0)
DestroySelf()
~ EXIT
END

IF ~~ THEN BEGIN 5 // from: 0.1 1.1
  SAY #79958 /* ~You use wit to mask your fear, <CHARNAME>. But you have nothing to fear from me... if you speak only the truth.~ [OH79958] */
  IF ~~ THEN REPLY #79959 /* ~Then I've nothing to fear.~ */ EXTERN ~RASAADJ~ 597
  IF ~~ THEN REPLY #79960 /* ~I'm doomed.~ */ EXTERN ~RASAADJ~ 597
  IF ~~ THEN REPLY #79961 /* ~There are many truths, monster.~ */ GOTO 6
END

IF ~~ THEN BEGIN 6 // from: 5.2
  SAY #79962 /* ~We're off to a good start. But truth alone will not satisfy me.~ [OH79962] */
  IF ~~ THEN EXTERN ~RASAADJ~ 597
END

IF ~~ THEN BEGIN 7 // from:
  SAY #79964 /* ~A trifle, nothing more. You have many secrets, Rasaad. I would know one of them.~ [OH79964] */
  IF ~~ THEN EXTERN ~RASAADJ~ 598
END

IF ~~ THEN BEGIN 8 // from: 11.2
  SAY #79969 /* ~If that is your wish.~ [OH79969] */
  IF ~~ THEN EXTERN ~RASAADJ~ 599
END

IF ~~ THEN BEGIN 9 // from:
  SAY #79974 /* ~Another truth. You need tell me nothing, though silence will cost you your lives.~ [OH79974] */
  IF ~~ THEN EXTERN ~RASAADJ~ 605
END

IF ~~ THEN BEGIN 10 // from:
  SAY #79975 /* ~You know Rasaad better than that, <CHARNAME>.~ [OH79975] */
  IF ~~ THEN EXTERN ~RASAADJ~ 605
END

IF ~~ THEN BEGIN 11 // from:
  SAY #79980 /* ~Rhetorical tricks will not save you from me, <CHARNAME>. I will not be cheated of my secret.~ [OH79980] */
  IF ~~ THEN REPLY #79981 /* ~I'll tell you a secret, then.~ */ GOTO 12
  IF ~~ THEN REPLY #79982 /* ~Yeah, all right, you'll get a secret. Go ahead and tell him a secret, Rasaad.~ */ EXTERN ~RASAADJ~ 604
  IF ~~ THEN REPLY #79983 /* ~Forests shall grow and burn and grow again. Generation will birth generation will birth generation, a cycle repeated a thousand, a hundred thousand times. Great civilizations shall rise and fall. The world itself will wither and die. All these things will happen before I surrender one secret to you, monster.~ */ GOTO 8
END

IF ~~ THEN BEGIN 12 // from: 11.0
  SAY #79984 /* ~Go on.~ [OH79984] */
  IF ~~ THEN REPLY #79985 /* ~My secret is this: Rasaad believes Alorgoth and Collus Darathon are the same man. I do not.~ */ EXTERN ~RASAADJ~ 601
  IF ~~ THEN REPLY #79986 /* ~You heard him, Rasaad. Go on.~ */ EXTERN ~RASAADJ~ 604
  IF ~~ THEN REPLY #79987 /* ~Here's a secret for you: I am going to kill you.~ */ GOTO 13
END

IF ~~ THEN BEGIN 13 // from: 12.2
  SAY #79992 /* ~Your bravado intrigues me, <PRO_RACE>. Neither you nor I know the truth of your words—not yet. Let's find out together. Now.~ [OH79992] */
  IF ~~ THEN EXTERN ~RASAADJ~ 599
END

IF ~~ THEN BEGIN 14 // from: 24.0
  SAY #80010 /* ~You have told me a truth you held tight to your heart, Rasaad yn Bashir. I know what this cost you. The Bright Moon has judged you worthy. Take these bracers as a reward and a reminder that the Twofold Goddess looks favorably upon you.~ [OH80010] */
  IF ~~ THEN DO ~SetGlobal("OHR_MOON_TRIAL","OH4101",4)
DestroySelf()
~ EXIT
END

IF ~~ THEN BEGIN 15 // from:
  SAY #80011 /* ~And now, Rasaad?~ [OH80011] */
  IF ~~ THEN REPLY #80012 /* ~Tell it you changed your mind.~ */ EXTERN ~RASAADJ~ 609
  IF ~~ THEN REPLY #80013 /* ~Tell it you've turned against the Sun Soul philosophy.~ */ EXTERN ~RASAADJ~ 612
  IF ~~ THEN REPLY #80014 /* ~Tell it the truth.~ */ EXTERN ~RASAADJ~ 615
END

IF ~~ THEN BEGIN 16 // from:
  SAY #80016 /* ~You can deceive yourself, but you cannot deceive me, Rasaad. You only seek to join the Trust because you believe it will abet you in avenging your brother. ~ [OH80016] */
  IF ~~ THEN REPLY #80017 /* ~He seeks nothing but justice for Gamaz's murder.~ */ GOTO 19
  IF ~~ THEN REPLY #80018 /* ~You have a problem with that?~ */ EXTERN ~RASAADJ~ 610
  IF ~~ THEN REPLY #80019 /* ~There is no deception here. He said only that he would join the Trust. He said nothing of why.~ */ EXTERN ~RASAADJ~ 612
END

IF ~~ THEN BEGIN 17 // from:
  SAY #80021 /* ~You have finally faced the Truth. And in doing so, you have passed the test of the Blinding Moon.~ [OH80021] */
  IF ~~ THEN EXTERN ~RASAADJ~ 611
END

IF ~~ THEN BEGIN 18 // from:
  SAY #80023 /* ~You said you would be a part of the Twofold Trust, Rasaad. You said nothing of why. It was important you see and acknowledge your own deception, but in any event, you have satisfied the Trial's requirements. Go now, and remember, the goddess walks beside you.~ [OH80023] */
  IF ~~ THEN DO ~DestroySelf()
~ EXIT
END

IF ~~ THEN BEGIN 19 // from: 16.0
  SAY #80024 /* ~LIAR! Rasaad cares nothing for justice; he seeks revenge. The Bright Moon has judged you and found you wanting, <CHARNAME>. Die!~ [OH80024] */
  IF ~~ THEN DO ~CreateCreatureObject("OHRSHADO",Player1,0,0,0)
DestroySelf()
~ EXIT
END

IF ~~ THEN BEGIN 20 // from: 21.0 21.2
  SAY #80025 /* ~You dredge the truth from a swamp of lies, <PRO_RACE>, but I cannot deny it is the truth. You have passed the test, Rasaad, though you didn't deserve to. Get out of my sight. You disgust me.~ [OH80025] */
  IF ~~ THEN DO ~DestroySelf()
~ EXIT
END

IF ~~ THEN BEGIN 21 // from:
  SAY #80027 /* ~You may lie to yourself, Rasaad, but I am not so easily deceived. In your heart, Selûne reigns.~ [OH80027] */
  IF ~~ THEN REPLY #80028 /* ~Selûne is part of the Twofold Goddess. He is no different from any number of others who've come to this place—there is more than one way to the Twofold's Truth.~ */ GOTO 20
  IF ~~ THEN REPLY #80029 /* ~And what if she does? Does this somehow disqualify him from membership in your golden Trust?~ */ EXTERN ~RASAADJ~ 613
  IF ~~ THEN REPLY #80030 /* ~He said nothing of his feelings for Selûne, merely that he has turned against the Sun Soul philosophy. If you know what he has done these past weeks—the lies he's told, the battles he's fought—you cannot deny that this is so.~ */ GOTO 20
END

IF ~~ THEN BEGIN 22 // from:
  SAY #80032 /* ~You have finally faced the Truth. And in doing so, you have passed the test of the Blinding Moon.~ [OH80032] */
  IF ~~ THEN EXTERN ~RASAADJ~ 614
END

IF ~~ THEN BEGIN 23 // from:
  SAY #80034 /* ~You said you would be a part of the Twofold Trust, Rasaad. You said nothing of whether it was what you truly desire. It is good that you saw and acknowledged your own deception, but doing so was not part of the trial. Go now, but beware: Your deception is known to those outside this chamber. You've a difficult path before you.~ [OH80034] */
  IF ~~ THEN DO ~SetGlobal("OHR_TEMPLE_HOSTILE","GLOBAL",1)
DestroySelf()
~ EXIT
END

IF ~~ THEN BEGIN 24 // from:
  SAY #80036 /* ~Perhaps you will find your way within the Twofold Trust.~ [OH80036] */
  IF ~~ THEN GOTO 14
END

IF ~~ THEN BEGIN 25 // from:
  SAY #80037 /* ~You have told me a truth you held tight to your heart, <CHARNAME>. I know what this cost you. The Bright Moon has judged you worthy. Go now, but remember always: The Twofold Goddess looks favorably upon you.~ [OH80037] */
  IF ~~ THEN REPLY #80038 /* ~The Bright Moon has left me enlightened. I thank you.~ */ DO ~DestroySelf()
~ EXIT
  IF ~~ THEN REPLY #80039 /* ~Great. That's just... great.~ */ DO ~DestroySelf()
~ EXIT
  IF ~~ THEN REPLY #80040 /* ~She may change her mind after I slay you, monster.~ */ EXTERN ~RASAADJ~ 616
END

IF ~~ THEN BEGIN 26 // from:
  SAY #80042 /* ~They've doomed you to death, Son of Selûne!~ [OH80042] */
  IF ~~ THEN DO ~CreateCreatureObject("OHRSHADO",Player1,0,0,0)
DestroySelf()
~ EXIT
END

IF ~  NumberOfTimesTalkedTo(0)
~ THEN BEGIN 27 // from:
  SAY #80044 /* ~Greetings, <CHARNAME>.~ [OH80044] */
  IF ~~ THEN REPLY #80045 /* ~You know my name?~ */ GOTO 28
  IF ~~ THEN REPLY #80046 /* ~Have we met before?~ */ GOTO 32
  IF ~~ THEN REPLY #80047 /* ~What new monstrosity has Darathon inflicted upon me now?~ */ GOTO 29
END

IF ~~ THEN BEGIN 28 // from: 27.0 29.0
  SAY #80048 /* ~I know all there is to know of you.~ [OH80048] */
  IF ~~ THEN REPLY #80049 /* ~I believe you.~ */ GOTO 34
  IF ~~ THEN REPLY #80050 /* ~Really? Great! Could you tell me where I left the keys to my apartment in Athkatla?~ */ GOTO 32
  IF ~~ THEN REPLY #80051 /* ~You know nothing of me, monster.~ */ GOTO 30
END

IF ~~ THEN BEGIN 29 // from: 27.2
  SAY #80052 /* ~You should not blame Darathon for your own actions, <CHARNAME>. You came here of your own free will. Do not deny it.~ [OH80052] */
  IF ~~ THEN GOTO 28
END

IF ~~ THEN BEGIN 30 // from: 28.2
  SAY #80053 /* ~Then let us change that.~ [OH80053] */
  IF ~~ THEN REPLY #80054 /* ~How?~ */ GOTO 34
  IF ~~ THEN REPLY #80055 /* ~Walked right into that one, didn't I?~ */ GOTO 34
  IF ~~ THEN REPLY #80056 /* ~All you need know is that I am <CHARNAME>, and I am your death.~ */ GOTO 31
END

IF ~~ THEN BEGIN 31 // from: 30.2
  SAY #80057 /* ~I know you're an arrogant fool and will now pay the price for that arrogance.~ [OH80057] */
  IF ~~ THEN DO ~SetGlobal("OHR_MOON_TRIAL","OH4101",5)
SetGlobalTimer("ohr_moon_trial_delay","oh4101",3)
CreateCreatureObject("shadow01",Player1,0,0,0)
CreateCreatureObject("shadow01",Player1,0,0,0)
CreateCreatureObject("shadow01",Player1,0,0,0)
CreateCreatureObject("shadow01",Player1,0,0,0)
CreateCreatureObject("shadow01",Player1,0,0,0)
CreateCreatureObject("shadow01",Player1,0,0,0)
DestroySelf()
~ EXIT
END

IF ~~ THEN BEGIN 32 // from: 27.1 28.1
  SAY #80058 /* ~You use wit to mask your fear, <CHARNAME>. But you have nothing to fear from me... if you speak only the truth.~ [OH80058] */
  IF ~~ THEN REPLY #80059 /* ~Then I've nothing to fear.~ */ GOTO 34
  IF ~~ THEN REPLY #80060 /* ~I'm doomed.~ */ GOTO 34
  IF ~~ THEN REPLY #80061 /* ~There are many truths, monster.~ */ GOTO 33
END

IF ~~ THEN BEGIN 33 // from: 32.2
  SAY #80062 /* ~We are off to a good start. But truth alone will not satisfy me. You have many secrets, <CHARNAME>. I would know one of them.~ [OH80062] */
  IF ~~ THEN REPLY #80063 /* ~A secret? That's all you want of me?~ */ GOTO 35
  IF ~~ THEN REPLY #80064 /* ~A secret shared is a secret no longer.~ */ GOTO 38
  IF ~~ THEN REPLY #80065 /* ~You'll get no secrets from me, monster. I'll die before I reveal myself to you.~ */ GOTO 36
END

IF ~~ THEN BEGIN 34 // from: 28.0 30.0 30.1 32.0 32.1
  SAY #80066 /* ~You have many secrets, <CHARNAME>. I would know one of them.~ [OH80066] */
  IF ~~ THEN REPLY #80067 /* ~A secret? That's what you want?~ */ GOTO 35
  IF ~~ THEN REPLY #80068 /* ~A secret shared is a secret no longer.~ */ GOTO 38
  IF ~~ THEN REPLY #80069 /* ~You'll get no secrets from me, monster. I'll die before I reveal myself to you.~ */ GOTO 36
END

IF ~~ THEN BEGIN 35 // from: 33.0 34.0
  SAY #80070 /* ~It is. ~ [OH80070] */
  IF ~~ THEN REPLY #80071 /* ~Then I guess I'll tell you a secret.~ */ GOTO 39
  IF ~~ THEN REPLY #80072 /* ~Yeah, I'll just be moving along now. Do you know where I can find the Trial of Pain?~ */ GOTO 37
  IF ~~ THEN REPLY #80073 /* ~Forests shall grow and burn and grow again. Generation will birth generation will birth generation, a cycle repeated a thousand, a hundred thousand times. Great civilizations shall rise and fall. The world itself will wither and die. All these things will happen before I surrender one secret to you, monster.~ */ GOTO 36
END

IF ~~ THEN BEGIN 36 // from: 33.2 34.2 35.2 38.2
  SAY #80074 /* ~If that is your wish.~ [OH80074] */
  IF ~~ THEN DO ~SetGlobal("OHR_MOON_TRIAL","OH4101",5)
SetGlobalTimer("ohr_moon_trial_delay","oh4101",3)
CreateCreatureObject("shadow01",Player1,0,0,0)
CreateCreatureObject("shadow01",Player1,0,0,0)
CreateCreatureObject("shadow01",Player1,0,0,0)
CreateCreatureObject("shadow01",Player1,0,0,0)
CreateCreatureObject("shadow01",Player1,0,0,0)
CreateCreatureObject("shadow01",Player1,0,0,0)
DestroySelf()
~ EXIT
END

IF ~~ THEN BEGIN 37 // from: 35.1 38.1
  SAY #80075 /* ~You try to steal my secret? Then die!~ [OH80075] */
  IF ~~ THEN DO ~SetGlobal("OHR_MOON_TRIAL","OH4101",5)
SetGlobalTimer("ohr_moon_trial_delay","oh4101",3)
CreateCreatureObject("shadow01",Player1,0,0,0)
CreateCreatureObject("shadow01",Player1,0,0,0)
CreateCreatureObject("shadow01",Player1,0,0,0)
CreateCreatureObject("shadow01",Player1,0,0,0)
CreateCreatureObject("shadow01",Player1,0,0,0)
CreateCreatureObject("shadow01",Player1,0,0,0)
DestroySelf()
~ EXIT
END

IF ~~ THEN BEGIN 38 // from: 33.1 34.1
  SAY #80076 /* ~Rhetorical tricks will not save you from me, <CHARNAME>. I will not be cheated of my secret.~ [OH80076] */
  IF ~~ THEN REPLY #80077 /* ~I'll tell you a secret, then.~ */ GOTO 39
  IF ~~ THEN REPLY #80078 /* ~I think I'll just be going now.~ */ GOTO 37
  IF ~~ THEN REPLY #80079 /* ~Forests shall grow and burn and grow again. Generation will birth generation will birth generation, a cycle repeated a thousand, a hundred thousand times. Great civilizations shall rise and fall. The world itself will wither and die. All these things will happen before I surrender one secret to you, monster.~ */ GOTO 36
END

IF ~~ THEN BEGIN 39 // from: 35.0 38.0
  SAY #80080 /* ~Go on.~ [OH80080] */
  IF ~~ THEN REPLY #80081 /* ~Here's my secret: I am a <PRO_SONDAUGHTER> of Bhaal. I know in my heart my fate is not my own, but still I strive to forge my own path. My greatest fear is that all my efforts will come to naught.~ */ GOTO 48
  IF ~  CheckStatGT(Player1,15,CHR)
~ THEN REPLY #80082 /* ~My secret is this: I know your weakness, monster. I could kill you in the blink of an eye.~ */ GOTO 40
  IF ~  CheckStatLT(Player1,16,CHR)
~ THEN REPLY #80082 /* ~My secret is this: I know your weakness, monster. I could kill you in the blink of an eye.~ */ GOTO 43
  IF ~  IfValidForPartyDialogue("IMOEN2")
~ THEN REPLY #80083 /* ~When I was a child, I stole money from my mentor Gorion's purse and blamed it on Imoen.~ */ EXTERN ~IMOEN2J~ 48
  IF ~  !IfValidForPartyDialogue("IMOEN2")
~ THEN REPLY #80083 /* ~When I was a child, I stole money from my mentor Gorion's purse and blamed it on Imoen.~ */ GOTO 44
  IF ~~ THEN REPLY #80084 /* ~I don't know what I'm doing.~ */ GOTO 46
  IF ~~ THEN REPLY #80085 /* ~Here's a secret for you: I am going to kill you.~ */ GOTO 41
END

IF ~~ THEN BEGIN 40 // from: 39.1
  SAY #80086 /* ~You're lying, <CHARNAME>.~ [OH80086] */
  IF ~~ THEN REPLY #80087 /* ~Am I?~ */ GOTO 42
  IF ~~ THEN REPLY #80088 /* ~If you think so, try and stop me from leaving this place. I dare you.~ */ GOTO 42
  IF ~~ THEN REPLY #80089 /* ~Try me and find out.~ */ GOTO 42
END

IF ~~ THEN BEGIN 41 // from: 39.6
  SAY #80090 /* ~Your bravado intrigues me, <PRO_RACE>. Neither you nor I know the truth of your words—not yet. Let's find out together. Now.~ [OH80090] */
  IF ~~ THEN DO ~SetGlobal("OHR_MOON_TRIAL","OH4101",5)
SetGlobalTimer("ohr_moon_trial_delay","oh4101",3)
CreateCreatureObject("shadow01",Player1,0,0,0)
CreateCreatureObject("shadow01",Player1,0,0,0)
CreateCreatureObject("shadow01",Player1,0,0,0)
CreateCreatureObject("shadow01",Player1,0,0,0)
CreateCreatureObject("shadow01",Player1,0,0,0)
CreateCreatureObject("shadow01",Player1,0,0,0)
DestroySelf()
~ EXIT
END

IF ~~ THEN BEGIN 42 // from: 40.0 40.1 40.2
  SAY #80091 /* ~You twist the spirit of the test beyond recognition and defy its noble purpose. You have passed, though in doing so you have hardly proved yourself worthy of the honor you seek. Go from this place, now. Get out of my sight. You disgust me.~ [OH80091] */
  IF ~~ THEN DO ~SetGlobal("OHR_MOON_TRIAL","OH4101",4)
AddJournalEntry(85076,INFO)
DestroySelf()
~ EXIT
END

IF ~~ THEN BEGIN 43 // from: 39.2
  SAY #80092 /* ~You try to steal my secret with vague insinuations and hollow threats? You have failed the test, <CHARNAME>, and for that you will die.~ [OH80092] */
  IF ~~ THEN DO ~SetGlobal("OHR_MOON_TRIAL","OH4101",5)
SetGlobalTimer("ohr_moon_trial_delay","oh4101",3)
CreateCreatureObject("shadow01",Player1,0,0,0)
CreateCreatureObject("shadow01",Player1,0,0,0)
CreateCreatureObject("shadow01",Player1,0,0,0)
CreateCreatureObject("shadow01",Player1,0,0,0)
CreateCreatureObject("shadow01",Player1,0,0,0)
CreateCreatureObject("shadow01",Player1,0,0,0)
DestroySelf()
~ EXIT
END

IF ~~ THEN BEGIN 44 // from: 39.4
  SAY #80094 /* ~A little secret, but a secret nonetheless. Congratulations, <CHARNAME>, you have been judged in the light of the Bright Moon and found worthy.~ [OH80094] */
  IF ~~ THEN GOTO 45
  IF ~  IfValidForPartyDialogue("IMOEN2")
~ THEN EXTERN ~IMOEN2J~ 49
END

IF ~~ THEN BEGIN 45 // from: 44.0
  SAY #80096 /* ~Leave this place now, and know the goddess smiles twice upon you.~ [OH80096] */
  IF ~~ THEN DO ~SetGlobal("OHR_MOON_TRIAL","OH4101",4)
AddJournalEntry(85076,INFO)
DestroySelf()
~ EXIT
END

IF ~~ THEN BEGIN 46 // from: 39.5
  SAY #80097 /* ~Tell me more.~ [OH80097] */
  IF ~~ THEN REPLY #80098 /* ~I have been fortunate to have many friends in my time—some have followed me here. They see something in me I do not—some quality of leadership. I do not deserve their loyalty. All too often, those who are close to me die in my name. I would rather they scorn or shun me, but I'm too weak to turn them away, though I know they'd do better without me.~ */ GOTO 48
  IF ~  CheckStatGT(Player1,7,CHR)
~ THEN REPLY #80099 /* ~I have nothing more to tell. I DON'T KNOW WHAT I'M DOING. That's what I offer your Bright Moon, and it can choke on it if it's not enough.~ */ GOTO 48
  IF ~  CheckStatLT(Player1,8,CHR)
~ THEN REPLY #80099 /* ~I have nothing more to tell. I DON'T KNOW WHAT I'M DOING. That's what I offer your Bright Moon, and it can choke on it if it's not enough.~ */ GOTO 47
  IF ~  CheckStatGT(Player1,12,CHR)
~ THEN REPLY #80100 /* ~No. I've given you a secret; I'll give you no more.~ */ GOTO 48
  IF ~  CheckStatLT(Player1,13,CHR)
~ THEN REPLY #80100 /* ~No. I've given you a secret; I'll give you no more.~ */ GOTO 47
END

IF ~~ THEN BEGIN 47 // from: 46.2 46.4
  SAY #80101 /* ~You tell me half a secret, no more. It is not enough. You have failed the test. Begone.~ [OH80101] */
  IF ~~ THEN DO ~SetGlobal("OHR_MOON_TRIAL","OH4101",5)
DestroySelf()
~ EXIT
END

IF ~~ THEN BEGIN 48 // from: 39.0 46.0 46.1 46.3
  SAY #80103 /* ~You have told me a truth you held tight to your heart, <CHARNAME>. I know what this cost you. The Bright Moon has judged you worthy. Go now, but remember always: The Twofold Goddess looks favorably upon you.~ [OH80103] */
  IF ~~ THEN REPLY #80104 /* ~The Bright Moon has left me enlightened. I thank you.~ */ DO ~SetGlobal("OHR_MOON_TRIAL","OH4101",4)
AddJournalEntry(85076,INFO)
DestroySelf()
~ EXIT
  IF ~~ THEN REPLY #80105 /* ~Great. That's just... great.~ */ DO ~SetGlobal("OHR_MOON_TRIAL","OH4101",4)
AddJournalEntry(85076,INFO)
DestroySelf()
~ EXIT
  IF ~~ THEN REPLY #80106 /* ~She may change her mind after I slay you, monster.~ */ GOTO 49
END

IF ~~ THEN BEGIN 49 // from: 48.2
  SAY #80107 /* ~You can ask her yourself, foolish <PRO_RACE>!~ [OH80107] */
  IF ~~ THEN DO ~SetGlobal("OHR_MOON_TRIAL","OH4101",5)
SetGlobalTimer("ohr_moon_trial_delay","oh4101",3)
CreateCreatureObject("shadow01",Player1,0,0,0)
CreateCreatureObject("shadow01",Player1,0,0,0)
CreateCreatureObject("shadow01",Player1,0,0,0)
CreateCreatureObject("shadow01",Player1,0,0,0)
CreateCreatureObject("shadow01",Player1,0,0,0)
CreateCreatureObject("shadow01",Player1,0,0,0)
DestroySelf()
~ EXIT
END
