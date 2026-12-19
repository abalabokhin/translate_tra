// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : BMAZZY25.DLG
// source   : data/25Dialog.bif
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~BMAZZY25~

IF ~Global("ExpBMazzy1","LOCALS",0)~ THEN BEGIN 0 // from:
  SAY #68046 /* ~Forgive my intrusion, but you have seemed troubled lately. Are you finding the responsibilities of your divine heritage somewhat overwhelming?~ [MAZZ2502] */
  IF ~~ THEN REPLY #68047 /* ~This isn't something I really wish to discuss with you.~ */ DO ~SetGlobal("ExpBMazzy1","LOCALS",1)~ GOTO 5
  IF ~~ THEN REPLY #68048 /* ~I don't dwell on it. Whatever happens, happens.~ */ DO ~SetGlobal("ExpBMazzy1","LOCALS",1)~ GOTO 1
  IF ~~ THEN REPLY #68049 /* ~I fear I might not be ready for this kind of overwhelming power—and the responsibility that comes with it. ~ */ DO ~SetGlobal("ExpBMazzy1","LOCALS",1)~ GOTO 2
  IF ~~ THEN REPLY #68050 /* ~I'm just wondering how much longer until I can become as powerful as Bhaal once was.~ */ DO ~SetGlobal("ExpBMazzy1","LOCALS",1)~ GOTO 1
END

IF ~~ THEN BEGIN 1 // from: 0.1 0.3
  SAY #68051 /* ~Perhaps you should give more careful consideration to the implications of your destiny. If you do not properly prepare for your destiny, it may destroy you.~ */
  IF ~~ THEN REPLY #68056 /* ~My destiny is inevitable. It is up to others to decide if they will aid me in achieving it or stand in my way.~ */ GOTO 3
  IF ~~ THEN REPLY #68057 /* ~Oh good! Advice on my divine heritage from a frizzy-haired semi-paladin.~ */ GOTO 4
END

IF ~~ THEN BEGIN 2 // from: 0.2
  SAY #68052 /* ~Your very uncertainty shows you have given this matter much thought. That in itself is a step in the right direction.~ */
  IF ~~ THEN GOTO 3
END

IF ~~ THEN BEGIN 3 // from: 1.0 2.0
  SAY #68053 /* ~I will stand by you, <CHARNAME>, whatever may come. And I will strive to help you walk the path of righteousness.~ */
  IF ~~ THEN REPLY #68058 /* ~I am grateful for your support, Mazzy.~ */ GOTO 5
  IF ~~ THEN REPLY #68059 /* ~I wonder how much pompous, pious drivel would spew from your mouth if you were an actual knight?~ */ GOTO 4
END

IF ~~ THEN BEGIN 4 // from: 1.1 3.1
  SAY #68054 /* ~No need to disparage me with rude remarks, <CHARNAME>! If you did not wish to discuss this, you need merely have said so... politely.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 5 // from: 0.0 3.0
  SAY #68055 /* ~I will leave you alone with your thoughts, and pray to Arvoreen that they are noble ones.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 6 // from:
  SAY #68251 /* ~I am a Truesword for my god, Aerie. That is as close as I can expect to come. To hope for otherwise would be foolish and naive of me.~ [MAZZ2508] */
  IF ~~ THEN EXTERN ~BAERIE25~ 35
END

IF ~~ THEN BEGIN 7 // from:
  SAY #68254 /* ~That's true, if unfortunate. But that was a long time ago, Aerie... things have changed since then.~ */
  IF ~~ THEN EXTERN ~BAERIE25~ 36
END

IF ~~ THEN BEGIN 8 // from:
  SAY #68258 /* ~Yes, yes, and maybe my people will become skinny, wear shoes, and have big, long skulls. Really, Aerie, you needn't keep your head in the clouds ALL the time.~ */
  IF ~~ THEN EXTERN ~BAERIE25~ 37
END

IF ~~ THEN BEGIN 9 // from:
  SAY #68261 /* ~And it wasn't a bad one. But it's not likely that the gods are going to revamp the halflings and come out with a "third edition," as it were, now, is it?~ */
  IF ~~ THEN EXTERN ~BAERIE25~ 38
END

IF ~~ THEN BEGIN 10 // from:
  SAY #68316 /* ~Sir Keldorn, I have idolized you since I was a girl! You don't know how much it means to hear you say that!~ [MAZZ2511] */
  IF ~~ THEN EXTERN ~BKELDO25~ 21
END

IF ~~ THEN BEGIN 11 // from:
  SAY #68439 /* ~How do you mean?~ [MAZZ2509] */
  IF ~~ THEN EXTERN ~BCERND25~ 21
END

IF ~~ THEN BEGIN 12 // from:
  SAY #68442 /* ~I do not think of that much. I just felt there was something I had to do with my life. The hearth still calls to me, but... but...~ */
  IF ~~ THEN EXTERN ~BCERND25~ 22
END

IF ~~ THEN BEGIN 13 // from:
  SAY #68446 /* ~Thank you for that, but sometimes... Ah well. We all could have been something else. Someone else.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 14 // from:
  SAY #68474 /* ~Escaped, is it? An interesting take on actual events, cleric.~ */
  IF ~~ THEN EXTERN ~BANOME25~ 52
END

IF ~~ THEN BEGIN 15 // from:
  SAY #68530 /* ~Yes, Jan, I have already heard that tale, thank you. ~ [MAZZ2510] */
  IF ~~ THEN EXTERN ~BJAN25~ 37
END

IF ~~ THEN BEGIN 16 // from:
  SAY #68533 /* ~Yes, that's the one. One of your best, but I have heard it before.~ */
  IF ~~ THEN EXTERN ~BJAN25~ 38
END

IF ~~ THEN BEGIN 17 // from:
  SAY #68536 /* ~I have heard that one as well, Jan.~ */
  IF ~~ THEN EXTERN ~BJAN25~ 39
END

IF ~~ THEN BEGIN 18 // from:
  SAY #68539 /* ~I am sorry to disappoint you, Jan, but I already know that one too.~ */
  IF ~~ THEN EXTERN ~BJAN25~ 40
END

IF ~~ THEN BEGIN 19 // from:
  SAY #68544 /* ~You mean to say you have been telling us falsehoods this whole time, Jan? I am so very, very disappointed in you. Since you admit to your dishonesty, I can no longer in good conscience listen to your stories ever again.~ */
  IF ~~ THEN EXTERN ~BJAN25~ 41
END

IF ~InParty("HaerDalis")
See("HaerDalis")
!StateCheck("HaerDalis",STATE_SLEEPING)
Global("ExpBMazzy2","LOCALS",0)~ THEN BEGIN 20 // from:
  SAY #68645 /* ~Haer'Dalis, why are you constantly staring at me? Do you see something strange?~ [MAZZ2503] */
  IF ~~ THEN DO ~SetGlobal("ExpBMazzy2","LOCALS",1)~ EXTERN ~BHAERD25~ 26
END

IF ~~ THEN BEGIN 21 // from:
  SAY #68661 /* ~Are you saying I look... taller?~ */
  IF ~~ THEN EXTERN ~BHAERD25~ 30
END

IF ~~ THEN BEGIN 22 // from:
  SAY #68663 /* ~Then I shall thank you for the compliment... though I still think it rude to stare. ~ */
  IF ~~ THEN EXIT
END

IF ~InParty("Imoen2")
See("Imoen2")
!StateCheck("Imoen2",STATE_SLEEPING)
Global("ExpBMazzy3","LOCALS",0)~ THEN BEGIN 23 // from:
  SAY #68695 /* ~Forgive me, Imoen, if I'm being too inquisitive, but I simply must know. Are you feeling any ill effects from the taint on your soul?~ [MAZZ2504] */
  IF ~~ THEN DO ~SetGlobal("ExpBMazzy3","LOCALS",1)~ EXTERN ~BIMOEN25~ 59
END

IF ~~ THEN BEGIN 24 // from:
  SAY #68700 /* ~I'm being serious. <CHARNAME> became the Slayer once, under stress... we must watch for similar signs in you.~ */
  IF ~~ THEN EXTERN ~BIMOEN25~ 60
END

IF ~~ THEN BEGIN 25 // from:
  SAY #68702 /* ~So are you saying you feel *no* different?~ */
  IF ~~ THEN EXTERN ~BIMOEN25~ 61
END

IF ~~ THEN BEGIN 26 // from:
  SAY #68704 /* ~Having an extra friend certainly couldn't hurt, Imoen.~ */
  IF ~~ THEN EXTERN ~BIMOEN25~ 62
END

IF ~InParty("Valygar")
See("Valygar")
!StateCheck("Valygar",STATE_SLEEPING)
Global("ExpBMazzy4","LOCALS",0)~ THEN BEGIN 27 // from:
  SAY #69018 /* ~Goodman Valygar, I must admit something to you. The fact that we continue our travels together has been nothing short of a joy for me.~ [MAZZ2505] */
  IF ~~ THEN DO ~SetGlobal("ExpBMazzy4","LOCALS",1)~ EXTERN ~BVALYG25~ 41
END

IF ~~ THEN BEGIN 28 // from:
  SAY #69022 /* ~Did you assume that such would not be the case? Simply because I am a halfling?~ */
  IF ~~ THEN EXTERN ~BVALYG25~ 42
END

IF ~~ THEN BEGIN 29 // from:
  SAY #69024 /* ~Oh? This is a new one.~ */
  IF ~~ THEN EXTERN ~BVALYG25~ 43
END

IF ~~ THEN BEGIN 30 // from:
  SAY #69028 /* ~Ha ha! That is good to hear. But a clumsy lummox you are not, Valygar. Your skills are impressive. There's not a ranger in Trademeet who could perform half so well.~ */
  IF ~Global("ValygarRomanceActive","GLOBAL",2)~ THEN EXTERN ~BVALYG25~ 44
  IF ~!Global("ValygarRomanceActive","GLOBAL",2)~ THEN EXTERN ~BVALYG25~ 45
END

IF ~~ THEN BEGIN 31 // from:
  SAY #69031 /* ~Truly spoken, my squire. Fair enough, then... let's get moving.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 32 // from:
  SAY #69032 /* ~Ah, my heart still belongs to my poor Patrick, Valygar. But I am grateful that you would think enough of me to spare my feelings. Thank you. I wish you and <CHARNAME> all the best.~ */
  IF ~~ THEN EXTERN ~BVALYG25~ 46
END

IF ~~ THEN BEGIN 33 // from:
  SAY #69036 /* ~Huh. To begin with a warning can't be good... but I trust you, Valygar. Ask your question.~ [MAZZ2515] */
  IF ~~ THEN EXTERN ~BVALYG25~ 49
END

IF ~~ THEN BEGIN 34 // from:
  SAY #69038 /* ~But what? I should think the actions you describe to be commendable.~ */
  IF ~~ THEN EXTERN ~BVALYG25~ 50
END

IF ~~ THEN BEGIN 35 // from:
  SAY #69040 /* ~What? How... how *dare* you—~ */
  IF ~~ THEN EXTERN ~BVALYG25~ 51
END

IF ~~ THEN BEGIN 36 // from:
  SAY #69042 /* ~There... *may* be some merit to what you say, Valygar. It has not always been easy to travel in human lands as I am. There are so many preconceptions of my kind. I find it all very offensive.~ */
  IF ~~ THEN EXTERN ~BVALYG25~ 52
END

IF ~~ THEN BEGIN 37 // from:
  SAY #69045 /* ~Words like that mean... much coming from one I respect. Thank you, Valygar. But... let's move on before the others wonder what has happened to us.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 38 // from:
  SAY #69062 /* ~Don't be ridiculous! I know of no such thing.~ [MAZZ2512] */
  IF ~~ THEN EXTERN ~BKORGA25~ 58
END

IF ~~ THEN BEGIN 39 // from:
  SAY #69064 /* ~The only thing in my heart, Korgan, is disgust. Disgust at your lack of manners, your lack of civility, and yes, your lack of basic decency. You are nothing like Patrick.~ */
  IF ~~ THEN EXTERN ~BKORGA25~ 59
END

IF ~~ THEN BEGIN 40 // from:
  SAY #69066 /* ~I will not speak of him to you, Korgan, except to say that he was decent and good in all the ways that you are not. He died nobly fighting the Shade Lord, and I shall honor him forever in my heart.~ */
  IF ~~ THEN EXTERN ~BKORGA25~ 60
END

IF ~~ THEN BEGIN 41 // from:
  SAY #69069 /* ~Indeed you cannot. And I do not expect you to.~ */
  IF ~~ THEN EXTERN ~BKORGA25~ 61
END

IF ~~ THEN BEGIN 42 // from:
  SAY #69072 /* ~He... I... thank you, Korgan. I miss him. Now let us speak no more of this.~ */
  IF ~~ THEN EXIT
END

IF ~InParty("Korgan")
See("Korgan")
!StateCheck("Korgan",STATE_SLEEPING)
Global("KorganMazzy25","GLOBAL",1)~ THEN BEGIN 43 // from:
  SAY #69074 /* ~Korgan? While I may rue the fact that I even brought the subject up, I feel compelled to ask you something.~ [MAZZ2506] */
  IF ~~ THEN DO ~SetGlobal("KorganMazzy25","GLOBAL",2)~ EXTERN ~BKORGA25~ 62
END

IF ~~ THEN BEGIN 44 // from:
  SAY #69078 /* ~You see? This is exactly it! Besides the fact that I have rebuffed every advance, you yet live under this delusion? Why, Korgan? Why do you even bother?~ */
  IF ~~ THEN EXTERN ~BKORGA25~ 63
END

IF ~~ THEN BEGIN 45 // from:
  SAY #69081 /* ~Persistence is irrelevant in this case, Korgan. Please stop. It makes me very uncomfortable.~ */
  IF ~~ THEN EXTERN ~BKORGA25~ 64
END

IF ~~ THEN BEGIN 46 // from:
  SAY #69085 /* ~Well, now I do regret it after all.~ */
  IF ~~ THEN EXTERN ~BKORGA25~ 65
END

IF ~~ THEN BEGIN 47 // from:
  SAY #69088 /* ~You are a disgusting brute. Leave me be.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 48 // from:
  SAY #69098 /* ~*sigh* I'll promise not to run, Korgan, but if this is just another base attempt at flattery...~ [MAZZ2513] */
  IF ~~ THEN EXTERN ~BKORGA25~ 67
END

IF ~~ THEN BEGIN 49 // from:
  SAY #69100 /* ~Then ask.~ */
  IF ~~ THEN EXTERN ~BKORGA25~ 68
END

IF ~~ THEN BEGIN 50 // from:
  SAY #69102 /* ~Korgan, this is outrageous! Of all the—~ */
  IF ~~ THEN EXTERN ~BKORGA25~ 69
END

IF ~~ THEN BEGIN 51 // from:
  SAY #69105 /* ~*sigh* Well... if it will assuage your bruised ego. If Patrick did not exist, and had not died nobly by my side...~ */
  IF ~~ THEN EXTERN ~BKORGA25~ 70
END

IF ~~ THEN BEGIN 52 // from:
  SAY #69107 /* ~And if you weren't a cruel bastard and a complete oaf with barely enough redeeming qualities to count on one hand...~ */
  IF ~~ THEN EXTERN ~BKORGA25~ 71
END

IF ~~ THEN BEGIN 53 // from:
  SAY #69109 /* ~Well, then... perhaps. I might give you a chance. A small one.~ */
  IF ~~ THEN EXTERN ~BKORGA25~ 72
END

IF ~~ THEN BEGIN 54 // from:
  SAY #69111 /* ~But... I just... *groan* Oh, never mind. I've developed a bad headache suddenly...~ */
  IF ~~ THEN EXIT
END

IF ~InParty("Sarevok")
See("Sarevok")
!StateCheck("Sarevok",STATE_SLEEPING)
Alignment("Sarevok",MASK_EVIL)
Global("ExpBMazzy6","LOCALS",0)~ THEN BEGIN 55 // from:
  SAY #69112 /* ~What is it, fiend? Why do you continue to stare at me? Out with it!~ [MAZZ2507] */
  IF ~~ THEN DO ~SetGlobal("ExpBMazzy6","LOCALS",1)~ EXTERN ~BSAREV25~ 63
END

IF ~~ THEN BEGIN 56 // from:
  SAY #69117 /* ~Insult me if you wish, I have no fear of you.~ */
  IF ~~ THEN EXTERN ~BSAREV25~ 64
END

IF ~~ THEN BEGIN 57 // from:
  SAY #69119 /* ~I have no fear of that either, even were it such a simple task. Which it would not be.~ */
  IF ~~ THEN EXTERN ~BSAREV25~ 65
END

IF ~~ THEN BEGIN 58 // from:
  SAY #69121 /* ~Only the evil truly fear death. They spend their lives collecting power over others, clawing for anything they can get that is not theirs. But when evil dies, there is nothing left for them but their hate.~ */
  IF ~~ THEN EXTERN ~BSAREV25~ 66
END

IF ~~ THEN BEGIN 59 // from:
  SAY #69123 /* ~Peace. The peace of a clear conscience and a life well lived.~ */
  IF ~~ THEN EXTERN ~BSAREV25~ 67
END

IF ~~ THEN BEGIN 60 // from:
  SAY #69125 /* ~Then for your sake, Sarevok, I hope all the more that you one day find it.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 61 // from:
  SAY #69130 /* ~To remind you to keep your eyes on the road ahead. You were far away from here, Nalia, and in our current life, that can mean death in an instant.~ [MAZZ2514] */
  IF ~~ THEN EXTERN ~BNALIA25~ 34
END

IF ~~ THEN BEGIN 62 // from:
  SAY #69136 /* ~I didn't say you were daydreaming. But there is little difference.~ */
  IF ~~ THEN EXTERN ~BNALIA25~ 37
END

IF ~~ THEN BEGIN 63 // from:
  SAY #69138 /* ~You needn't prove anything to me, Nalia. You were never pathetic, and I know how powerful you are now.~ */
  IF ~~ THEN EXTERN ~BNALIA25~ 38
END

IF ~~ THEN BEGIN 64 // from:
  SAY #69140 /* ~I know. But do you know, Nalia, that you aren't responsible for the death of your father? Just because you weren't powerful enough then?~ */
  IF ~~ THEN EXTERN ~BNALIA25~ 39
END

IF ~~ THEN BEGIN 65 // from:
  SAY #69142 /* ~So do I. But there's nothing to be done. I am a much greater warrior now... I might have saved Patrick had I been greater then. But it wasn't to be.~ */
  IF ~~ THEN GOTO 66
END

IF ~~ THEN BEGIN 66 // from: 65.0
  SAY #69145 /* ~Learn to reconcile that. Keep your eyes on what lies ahead... it's the only way to find peace with yourself.~ */
  IF ~~ THEN EXTERN ~BNALIA25~ 41
END

IF ~~ THEN BEGIN 67 // from:
  SAY #69860 /* ~This is so exciting! Here, let me help. I have a little experience with childbirth... though not much.~ */
  IF ~~ THEN EXTERN ~BAERIE25~ 155
  IF ~InParty("Jan")
See("Jan")
!StateCheck("Jan",STATE_SLEEPING)~ THEN EXTERN ~BJAN25~ 95
  IF ~InParty("Keldorn")
See("Keldorn")
!StateCheck("Keldorn",STATE_SLEEPING)~ THEN EXTERN ~BKELDO25~ 55
  IF ~InParty("Anomen")
See("Anomen")
!StateCheck("Anomen",STATE_SLEEPING)~ THEN EXTERN ~BANOME25~ 62
  IF ~InParty("Edwin")
See("Edwin")
!StateCheck("Edwin",STATE_SLEEPING)~ THEN EXTERN ~BEDWIN25~ 35
  IF ~InParty("Viconia")
See("Viconia")
!StateCheck("Viconia",STATE_SLEEPING)~ THEN EXTERN ~BVICON25~ 71
END

IF ~  IfValidForPartyDialogue("Mazzy")
IfValidForPartyDialogue("Rasaad")
CombatCounter(0)
See("Rasaad")
!AreaType(DUNGEON)
Global("OHR_mazzy25","GLOBAL",0)
~ THEN BEGIN 68 // from:
  SAY #101962 /* ~Take heart, Rasaad! The day is fine and our victories plentiful. Melancholy ill suits you.~ */
  IF ~~ THEN DO ~SetGlobal("OHR_mazzy25","GLOBAL",1)
~ EXTERN ~BRASAA25~ 32
END

IF ~~ THEN BEGIN 69 // from:
  SAY #101964 /* ~Your eyes tell a different story. Whatever demons you wrestle with, my friend, know that we stand steadfast behind you.~ */
  IF ~~ THEN EXTERN ~BRASAA25~ 33
END

IF ~~ THEN BEGIN 70 // from:
  SAY #102073 /* ~I'm amazed you can walk three steps without tripping over your own ego.~ */
  IF ~~ THEN EXTERN ~BDORN25~ 47
END

IF ~~ THEN BEGIN 71 // from:
  SAY #102075 /* ~And you are an overgrown half-orc brute without a shred of moral fibre or decency...~ */
  IF ~~ THEN EXTERN ~BDORN25~ 48
END

IF ~~ THEN BEGIN 72 // from:
  SAY #102077 /* ~There is no but. That's all.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 73 // from:
  SAY #102213 /* ~You have nothing to thank me for.~ */
  IF ~~ THEN EXTERN ~BHEXXA25~ 40
END

IF ~~ THEN BEGIN 74 // from:
  SAY #102215 /* ~That was for <CHARNAME>, not you. As long as <PRO_HESHE> needs you, I will treat you like any other member of our party.~ */
  IF ~~ THEN EXTERN ~BHEXXA25~ 41
END

IF ~~ THEN BEGIN 75 // from:
  SAY #102217 /* ~I am not required to be anything beyond cordial, however. I've no desire to speak with you unless it concerns the welfare of our group.~ */
  IF ~~ THEN EXTERN ~BHEXXA25~ 42
END

IF ~~ THEN BEGIN 76 // from:
  SAY #102219 /* ~I am sorry to say it. But it's the truth nevertheless.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 77 // from:
  SAY #88630 /* ~Arvoreen smiles on me this day.~ */
  IF ~~ THEN EXIT
  IF ~  IfValidForPartyDialogue("RASAAD")
~ THEN EXTERN ~BRASAA25~ 44
  IF ~  IfValidForPartyDialogue("HEXXAT")
~ THEN EXTERN ~BHEXXA25~ 52
  IF ~  IfValidForPartyDialogue("JAN")
~ THEN EXTERN ~BJAN25~ 98
END

IF ~~ THEN BEGIN 78 // from:
  SAY #101873 /* ~Have I offended you, Neera?~ */
  IF ~~ THEN EXTERN ~BNEERA25~ 85
END

IF ~~ THEN BEGIN 79 // from:
  SAY #101875 /* ~Watch your tone, girl. Arvoreen does not take insults lightly. I will not hear his name slandered!~ */
  IF ~~ THEN EXTERN ~BNEERA25~ 86
END

IF ~~ THEN BEGIN 80 // from:
  SAY #101877 /* ~Why would I? He affords me all I need and more. He would have my love and devotion even were that not true.~ */
  IF ~~ THEN EXTERN ~BNEERA25~ 87
END

IF ~~ THEN BEGIN 81 // from:
  SAY #101879 /* ~Devotion is its own reward, Neera. Yes, I aspire to be a paladin, but if it is not to be, it is not to be. There is no point in getting angry about it.~ */
  IF ~~ THEN EXTERN ~BNEERA25~ 88
END

IF ~~ THEN BEGIN 82 // from:
  SAY #101881 /* ~Life is not fair, Neera. It is just life.~ */
  IF ~~ THEN EXIT
END
