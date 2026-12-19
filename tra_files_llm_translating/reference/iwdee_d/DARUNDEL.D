// creator  : /tmp/.mount_NearInhFdnjM/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Icewind Dale Enhanced Edition
// resource : DARUNDEL.DLG
// source   : data/DLGFILE.bif
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~DARUNDEL~
//////////////////////////////////////////////////
// WARNING: this file contains non-trivial WEIGHTs
//////////////////////////////////////////////////

IF WEIGHT #2 /* Triggers after states #: 81 87 even though they appear after this state */
~  NumberOfTimesTalkedTo(0)
~ THEN BEGIN 0 // from:
  SAY #2333 /* ~Welcome. I've been expecting you for some time now.~ [ARUN_01] */
  IF ~  NumInPartyGT(1)
~ THEN REPLY #2379 /* ~Expecting us? How is that possible? We've only just recently arrived in town.~ */ DO ~SetGlobal("Know_Arundel","GLOBAL",1)
~ GOTO 1
  IF ~  NumInPartyLT(2)
~ THEN REPLY #2380 /* ~You've been expecting me? How is that possible? I've only just recently arrived in town.~ */ DO ~SetGlobal("Know_Arundel","GLOBAL",1)
~ GOTO 1
  IF ~  Global("Know_Arundel","GLOBAL",0)
~ THEN REPLY #2381 /* ~Who are you, old man?~ */ DO ~SetGlobal("Know_Arundel","GLOBAL",1)
~ GOTO 2
  IF ~  Global("Know_Arundel","GLOBAL",1)
~ THEN REPLY #2382 /* ~You must be Arundel.~ */ GOTO 51
  IF ~  CheckStatGT(LastTalkedToBy,15,INT)
~ THEN REPLY #2383 /* ~Expecting us? I see. You're the one who sent the messenger to Easthaven. You must be the Archdruid of Kuldahar?~ */ DO ~SetGlobal("Know_Arundel","GLOBAL",1)
~ GOTO 3
END

IF ~~ THEN BEGIN 1 // from: 0.0 0.1
  SAY #2334 /* ~Yes, well... bad news travels upon swift wings in these mountains. I know about your expedition from Easthaven. I know why you are here, for it was I who sent for you.~ [ARUN_02] */
  IF ~  NumInPartyGT(1)
CheckStatLT(LastTalkedToBy,12,INT)
~ THEN REPLY #2384 /* ~You sent for us? I don't understand.~ */ GOTO 2
  IF ~  NumInPartyLT(2)
CheckStatLT(LastTalkedToBy,12,INT)
~ THEN REPLY #2392 /* ~You sent for me? I don't understand.~ */ GOTO 2
  IF ~  Global("Know_Arundel","GLOBAL",0)
~ THEN REPLY #2381 /* ~Who are you, old man?~ */ DO ~SetGlobal("Know_Arundel","GLOBAL",1)
~ GOTO 2
  IF ~  Global("Know_Arundel","GLOBAL",1)
~ THEN REPLY #2382 /* ~You must be Arundel.~ */ GOTO 51
  IF ~  CheckStatGT(LastTalkedToBy,11,INT)
CheckStatLT(LastTalkedToBy,16,INT)
~ THEN REPLY #2395 /* ~You? You sent the messenger? You are the Archdruid he spoke of then?~ */ GOTO 3
  IF ~  CheckStatGT(LastTalkedToBy,15,INT)
~ THEN REPLY #2397 /* ~I see. You must be the Archdruid the messenger spoke of.~ */ GOTO 3
END

IF ~~ THEN BEGIN 2 // from: 0.2 1.0 1.1 1.2
  SAY #2335 /* ~I am Arundel, known to some as the Archdruid of Kuldahar. Though I invite you to dispense with the formalities and just call me Arundel, plain and simple. Titles tend only to serve one's own vanity and aren't really of much use in this small mountain community.~ [ARUN_03] */
  IF ~~ THEN REPLY #2398 /* ~You are the Archdruid, eh? Then I assume you can tell me what is going on around here?~ */ GOTO 3
  IF ~~ THEN REPLY #2399 /* ~Very well. Tell me, Arundel, do you know anything about the reports of disturbances in these mountains?~ */ GOTO 3
END

IF ~~ THEN BEGIN 3 // from: 0.4 1.4 1.5 2.0 2.1 51.0 51.1
  SAY #2336 /* ~Yes, it was I who sent Hallaster to Easthaven for help. His death weighs heavily upon my conscience, for not only was he a student of mine, but he was also a friend and trusted companion. He will be missed. As will Hrothgar and the other members of your expedition.~ [ARUN_04] */
  IF ~~ THEN REPLY #2400 /* ~You know about the avalanche?~ */ GOTO 4
  IF ~~ THEN REPLY #2401 /* ~You knew Hrothgar?~ */ GOTO 5
END

IF ~~ THEN BEGIN 4 // from: 3.0
  SAY #2337 /* ~Oh, yes, I know. I also know that it was no accident. Someone or... *something* did not want your party to reach Kuldahar alive.~ [ARUN_05] */
  IF ~~ THEN REPLY #16356 /* ~What is going on around here, old man?~ */ GOTO 6
  IF ~~ THEN REPLY #2404 /* ~Tell me, Arundel, what troubles this town?~ */ GOTO 6
  IF ~~ THEN REPLY #2405 /* ~This someone or something, I presume, is the reason you sent for help?~ */ GOTO 6
END

IF ~~ THEN BEGIN 5 // from: 3.1
  SAY #2338 /* ~Let us say I knew *of* him. Word of his deeds has reached even our small, isolated town. I also know that his death, tragic as it is, was no accident. Someone or something did not want your party to reach Kuldahar alive.~ [ARUN_06] */
  IF ~~ THEN REPLY #16356 /* ~What is going on around here, old man?~ */ GOTO 6
  IF ~~ THEN REPLY #2404 /* ~Tell me, Arundel, what troubles this town?~ */ GOTO 6
  IF ~~ THEN REPLY #2405 /* ~This someone or something, I presume, is the reason you sent for help?~ */ GOTO 6
END

IF ~~ THEN BEGIN 6 // from: 4.0 4.1 4.2 5.0 5.1 5.2
  SAY #2339 /* ~There are malevolent forces at work in these mountains, forces that seek to undermine the delicate balance we druids have struggled to preserve for centuries.~ [ARUN_07] */
  IF ~~ THEN REPLY #2410 /* ~Malevolent forces? Could you be more specific?~ */ DO ~SetGlobal("Know_Balance","GLOBAL",1)
~ GOTO 7
  IF ~~ THEN REPLY #19548 /* ~Look, why don't you cease your tedious ramblings on the philosophies of nature, and just tell me who's behind all this nonsense?~ */ DO ~SetGlobal("Know_Balance","GLOBAL",1)
~ GOTO 9
END

IF ~~ THEN BEGIN 7 // from: 6.0
  SAY #16368 /* ~Would that I could. The face of the evil remains hidden, but its presence is unmistakable. All about us, there are signs of its damaging influence on the balance... the unnatural weather, the recent rash of abductions, the numerous monster sightings in the pass...~ [ARUN_08] */
  IF ~~ THEN GOTO 8
END

IF ~~ THEN BEGIN 8 // from: 7.0
  SAY #16369 /* ~These all point toward something sinister. Even the animals sense something is amiss.~ [ARUN_09] */
  IF ~~ THEN REPLY #2412 /* ~Can you tell me more about these disturbances?~ */ GOTO 11
  IF ~~ THEN REPLY #47 /* ~You spoke before of balance. What sort of balance are you talking about?~ */ GOTO 23
END

IF ~~ THEN BEGIN 9 // from: 6.1
  SAY #16368 /* ~Would that I could. The face of the evil remains hidden, but its presence is unmistakable. All about us, there are signs of its damaging influence on the balance... the unnatural weather, the recent rash of abductions, the numerous monster sightings in the pass...~ [ARUN_08] */
  IF ~~ THEN GOTO 10
END

IF ~~ THEN BEGIN 10 // from: 9.0
  SAY #16369 /* ~These all point toward something sinister. Even the animals sense something is amiss.~ [ARUN_09] */
  IF ~~ THEN REPLY #2412 /* ~Can you tell me more about these disturbances?~ */ GOTO 11
  IF ~~ THEN REPLY #47 /* ~You spoke before of balance. What sort of balance are you talking about?~ */ GOTO 23
END

IF ~~ THEN BEGIN 11 // from: 8.0 10.0 13.0 16.2 18.0 22.0 24.5 26.3 28.2 35.0 47.0
  SAY #2342 /* ~I can only tell you of what little I know. Which disturbances would you have me speak of?~ [ARUN_12] */
  IF ~~ THEN REPLY #2416 /* ~Tell me of the unnatural weather.~ */ GOTO 12
  IF ~~ THEN REPLY #2417 /* ~Tell me about the recent rash of abductions.~ */ GOTO 14
  IF ~~ THEN REPLY #2428 /* ~Tell me about the monster sightings.~ */ GOTO 19
  IF ~~ THEN REPLY #47 /* ~You spoke before of balance. What sort of balance are you talking about?~ */ GOTO 23
  IF ~  Global("Vale_Quest","GLOBAL",0)
NumInPartyGT(1)
~ THEN REPLY #2430 /* ~Never mind. So what are we to do about all this?~ */ GOTO 36
  IF ~  Global("Vale_Quest","GLOBAL",0)
NumInPartyLT(2)
~ THEN REPLY #2431 /* ~Never mind. So what am I to do about all this?~ */ GOTO 36
  IF ~  Global("Vale_Quest","GLOBAL",1)
~ THEN REPLY #2432 /* ~Never mind. Tell me again... what must be done?~ */ GOTO 43
  IF ~  GlobalGT("Vale_Quest","GLOBAL",0)
NumInPartyLT(2)
~ THEN REPLY #2433 /* ~Never mind. I will do what I can. Farewell.~ */ EXIT
  IF ~  GlobalGT("Vale_Quest","GLOBAL",0)
NumInPartyGT(1)
~ THEN REPLY #2434 /* ~Never mind. We will do what we can. Farewell.~ */ EXIT
END

IF ~~ THEN BEGIN 12 // from: 11.0
  SAY #16389 /* ~The weather in these mountains has always been harsh, but never like this. Fierce storms ravage the valley without warning, often lasting for several days at a time before vanishing as quickly as they come.~ [ARUN_13] */
  IF ~~ THEN GOTO 13
END

IF ~~ THEN BEGIN 13 // from: 12.0
  SAY #16390 /* ~It is barely midway into Leafall, and yet the pass to the south has been snowed in entirely. Weather such as this is most unnatural. Nature presents itself in cycles that are predictable by those who know what to look for.~ [ARUN_14] */
  IF ~~ THEN REPLY #2412 /* ~Can you tell me more about these disturbances?~ */ GOTO 11
  IF ~~ THEN REPLY #47 /* ~You spoke before of balance. What sort of balance are you talking about?~ */ GOTO 23
  IF ~  Global("Vale_Quest","GLOBAL",0)
NumInPartyGT(1)
~ THEN REPLY #2438 /* ~I see. So what are we to do about all this?~ */ GOTO 36
  IF ~  Global("Vale_Quest","GLOBAL",0)
NumInPartyLT(2)
~ THEN REPLY #21 /* ~I see. So what am I to do about all this?~ */ GOTO 36
  IF ~  Global("Vale_Quest","GLOBAL",1)
~ THEN REPLY #1634 /* ~Tell me again... what must be done?~ */ GOTO 43
  IF ~  GlobalGT("Vale_Quest","GLOBAL",0)
NumInPartyLT(2)
~ THEN REPLY #2439 /* ~I will do what I can. Farewell.~ */ EXIT
  IF ~  GlobalGT("Vale_Quest","GLOBAL",0)
NumInPartyGT(1)
~ THEN REPLY #2440 /* ~We will do what we can. Farewell.~ */ EXIT
END

IF ~~ THEN BEGIN 14 // from: 11.1
  SAY #16398 /* ~Ah, yes. Terrible. Terrible. At first, there were tales told by travelers of companions disappearing into the night, snatched up from their bedrolls as they camped along the narrow trail that winds through the pass.~ [ARUN_15] */
  IF ~~ THEN GOTO 15
END

IF ~~ THEN BEGIN 15 // from: 14.0
  SAY #16400 /* ~We did not think much of these tales, for such occurrences are not unheard of in these mountains.~ [ARUN_16] */
  IF ~~ THEN GOTO 16
END

IF ~~ THEN BEGIN 16 // from: 15.0
  SAY #16401 /* ~Then one night Conlan's boy, Sheemish, went missing. The next morning, the whole town searched for the boy but turned up nothing. He was just gone. Vanished without a trace.~ [ARUN_17] */
  IF ~~ THEN REPLY #2443 /* ~That is strange indeed.~ */ GOTO 17
  IF ~~ THEN REPLY #2444 /* ~Some tavern ghost stories and a little boy lost in the mountains? Don't you think you are overreacting?~ */ GOTO 17
  IF ~~ THEN REPLY #2412 /* ~Can you tell me more about these disturbances?~ */ GOTO 11
  IF ~~ THEN REPLY #47 /* ~You spoke before of balance. What sort of balance are you talking about?~ */ GOTO 23
  IF ~  Global("Vale_Quest","GLOBAL",0)
NumInPartyGT(1)
~ THEN REPLY #2438 /* ~I see. So what are we to do about all this?~ */ GOTO 36
  IF ~  Global("Vale_Quest","GLOBAL",0)
NumInPartyLT(2)
~ THEN REPLY #21 /* ~I see. So what am I to do about all this?~ */ GOTO 36
  IF ~  Global("Vale_Quest","GLOBAL",1)
~ THEN REPLY #1634 /* ~Tell me again... what must be done?~ */ GOTO 43
  IF ~  GlobalGT("Vale_Quest","GLOBAL",0)
NumInPartyLT(2)
~ THEN REPLY #2439 /* ~I will do what I can. Farewell.~ */ EXIT
  IF ~  GlobalGT("Vale_Quest","GLOBAL",0)
NumInPartyGT(1)
~ THEN REPLY #2440 /* ~We will do what we can. Farewell.~ */ EXIT
END

IF ~~ THEN BEGIN 17 // from: 16.0 16.1
  SAY #16416 /* ~The boy was just the first. Several nights later, another disappeared—Maegan Potts, the local midwife. Her husband Kaleel was grief-stricken to the point of madness. With barely a word to anyone, he snatched up his sword and marched off into the darkness after his wife. No one has heard from him since.~ [ARUN_18] */
  IF ~~ THEN GOTO 18
END

IF ~~ THEN BEGIN 18 // from: 17.0
  SAY #16417 /* ~And now, the abductions are occurring *more* frequently. Eidan, the old innkeeper from the Evening Shade, was taken only three days ago.~ [ARUN_19] */
  IF ~~ THEN REPLY #2412 /* ~Can you tell me more about these disturbances?~ */ GOTO 11
  IF ~~ THEN REPLY #47 /* ~You spoke before of balance. What sort of balance are you talking about?~ */ GOTO 23
  IF ~  Global("Vale_Quest","GLOBAL",0)
NumInPartyGT(1)
~ THEN REPLY #2438 /* ~I see. So what are we to do about all this?~ */ GOTO 36
  IF ~  Global("Vale_Quest","GLOBAL",0)
NumInPartyLT(2)
~ THEN REPLY #21 /* ~I see. So what am I to do about all this?~ */ GOTO 36
  IF ~  Global("Vale_Quest","GLOBAL",1)
~ THEN REPLY #1634 /* ~Tell me again... what must be done?~ */ GOTO 43
  IF ~  GlobalGT("Vale_Quest","GLOBAL",0)
NumInPartyLT(2)
~ THEN REPLY #2439 /* ~I will do what I can. Farewell.~ */ EXIT
  IF ~  GlobalGT("Vale_Quest","GLOBAL",0)
NumInPartyGT(1)
~ THEN REPLY #2440 /* ~We will do what we can. Farewell.~ */ EXIT
END

IF ~~ THEN BEGIN 19 // from: 11.2
  SAY #16425 /* ~As I'm sure you have noticed by now, there seems to be quite a few goblins about. It is not usual to see so many of their kind roaming the mountains so late in the year. It is almost as if something has drawn them out of their holes, like carrion birds drawn to the scent of death.~ [ARUN_20] */
  IF ~~ THEN GOTO 20
END

IF ~~ THEN BEGIN 20 // from: 19.0
  SAY #16426 /* ~As if the goblins weren't enough, several giants have been spotted moving through the pass in groups as large as ten.~ [ARUN_21] */
  IF ~~ THEN GOTO 21
END

IF ~~ THEN BEGIN 21 // from: 20.0
  SAY #16427 /* ~That many giants traveling together in such numbers indicates they are organized and are acting with a singular purpose. I have watched their activities closely. Their tracks trace a deliberate pattern through the mountains, almost as if they were on patrol.~ [ARUN_22] */
  IF ~~ THEN GOTO 22
END

IF ~~ THEN BEGIN 22 // from: 21.0
  SAY #16429 /* ~Another thing... while I was out scouting the giants, I discovered other sets of tracks, tracks I have never encountered before. What manner of beast made them... I could not say.~ [ARUN_23] */
  IF ~~ THEN REPLY #2412 /* ~Can you tell me more about these disturbances?~ */ GOTO 11
  IF ~~ THEN REPLY #47 /* ~You spoke before of balance. What sort of balance are you talking about?~ */ GOTO 23
  IF ~  Global("Vale_Quest","GLOBAL",0)
NumInPartyGT(1)
~ THEN REPLY #2438 /* ~I see. So what are we to do about all this?~ */ GOTO 36
  IF ~  Global("Vale_Quest","GLOBAL",0)
NumInPartyLT(2)
~ THEN REPLY #21 /* ~I see. So what am I to do about all this?~ */ GOTO 36
  IF ~  Global("Vale_Quest","GLOBAL",1)
~ THEN REPLY #1634 /* ~Tell me again... what must be done?~ */ GOTO 43
  IF ~  GlobalGT("Vale_Quest","GLOBAL",0)
NumInPartyLT(2)
~ THEN REPLY #2439 /* ~I will do what I can. Farewell.~ */ EXIT
  IF ~  GlobalGT("Vale_Quest","GLOBAL",0)
NumInPartyGT(1)
~ THEN REPLY #2440 /* ~We will do what we can. Farewell.~ */ EXIT
END

IF ~~ THEN BEGIN 23 // from: 8.1 10.1 11.3 13.1 16.3 18.1 22.1
  SAY #16436 /* ~*The* balance. It is what the druids of Kuldahar hold sacred and have worked to preserve for generations. It is all around us. It *is* us.~ [ARUN_24] */
  IF ~~ THEN GOTO 24
END

IF ~~ THEN BEGIN 24 // from: 23.0
  SAY #16437 /* ~Balance is the harmony that is achieved when man and nature learn to coexist, no longer contending with one another, but coming together as two parts of a whole.~ [ARUN_25] */
  IF ~  Class(LastTalkedToBy,RANGER_ALL)
!Race(LastTalkedToBy,ELF)
~ THEN REPLY #2466 /* ~I understand. Such balance is an ideal worth striving for indeed.~ */ GOTO 25
  IF ~  Class(LastTalkedToBy,DRUID_ALL)
!Race(LastTalkedToBy,ELF)
!Class(LastTalkedToBy,SHAMAN)
~ THEN REPLY #2466 /* ~I understand. Such balance is an ideal worth striving for indeed.~ */ GOTO 25
  IF ~  Class(LastTalkedToBy,RANGER_ALL)
Race(LastTalkedToBy,ELF)
~ THEN REPLY #2466 /* ~I understand. Such balance is an ideal worth striving for indeed.~ */ GOTO 25
  IF ~  Class(LastTalkedToBy,DRUID_ALL)
Race(LastTalkedToBy,ELF)
~ THEN REPLY #2466 /* ~I understand. Such balance is an ideal worth striving for indeed.~ */ GOTO 25
  IF ~  !Class(LastTalkedToBy,RANGER_ALL)
!Class(LastTalkedToBy,DRUID)
!Class(LastTalkedToBy,FIGHTER_DRUID)
!Race(LastTalkedToBy,ELF)
~ THEN REPLY #2470 /* ~You really take this nature thing seriously, don't you?~ */ GOTO 25
  IF ~~ THEN REPLY #2412 /* ~Can you tell me more about these disturbances?~ */ GOTO 11
  IF ~~ THEN REPLY #2413 /* ~What can you tell me about the druids of Kuldahar?~ */ GOTO 25
  IF ~  Global("Vale_Quest","GLOBAL",0)
NumInPartyGT(1)
~ THEN REPLY #2438 /* ~I see. So what are we to do about all this?~ */ GOTO 36
  IF ~  Global("Vale_Quest","GLOBAL",0)
NumInPartyLT(2)
~ THEN REPLY #21 /* ~I see. So what am I to do about all this?~ */ GOTO 36
  IF ~  Global("Vale_Quest","GLOBAL",1)
~ THEN REPLY #1634 /* ~Tell me again... what must be done?~ */ GOTO 43
  IF ~  GlobalGT("Vale_Quest","GLOBAL",0)
NumInPartyLT(2)
~ THEN REPLY #2439 /* ~I will do what I can. Farewell.~ */ EXIT
  IF ~  GlobalGT("Vale_Quest","GLOBAL",0)
NumInPartyGT(1)
~ THEN REPLY #2440 /* ~We will do what we can. Farewell.~ */ EXIT
END

IF ~~ THEN BEGIN 25 // from: 24.0 24.1 24.2 24.3 24.4 24.6 47.1
  SAY #16459 /* ~Balance is the belief that this town is built upon... the very reason for its existence. Druids of Silvanus, the Oak Father, have tended this shrine since the beginning. For hundreds of years, we have striven to achieve the ideal balance between man and nature.~ [ARUN_26] */
  IF ~~ THEN GOTO 26
END

IF ~~ THEN BEGIN 26 // from: 25.0
  SAY #16479 /* ~When settlers finally came to this pass, it was the Archdruid Tolben, my predecessor, who laid the foundation for the relationship that led to the birth of this community.~ [ARUN_27] */
  IF ~~ THEN REPLY #2478 /* ~Shrine? What shrine are you talking about?~ */ GOTO 27
  IF ~  Global("Know_Tolben","GLOBAL",1)
~ THEN REPLY #2479 /* ~Archdruid Tolben? The statue in the center of town... it is of him, yes?~ */ GOTO 29
  IF ~  Global("Know_Tolben","GLOBAL",0)
~ THEN REPLY #2480 /* ~Who is this Tolben?~ */ DO ~SetGlobal("Know_Tolben","GLOBAL",1)
~ GOTO 29
  IF ~~ THEN REPLY #2412 /* ~Can you tell me more about these disturbances?~ */ GOTO 11
  IF ~  Global("Vale_Quest","GLOBAL",0)
NumInPartyGT(1)
~ THEN REPLY #2438 /* ~I see. So what are we to do about all this?~ */ GOTO 36
  IF ~  Global("Vale_Quest","GLOBAL",0)
NumInPartyLT(2)
~ THEN REPLY #21 /* ~I see. So what am I to do about all this?~ */ GOTO 36
  IF ~  Global("Vale_Quest","GLOBAL",1)
~ THEN REPLY #1634 /* ~Tell me again... what must be done?~ */ GOTO 43
  IF ~  GlobalGT("Vale_Quest","GLOBAL",0)
NumInPartyLT(2)
~ THEN REPLY #2439 /* ~I will do what I can. Farewell.~ */ EXIT
  IF ~  GlobalGT("Vale_Quest","GLOBAL",0)
NumInPartyGT(1)
~ THEN REPLY #2440 /* ~We will do what we can. Farewell.~ */ EXIT
END

IF ~~ THEN BEGIN 27 // from: 26.0
  SAY #16588 /* ~The Great Oak. The massive tree that stands above us... around us. It is a holy shrine to Silvanus, for it was he who planted its seed when Faerûn was first born. It is a testament to the raw power of nature, a monument to its ability to thrive in the face of adversity.~ [ARUN_28] */
  IF ~~ THEN GOTO 28
END

IF ~~ THEN BEGIN 28 // from: 27.0
  SAY #16591 /* ~Thanks to Tolben, the Great Oak we druids called the Kuldahar, and the town that has come to be known by the same name, have together become a monument of even greater significance... a monument to the balance.~ [ARUN_29] */
  IF ~  Global("Know_Tolben","GLOBAL",0)
~ THEN REPLY #2480 /* ~Who is this Tolben?~ */ DO ~SetGlobal("Know_Tolben","GLOBAL",1)
~ GOTO 29
  IF ~  Global("Know_Tolben","GLOBAL",1)
~ THEN REPLY #2479 /* ~Archdruid Tolben? The statue in the center of town... it is of him, yes?~ */ GOTO 29
  IF ~~ THEN REPLY #2412 /* ~Can you tell me more about these disturbances?~ */ GOTO 11
  IF ~  Global("Vale_Quest","GLOBAL",0)
NumInPartyGT(1)
~ THEN REPLY #2438 /* ~I see. So what are we to do about all this?~ */ GOTO 36
  IF ~  Global("Vale_Quest","GLOBAL",0)
NumInPartyLT(2)
~ THEN REPLY #21 /* ~I see. So what am I to do about all this?~ */ GOTO 36
  IF ~  Global("Vale_Quest","GLOBAL",1)
~ THEN REPLY #1634 /* ~Tell me again... what must be done?~ */ GOTO 43
  IF ~  GlobalGT("Vale_Quest","GLOBAL",0)
NumInPartyLT(2)
~ THEN REPLY #2439 /* ~I will do what I can. Farewell.~ */ EXIT
  IF ~  GlobalGT("Vale_Quest","GLOBAL",0)
NumInPartyGT(1)
~ THEN REPLY #2440 /* ~We will do what we can. Farewell.~ */ EXIT
END

IF ~~ THEN BEGIN 29 // from: 26.1 26.2 28.0 28.1
  SAY #34517 /* ~Tolben was the catalyst for the transformation of the shrine from a sacred grove to a thriving community in which man and nature exist as one. At first, settlers were kept away from this site. The druids of old saw outsiders as an affront to the sanctity of the tree and its sphere of benign influence.~ [ARUN_30] */
  IF ~~ THEN GOTO 30
END

IF ~~ THEN BEGIN 30 // from: 29.0
  SAY #2352 /* ~They erected thorny brambles to keep intruders out, and used their powers to frighten away the men and women that came to build homes in a place they felt was... obviously so close to the gods.~ [ARUN_31] */
  IF ~~ THEN GOTO 31
END

IF ~~ THEN BEGIN 31 // from: 30.0
  SAY #16602 /* ~It wasn't until the succession of Archdruid Tolben that things changed. Unlike his predecessors, he believed that the settlement of the valley was not only inevitable, but it was actually the will of Silvanus.~ [ARUN_32] */
  IF ~~ THEN GOTO 32
END

IF ~~ THEN BEGIN 32 // from: 31.0
  SAY #16603 /* ~He also believed that we had been wrong in keeping the settlers away, and that the Oak Father had intended people to share in the miracle of the Great Oak from the beginning.~ [ARUN_33] */
  IF ~~ THEN GOTO 33
END

IF ~~ THEN BEGIN 33 // from: 32.0
  SAY #2354 /* ~When Tolben finally became Archdruid, he formed a plan to fulfill the destiny of this sacred site by bringing about a union between the Great Oak shrine and the settlers.~ [ARUN_34] */
  IF ~~ THEN GOTO 34
END

IF ~~ THEN BEGIN 34 // from: 33.0
  SAY #16606 /* ~It was this union that the Archdruid Tolben believed would achieve the harmony that we had been striving for for generations... the harmony between man and nature. As it stands, Kuldahar is a monument to this vision.~ [ARUN_35] */
  IF ~~ THEN GOTO 35
END

IF ~~ THEN BEGIN 35 // from: 34.0
  SAY #16607 /* ~The tree and town exist in a natural symbiosis where it is next to impossible to tell where one leaves off and the other begins. But now, the balance is threatened.~ [ARUN_36] */
  IF ~~ THEN REPLY #2412 /* ~Can you tell me more about these disturbances?~ */ GOTO 11
  IF ~  Global("Vale_Quest","GLOBAL",0)
NumInPartyGT(1)
~ THEN REPLY #2438 /* ~I see. So what are we to do about all this?~ */ GOTO 36
  IF ~  Global("Vale_Quest","GLOBAL",0)
NumInPartyLT(2)
~ THEN REPLY #21 /* ~I see. So what am I to do about all this?~ */ GOTO 36
  IF ~  Global("Vale_Quest","GLOBAL",1)
~ THEN REPLY #1634 /* ~Tell me again... what must be done?~ */ GOTO 43
  IF ~  GlobalGT("Vale_Quest","GLOBAL",0)
NumInPartyLT(2)
~ THEN REPLY #2439 /* ~I will do what I can. Farewell.~ */ EXIT
  IF ~  GlobalGT("Vale_Quest","GLOBAL",0)
NumInPartyGT(1)
~ THEN REPLY #2440 /* ~We will do what we can. Farewell.~ */ EXIT
END

IF ~~ THEN BEGIN 36 // from: 11.4 11.5 13.2 13.3 16.4 16.5 18.2 18.3 22.2 22.3 24.7 24.8 26.4 26.5 28.3 28.4 35.1 35.2
  SAY #16614 /* ~I fear that if we do not soon discover the source of these disturbances, then all that we have worked for will be destroyed.~ [ARUN_37] */
  IF ~~ THEN GOTO 37
END

IF ~~ THEN BEGIN 37 // from: 36.0
  SAY #16615 /* ~The evil that has come to these mountains infects this town like a disease. As its people suffer, so does the tree suffer from the sickness that attacks the balance, corrupting it with its very presence.~ [ARUN_38] */
  IF ~~ THEN GOTO 38
END

IF ~~ THEN BEGIN 38 // from: 37.0
  SAY #16621 /* ~Already, the circle of warmth that radiates from the Great Oak has begun to recede.~ [ARUN_39] */
  IF ~~ THEN GOTO 39
END

IF ~~ THEN BEGIN 39 // from: 38.0
  SAY #16623 /* ~We were forced to abandon the outlying farmsteads as a result of the shrine's fading power. If we do not take action soon, I am afraid that the life-giving warmth will cease altogether.~ [ARUN_40] */
  IF ~~ THEN GOTO 40
END

IF ~~ THEN BEGIN 40 // from: 39.0
  SAY #16626 /* ~Both the Great Oak and the town nestled within its roots will die. This must *not* happen. We need your help.~ [ARUN_41] */
  IF ~~ THEN REPLY #2503 /* ~What? Help you? I don't think so, old man. I'm only interested in getting out of these miserable mountains alive. Understand?~ */ DO ~IncrementGlobal("Chaotic_Arundel_1","GLOBAL",-1)
IncrementGlobal("Law","GLOBAL",-1)
~ GOTO 41
  IF ~~ THEN REPLY #2504 /* ~I'd like to help you, but there really isn't anything I can do to help.~ */ GOTO 41
  IF ~~ THEN REPLY #2505 /* ~Very well, together we shall root out this evil that threatens this town. What must we do?~ */ DO ~SetGlobal("Vale_Quest","GLOBAL",1)
SetGlobal("#ar3000_reveal","GLOBAL",1)
RevealAreaOnMap("ar3000")
SetGlobal("AddEntry10626","GLOBAL",1)
SetQuestDone(34498)
SetQuestDone(2051)
~ GOTO 43
END

IF ~~ THEN BEGIN 41 // from: 40.0 40.1
  SAY #16631 /* ~I understand, but the circumstances leave you little choice *but* to get involved. I needn't remind you that the avalanche that wiped out your expedition, the one that you were fortunate to survive, has blocked the way back to the Ten Towns. As I mentioned before, the pass south has been entirely snowed-in.~ [ARUN_42] */
  IF ~~ THEN GOTO 42
END

IF ~~ THEN BEGIN 42 // from: 41.0
  SAY #16632 /* ~There is no other way out of this valley. Your fate and the fate of Kuldahar are intertwined. You *must* discover the source of the disturbances and restore the balance... or we shall all perish together.~ [ARUN_43] */
  IF ~~ THEN REPLY #2505 /* ~Very well, together we shall root out this evil that threatens this town. What must we do?~ */ DO ~SetGlobal("Vale_Quest","GLOBAL",1)
SetGlobal("#ar3000_reveal","GLOBAL",1)
RevealAreaOnMap("ar3000")
SetGlobal("AddEntry10626","GLOBAL",1)
SetQuestDone(34498)
SetQuestDone(2051)
~ GOTO 43
  IF ~~ THEN REPLY #2508 /* ~I see your point. Well then, where shall we begin?~ */ DO ~SetGlobal("Vale_Quest","GLOBAL",1)
SetGlobal("#ar3000_reveal","GLOBAL",1)
RevealAreaOnMap("ar3000")
SetGlobal("AddEntry10626","GLOBAL",1)
SetQuestDone(34498)
SetQuestDone(2051)
~ GOTO 43
  IF ~~ THEN REPLY #2509 /* ~If saving my own skin means helping you out, then that's what I will do. But get one thing straight, I wouldn't give two coppers for you, your town, or your precious balance. I mean to stay alive... one way or another.~ */ DO ~SetGlobal("Vale_Quest","GLOBAL",1)
SetGlobal("#ar3000_reveal","GLOBAL",1)
RevealAreaOnMap("ar3000")
IncrementGlobal("Evil_Arundel_1","GLOBAL",-1)
IncrementGlobal("Good","GLOBAL",-1)
SetGlobal("AddEntry16556","GLOBAL",1)
SetQuestDone(34498)
SetQuestDone(2051)
~ GOTO 43
END

IF ~~ THEN BEGIN 43 // from: 11.6 13.4 16.6 18.4 22.4 24.9 26.6 28.5 35.3 40.2 42.0 42.1 42.2 47.3
  SAY #16636 /* ~I suggest you begin by investigating the Vale of Shadows. It is a place not far from here. Darkness has always clung to the floor of the small canyon, as if the light of the sun itself were wary of the place.~ [ARUN_44] */
  IF ~~ THEN GOTO 44
END

IF ~~ THEN BEGIN 44 // from: 43.0
  SAY #16637 /* ~There are a number of ancient crypts hidden within the shadows of the Vale's narrow cliff walls. There have been rumors of the dead awakening and emerging from their dusty tombs to walk once more amongst men.~ [ARUN_45] */
  IF ~~ THEN GOTO 45
END

IF ~~ THEN BEGIN 45 // from: 44.0
  SAY #16638 /* ~If these rumors are true, then I suspect that whatever is responsible for disturbing their slumber may be behind the other disturbances as well.~ [ARUN_46] */
  IF ~~ THEN GOTO 46
END

IF ~~ THEN BEGIN 46 // from: 45.0
  SAY #16639 /* ~Go to the Vale of Shadows. Learn what you can about the happenings there, then return here and we shall discuss a course of action. Good luck, and farewell.~ [ARUN_47] */
  IF ~~ THEN EXIT
END

IF WEIGHT #3 /* Triggers after states #: 81 87 even though they appear after this state */
~  NumTimesTalkedToGT(0)
Global("Vale_Quest","GLOBAL",1)
Global("AR3000_Visited","GLOBAL",0)
~ THEN BEGIN 47 // from: 48.0 53.3 53.4 53.5 54.0 54.1 56.0 56.1 58.0 58.1 59.0 59.1
  SAY #2361 /* ~Please... you must make haste. Time works *against* us. We must discover the source of this evil before the balance is altered irrevocably.~ [ARUN_48] */
  IF ~~ THEN REPLY #2510 /* ~I understand. Before I go, could you tell me more of the disturbances in the pass?~ */ GOTO 11
  IF ~~ THEN REPLY #2511 /* ~I understand. Before I go, could you tell me more about the druids of Kuldahar?~ */ GOTO 25
  IF ~  Global("Ghereg_Head","GLOBAL",1)
Global("SPRITE_IS_DEADGhereg","GLOBAL",0)
~ THEN REPLY #2512 /* ~I thought you should know... I came across an ogre in the pass outside of town. This ogre, who calls himself Ghereg, complained to me about a sharp pain in his head. Is there something you can do to help him?~ */ GOTO 49
  IF ~  Global("Vale_Quest","GLOBAL",1)
~ THEN REPLY #1634 /* ~Tell me again... what must be done?~ */ GOTO 43
  IF ~  GlobalGT("Vale_Quest","GLOBAL",0)
NumInPartyLT(2)
~ THEN REPLY #2439 /* ~I will do what I can. Farewell.~ */ EXIT
  IF ~  GlobalGT("Vale_Quest","GLOBAL",0)
NumInPartyGT(1)
~ THEN REPLY #2440 /* ~We will do what we can. Farewell.~ */ EXIT
END

IF WEIGHT #4 /* Triggers after states #: 81 87 even though they appear after this state */
~  NumTimesTalkedToGT(0)
Global("Vale_Quest","GLOBAL",1)
Global("AR3000_Visited","GLOBAL",1)
~ THEN BEGIN 48 // from:
  SAY #2362 /* ~Ah, you have returned. What news? Does the evil we seek lie within the Vale of Shadows?~ [ARUN_49] */
  IF ~  Global("Kress_Quest","GLOBAL",0)
~ THEN REPLY #2517 /* ~I'm afraid I haven't discovered anything of use yet. I shall return when I know more.~ */ GOTO 47
  IF ~  GlobalGT("Kress_Quest","GLOBAL",0)
GlobalLT("Kress_Quest","GLOBAL",4)
~ THEN REPLY #2518 /* ~Deep within one of the tombs in the Vale, I spoke with a spirit named Kresselack. This spirit claims to have information about the evil we seek.~ */ GOTO 52
  IF ~  Global("Kress_Quest","GLOBAL",4)
~ THEN REPLY #2519 /* ~I've discovered that the undead in the Vale of Shadows were not connected to the disturbances in the pass.~ */ DO ~AddXP2DA("Level_4_Hard")
DisplayStringNoNameDlg(Myself,16727)
SetGlobal("Vale_Quest","GLOBAL",2)
~ GOTO 61
END

IF ~~ THEN BEGIN 49 // from: 47.2 60.0 79.0
  SAY #2364 /* ~Interesting. It is impossible to determine exactly what ails him without examining him myself, but I do know of an herbal remedy that may ease his suffering. If you like, I could tell you the recipe so that you may help him help himself.~ [ARUN_50] */
  IF ~~ THEN REPLY #2520 /* ~I won't be the go-between for druids and whining ogres. Forget it. He can rot for all I care. Farewell.~ */ EXIT
  IF ~~ THEN REPLY #2521 /* ~Very well. What is this recipe?~ */ GOTO 50
END

IF ~~ THEN BEGIN 50 // from: 49.1
  SAY #2365 /* ~Tell him to gather a handful of frostberries that grow throughout these mountains. He must squeeze the juices from the berries into a pot of boiling tundra grass. Once mixed, the entire brew must be consumed in order for the pain to subside.~ [ARUN_51] */
  IF ~~ THEN REPLY #2522 /* ~I shall tell him. I'm sure he'll be grateful. Farewell.~ */ DO ~SetGlobal("Ghereg_Head","GLOBAL",2)
~ EXIT
END

IF ~~ THEN BEGIN 51 // from: 0.3 1.3
  SAY #2371 /* ~Yes, I am Arundel, known to some as the Archdruid of Kuldahar. Though I invite you to dispense with the formalities and just call me Arundel, plain and simple. Titles tend only to serve one's own vanity and aren't really of much use in this small mountain community.~ [ARUN_52] */
  IF ~~ THEN REPLY #2398 /* ~You are the Archdruid, eh? Then I assume you can tell me what is going on around here?~ */ GOTO 3
  IF ~~ THEN REPLY #2399 /* ~Very well. Tell me, Arundel, do you know anything about the reports of disturbances in these mountains?~ */ GOTO 3
END

IF ~~ THEN BEGIN 52 // from: 48.1
  SAY #2372 /* ~Interesting. What did this spirit reveal to you?~ [ARUN_53] */
  IF ~~ THEN REPLY #2525 /* ~Nothing yet. He offered to tell me what he knows in exchange for performing a service for him. He wants me to kill a priestess of Auril that is threatening his tomb.~ */ GOTO 53
END

IF ~~ THEN BEGIN 53 // from: 52.0
  SAY #2373 /* ~I see. What do you intend to do?~ [ARUN_54] */
  IF ~  Alignment(LastTalkedToBy,MASK_EVIL)
Global("Kress_Quest","GLOBAL",1)
~ THEN REPLY #2526 /* ~Nothing. I won't play errand boy to some self-important ghost who dangles answers like carrots before a mule. I am nobody's fool!~ */ GOTO 54
  IF ~  Alignment(LastTalkedToBy,MASK_GOOD)
Global("Kress_Quest","GLOBAL",1)
~ THEN REPLY #2527 /* ~I refused his bargain. I cannot justify murder for reward.~ */ GOTO 55
  IF ~  Alignment(LastTalkedToBy,MASK_GENEUTRAL)
Global("Kress_Quest","GLOBAL",1)
~ THEN REPLY #284 /* ~I told him I wouldn't do it. This priestess is *his* problem. She is no concern of mine.~ */ GOTO 57
  IF ~  Global("Kress_Quest","GLOBAL",2)
~ THEN REPLY #2530 /* ~I'm not sure. I told the spirit I would consider his bargain.~ */ GOTO 47
  IF ~  Alignment(LastTalkedToBy,MASK_GOOD)
Global("Kress_Quest","GLOBAL",3)
~ THEN REPLY #2531 /* ~I intend to find this priestess and attempt to reason with her. Should she prove to be amenable, there may not be a need for violence.~ */ GOTO 47
  IF ~  Alignment(LastTalkedToBy,MASK_GENEUTRAL)
Global("Kress_Quest","GLOBAL",3)
~ THEN REPLY #471 /* ~I shall do as he asks.~ */ GOTO 47
  IF ~  Alignment(LastTalkedToBy,MASK_EVIL)
Global("Kress_Quest","GLOBAL",3)
~ THEN REPLY #2534 /* ~I intend to find this frosty bitch and cut her throat.~ */ GOTO 59
END

IF ~~ THEN BEGIN 54 // from: 53.0
  SAY #2374 /* ~I understand your position. Typically, such vengeful spirits are not known for keeping their word. But, in this case, I do not think we have much choice. I urge you to reconsider the spirit's offer in order to learn what it knows—at this point, any information is better than none.~ [ARUN_55] */
  IF ~~ THEN REPLY #2535 /* ~Very well. I shall return to the tomb and speak once more with this spirit.~ */ GOTO 47
  IF ~~ THEN REPLY #2536 /* ~I am still not convinced. I shall think on it some more.~ */ GOTO 47
END

IF ~~ THEN BEGIN 55 // from: 53.1
  SAY #16685 /* ~I understand your position. But perhaps there is more to this priestess than you know. Sometimes, we must choose between the lesser of two evils in order to accomplish good. This is but one of the ways in which balance is maintained.~ [ARUN_56] */
  IF ~~ THEN GOTO 56
END

IF ~~ THEN BEGIN 56 // from: 55.0
  SAY #16686 /* ~I urge you to reconsider the spirit's offer in order to learn what it knows. At this point, any information is better than none.~ [ARUN_57] */
  IF ~~ THEN REPLY #2535 /* ~Very well. I shall return to the tomb and speak once more with this spirit.~ */ GOTO 47
  IF ~~ THEN REPLY #2536 /* ~I am still not convinced. I shall think on it some more.~ */ GOTO 47
END

IF ~~ THEN BEGIN 57 // from: 53.2
  SAY #16688 /* ~I understand your position. But perhaps there is more to this priestess than you know. If she is indeed a servant of the Frostmaiden, then she may be connected in some way to the unnatural weather in the pass.~ [ARUN_58] */
  IF ~~ THEN GOTO 58
END

IF ~~ THEN BEGIN 58 // from: 57.0
  SAY #16689 /* ~I urge you to reconsider the spirit's offer in order to learn what it knows. At this point, any information is better than none.~ [ARUN_59] */
  IF ~~ THEN REPLY #2535 /* ~Very well. I shall return to the tomb and speak once more with this spirit.~ */ GOTO 47
  IF ~~ THEN REPLY #2536 /* ~I am still not convinced. I shall think on it some more.~ */ GOTO 47
END

IF ~~ THEN BEGIN 59 // from: 53.6
  SAY #2377 /* ~Well, if that is what you feel you must do... sometimes, we must choose between the lesser of two evils in order to accomplish good. This is but one of the ways in which balance is maintained.~ [ARUN_60] */
  IF ~~ THEN REPLY #2541 /* ~Spare me your posturing. I have work to do.~ */ GOTO 47
  IF ~~ THEN REPLY #2542 /* ~Whatever. I'll be going now.~ */ GOTO 47
END

IF WEIGHT #5 /* Triggers after states #: 81 87 even though they appear after this state */
~  NumTimesTalkedToGT(0)
Global("Temple_Quest","GLOBAL",1)
Global("AR3600_Visited","GLOBAL",0)
~ THEN BEGIN 60 // from: 70.0
  SAY #2361 /* ~Please... you must make haste. Time works *against* us. We must discover the source of this evil before the balance is altered irrevocably.~ [ARUN_48] */
  IF ~  Global("Ghereg_Head","GLOBAL",1)
Global("SPRITE_IS_DEADGhereg","GLOBAL",0)
~ THEN REPLY #2512 /* ~I thought you should know... I came across an ogre in the pass outside of town. This ogre, who calls himself Ghereg, complained to me about a sharp pain in his head. Is there something you can do to help him?~ */ GOTO 49
  IF ~~ THEN REPLY #1634 /* ~Tell me again... what must be done?~ */ GOTO 69
  IF ~  NumInPartyLT(2)
~ THEN REPLY #2439 /* ~I will do what I can. Farewell.~ */ EXIT
  IF ~  NumInPartyGT(1)
~ THEN REPLY #2440 /* ~We will do what we can. Farewell.~ */ EXIT
END

IF ~~ THEN BEGIN 61 // from: 48.2
  SAY #6074 /* ~Then the true source must lie elsewhere. I sense this evil has taken great care to conceal itself from prying eyes. I fear that by the time we discover it... it may be too late.~ [ARUN_62] */
  IF ~~ THEN REPLY #6105 /* ~So what are we to do?~ */ GOTO 62
END

IF ~~ THEN BEGIN 62 // from: 61.0
  SAY #6075 /* ~There may be a way to find that which does not wish to be found through magical means. However, to accomplish this, I *will* need your help.~ [ARUN_63] */
  IF ~~ THEN REPLY #6106 /* ~We are ready to help any way we can.~ */ GOTO 64
  IF ~~ THEN REPLY #6107 /* ~Do we have any other choice?~ */ GOTO 63
END

IF ~~ THEN BEGIN 63 // from: 62.1
  SAY #6076 /* ~Of course you do. I can only show you the path, I would not presume to choose it for you. You can either choose to help me, thereby helping yourself, or you can choose to allow your fate to be determined by forces you do not understand.~ [ARUN_64] */
  IF ~~ THEN REPLY #6108 /* ~Some choice. Very well, we'll help.~ */ GOTO 64
END

IF ~~ THEN BEGIN 64 // from: 62.0 63.0
  SAY #6077 /* ~Then here is what must be done. I need you to find an ancient druidic artifact known as the Heartstone Gem. It is a powerful scrying stone that can be used to divine the location of this evil.~ [ARUN_65] */
  IF ~~ THEN GOTO 65
END

IF ~~ THEN BEGIN 65 // from: 64.0
  SAY #6078 /* ~Long ago, the Heartstone rested here within this shrine. The druids of Kuldahar used its power to gain insight on the balance and to look into the affairs of men throughout the realms.~ [ARUN_66] */
  IF ~~ THEN GOTO 66
END

IF ~~ THEN BEGIN 66 // from: 65.0
  SAY #6080 /* ~Then, one day an initiate of the shrine stole the Heartstone and fled Kuldahar. The young druid had grown impatient with the humble teachings of his mentor, the Archdruid, and hungered for power of his own. He disappeared into the mountains, along with the artifact, and was never heard from again.~ [ARUN_67] */
  IF ~~ THEN GOTO 67
END

IF ~~ THEN BEGIN 67 // from: 66.0
  SAY #6081 /* ~A few short years after the theft, there were rumors of a strange cult establishing a temple in these mountains. It is conceivable that the rogue druid may have been connected in some way with the emergence of this new cult. If so, then it is possible that the Heartstone Gem may still be found within this temple.~ [ARUN_68] */
  IF ~~ THEN GOTO 68
END

IF ~~ THEN BEGIN 68 // from: 67.0
  SAY #6082 /* ~The temple is rumored to lie in a canyon far to the east of Kuldahar. I have updated your map to help you find your way. Journey to the temple and discover if the Heartstone is indeed there. If so, return it to Kuldahar and I shall use its power to find the answers we seek.~ [ARUN_69] */
  IF ~~ THEN REPLY #6109 /* ~Very well. We shall do as you ask.~ */ DO ~SetGlobal("Temple_Quest","GLOBAL",1)
SetGlobal("#ar3600_reveal","GLOBAL",1)
RevealAreaOnMap("ar3600")
AddJournalEntry(5063,QUEST)
SetQuestDone(416)
SetQuestDone(1340)
~ EXIT
END

IF ~~ THEN BEGIN 69 // from: 60.1
  SAY #6083 /* ~Journey to the temple I have marked on your map and discover if the Heartstone is indeed there. If so, return it to Kuldahar and I shall use its power to find the answers we seek.~ [ARUN_70] */
  IF ~~ THEN REPLY #18109 /* ~Thank you. Farewell.~ */ EXIT
END

IF WEIGHT #6 /* Triggers after states #: 81 87 even though they appear after this state */
~  NumTimesTalkedToGT(0)
Global("Temple_Quest","GLOBAL",1)
Global("AR3600_Visited","GLOBAL",1)
~ THEN BEGIN 70 // from:
  SAY #6084 /* ~Ah, you have returned. What news? Have you found the Heartstone Gem?~ [ARUN_71] */
  IF ~  Global("Heartstone_Stolen","GLOBAL",0)
~ THEN REPLY #2517 /* ~I'm afraid I haven't discovered anything of use yet. I shall return when I know more.~ */ GOTO 60
  IF ~  Global("Heartstone_Stolen","GLOBAL",1)
~ THEN REPLY #6112 /* ~We discovered that the Heartstone was indeed at the temple. Unfortunately, someone seemed to have gotten there first and taken the Gem.~ */ DO ~SetGlobal("Temple_Quest","GLOBAL",2)
~ GOTO 71
END

IF ~~ THEN BEGIN 71 // from: 70.1
  SAY #6091 /* ~Ah, this is terrible news. Did you find any clues as to who these mysterious thieves may be or where they might have taken the Gem?~ [ARUN_72] */
  IF ~  PartyHasItem("Poison")
~ THEN REPLY #6113 /* ~I found the body of a Talonite priest among the corpses of the slain cultists and their verbeeg guards. He was carrying this vial of strange liquid.~ */ DO ~TakePartyItem("Poison")
AddXP2DA("Level_5_Hard")
DisplayStringNoNameDlg(Myself,16049)
~ GOTO 72
  IF ~  !PartyHasItem("Poison")
~ THEN REPLY #6114 /* ~A number of the temple's acolytes and verbeeg guards were already dead when we arrived. There was evidence that some were poisoned by what looked to be snake bites.~ */ DO ~AddXP2DA("Level_5_Easy")
DisplayStringNoNameDlg(Myself,16049)
~ GOTO 76
END

IF ~~ THEN BEGIN 72 // from: 71.0
  SAY #6092 /* ~Hmm. The liquid appears to be a form of undiluted snake venom. No doubt this priest of Talona was carrying it for use as a poison. You did well in bringing this to me. This may be just the clue we needed.~ [ARUN_73] */
  IF ~~ THEN REPLY #988 /* ~What do you mean?~ */ GOTO 73
END

IF ~~ THEN BEGIN 73 // from: 72.0
  SAY #6093 /* ~You see, once extracted, venom such as this tends to lose its potency rather quickly... usually over the course of a few days. So, it follows that this Talonite must have obtained the poison from somewhere within these mountains. There is only one place where poisonous reptiles could thrive in these cold, wind-swept mountains.~ [ARUN_74] */
  IF ~~ THEN REPLY #16715 /* ~And that place is?~ */ GOTO 74
END

IF ~~ THEN BEGIN 74 // from: 73.0 78.0
  SAY #3208 /* ~Dragon's Eye. It is a vast network of caverns that lead deep into the bowels of a dormant volcano. The entrance is barely a day's journey from here. I suggest you continue the search for the missing Heartstone Gem there. I shall mark the location for you on your map.~ [ARUN_75] */
  IF ~~ THEN REPLY #6118 /* ~Very well. To Dragon's Eye, then.~ */ GOTO 75
END

IF ~~ THEN BEGIN 75 // from: 74.0
  SAY #6095 /* ~Take care. The caverns of Dragon's Eye are fraught with many perils. Tread lightly, and be wary of the creatures that dwell within its depths.~ [ARUN_76] */
  IF ~~ THEN REPLY #18109 /* ~Thank you. Farewell.~ */ DO ~SetGlobal("Deye_Quest","GLOBAL",1)
SetGlobal("#ar4000_reveal","GLOBAL",1)
RevealAreaOnMap("ar4000")
AddJournalEntry(5064,QUEST)
SetQuestDone(2052)
~ EXIT
END

IF ~~ THEN BEGIN 76 // from: 71.1
  SAY #6096 /* ~Snake bites, you say? Hmm. Did you see any snakes or creatures that could have caused such marks?~ [ARUN_77] */
  IF ~~ THEN REPLY #6120 /* ~No. Only the bodies of their victims.~ */ GOTO 77
END

IF ~~ THEN BEGIN 77 // from: 76.0
  SAY #6097 /* ~Hmm. Then the creature must have come from outside the temple... interesting. This may be just the clue we needed.~ [ARUN_78] */
  IF ~~ THEN REPLY #988 /* ~What do you mean?~ */ GOTO 78
END

IF ~~ THEN BEGIN 78 // from: 77.0
  SAY #16721 /* ~There is only one place where poisonous reptiles could thrive in these cold, windswept mountains.~ [ARUN_79] */
  IF ~~ THEN REPLY #16715 /* ~And that place is?~ */ GOTO 74
END

IF WEIGHT #7 /* Triggers after states #: 81 87 even though they appear after this state */
~  NumTimesTalkedToGT(0)
Global("Deye_Quest","GLOBAL",1)
~ THEN BEGIN 79 // from:
  SAY #2378 /* ~Please... you must make haste. Time works against us. We must have the Heartstone Gem if we are to discover the source of this evil before the balance is altered irrevocably.~ [ARUN_48] */
  IF ~  Global("Ghereg_Head","GLOBAL",1)
Global("SPRITE_IS_DEADGhereg","GLOBAL",0)
~ THEN REPLY #2512 /* ~I thought you should know... I came across an ogre in the pass outside of town. This ogre, who calls himself Ghereg, complained to me about a sharp pain in his head. Is there something you can do to help him?~ */ GOTO 49
  IF ~~ THEN REPLY #1634 /* ~Tell me again... what must be done?~ */ GOTO 80
  IF ~  NumInPartyLT(2)
~ THEN REPLY #2439 /* ~I will do what I can. Farewell.~ */ EXIT
  IF ~  NumInPartyGT(1)
~ THEN REPLY #2440 /* ~We will do what we can. Farewell.~ */ EXIT
END

IF ~~ THEN BEGIN 80 // from: 79.1
  SAY #6100 /* ~You must journey to the caverns of Dragon's Eye. I have marked the location on your map. Find the Heartstone Gem and any information you can about the identities of the thieves who sacked the temple. When you have the Gem, return here and I will use its powers to divine the source of the evil in the pass.~ [ARUN_81] */
  IF ~~ THEN REPLY #18109 /* ~Thank you. Farewell.~ */ EXIT
END

IF WEIGHT #1 /* Triggers after states #: 87 even though they appear after this state */
~  GlobalGT("SPRITE_IS_DEADYxunomei","GLOBAL",0)
Global("Dying_Arundel","LOCALS",1)
~ THEN BEGIN 81 // from:
  SAY #17671 /* ~[Wounded, dying]At last... I feared I could not hold any longer... th-the last of my life has almost left my body, and... soon I shall be restored to the balance.~ [ARUN_82] */
  IF ~~ THEN REPLY #17672 /* ~Arundel... what happened?~ */ GOTO 82
END

IF ~~ THEN BEGIN 82 // from: 81.0
  SAY #17673 /* ~A man, but not a man... he wore my skin like a cloak, my face like a mask... he came suddenly in the night, and struck me down...~ [ARUN_83] */
  IF ~~ THEN GOTO 83
END

IF ~~ THEN BEGIN 83 // from: 82.0
  SAY #17674 /* ~Nature itself seemed to recoil from him—even with the strength of the Great Oak bolstering me, I was unable to stop him. He touched me once... his hands as blood, and I felt... my life begin to drain away.~ [ARUN_84] */
  IF ~~ THEN REPLY #17675 /* ~Arundel, hold on—we still may be able to help y—~ */ GOTO 84
END

IF ~~ THEN BEGIN 84 // from: 83.0
  SAY #17676 /* ~[Voice strengthens, becomes steadier.]No, only the hope you would return has kept my body alive. You... must take the Heartstone Gem to... the elven fortress of the Severed Hand.~ [ARUN_85] */
  IF ~~ THEN REPLY #17677 /* ~Severed Hand? But why?~ */ GOTO 85
END

IF ~~ THEN BEGIN 85 // from: 84.0
  SAY #17687 /* ~The Severed Hand is the prison of Larrel, one of the last of the elven archmages... he is the only one left who can use the Heartstone Gem... if he still lives...~ [ARUN_86] */
  IF ~~ THEN REPLY #17688 /* ~But the Severed Hand... I've never heard of it—where can I find it?~ */ DO ~SetGlobal("Severed_Hand_Reveal","GLOBAL",1)
SetGlobal("#ar5000_reveal","GLOBAL",1)
RevealAreaOnMap("ar5000")
AddJournalEntry(17689,QUEST)
~ GOTO 86
END

IF ~~ THEN BEGIN 86 // from: 85.0
  SAY #17690 /* ~It is to the south—nature will guide you... [a little quieter, a little weaker]enough of my power remains that I may do that. Now... I must go. [One final burst of strength, enough to keep his voice steady, but not commanding]Serve the balance. Protect Kuldahar from this evil.~ [ARUN_87] */
  IF ~  Alignment(LastTalkedToBy,MASK_EVIL)
~ THEN REPLY #17691 /* ~I serve *no one*, old man, and Kuldahar can burn—but not as long as I'm trapped here.~ */ EXIT
  IF ~  !Alignment(LastTalkedToBy,MASK_EVIL)
~ THEN REPLY #17692 /* ~Farewell, Arundel. We will see you avenged.~ */ EXIT
END

IF WEIGHT #0 ~  GlobalGT("SPRITE_IS_DEADYxunomei","GLOBAL",0)
Global("Dying_Arundel","LOCALS",0)
~ THEN BEGIN 87 // from:
  SAY #16167 /* ~Thank Silvanus you have returned! Evil is afoot in Kuldahar. Strange orcs prowl through town, killing our townspeople!~ [FAB_01] */
  IF ~~ THEN GOTO 88
END

IF ~~ THEN BEGIN 88 // from: 87.0
  SAY #16168 /* ~I must ask you... have you found the source of evil in Dragon's Eye?~ [FAB_02] */
  IF ~~ THEN REPLY #16169 /* ~Perhaps. A strange "woman" named Yxunomei was raising an army of trolls, lizard men, yuan-ti, and undead. I defeated her and many of her minions.~ */ DO ~SetGlobal("Arundel_Belhifet","GLOBAL",1)
SetGlobal("Big_Scary_Global","GLOBAL",1)
~ GOTO 89
END

IF ~~ THEN BEGIN 89 // from: 88.0
  SAY #16171 /* ~Excellent. Thank you for destroying my ancient enemy. I couldn't have planned this better myself.~ [FAB_03] */
  IF ~~ THEN REPLY #16172 /* ~Wh... what? What do you mean?~ */ GOTO 90
  IF ~  Class(LastTalkedToBy,PALADIN_ALL)
!Kit(LastTalkedToBy,Blackguard)
~ THEN REPLY #16173 /* ~I can discern your aura, evil one. You are not Arundel. Who are you?~ */ GOTO 94
  IF ~~ THEN REPLY #16174 /* ~"Ancient enemy"? What are you talking about?~ */ GOTO 94
END

IF ~~ THEN BEGIN 90 // from: 89.0
  SAY #16175 /* ~You have been unwitting pawns in the grand scheme of things. You have saved this town from immediate destruction, but it is all for naught.~ [FAB_04] */
  IF ~~ THEN GOTO 91
END

IF ~~ THEN BEGIN 91 // from: 90.0
  SAY #16176 /* ~In a few months, Kuldahar will be frozen solid. There's nothing you can do about it.~ [FAB_05] */
  IF ~~ THEN REPLY #1428 /* ~Who are you?~ */ GOTO 94
END

IF ~~ THEN BEGIN 92 // from: 95.0
  SAY #16184 /* ~Who am I? I am but a simple priest, spreading the gospel of suffering to the masses.~ [FAB_06] */
  IF ~~ THEN GOTO 93
END

IF ~~ THEN BEGIN 93 // from: 92.0
  SAY #16185 /* ~Soon, you will all know the litany of our faith. I'd start praying now, if I were you. Farewell.~ [FAB_07] */
  IF ~~ THEN DO ~StartCutSceneMode()
Enemy()
StartCutScene("kuBelBye")
AddJournalEntry(15471,QUEST)
SetQuestDone(5064)
SetQuestDone(4347)
SetQuestDone(4351)
SetQuestDone(4353)
SetQuestDone(4358)
SetQuestDone(4359)
SetQuestDone(4361)
~ EXIT
END

IF ~~ THEN BEGIN 94 // from: 89.1 89.2 91.0
  SAY #16186 /* ~I am sure Yxunomei must have explained it to you. She and I have been foes for centuries. Thanks to you, the vendetta has ended.~ [FAB_08] */
  IF ~~ THEN GOTO 95
END

IF ~~ THEN BEGIN 95 // from: 94.0
  SAY #16187 /* ~Arundel is bleeding out his life above us. Now I can begin to build my forces in this world without fear.~ [FAB_09] */
  IF ~~ THEN REPLY #16188 /* ~No, really... who are you?~ */ GOTO 92
END
