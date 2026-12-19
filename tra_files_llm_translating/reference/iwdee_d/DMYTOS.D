// creator  : /tmp/.mount_NearInhFdnjM/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Icewind Dale Enhanced Edition
// resource : DMYTOS.DLG
// source   : data/DLGFILE.bif
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~DMYTOS~

IF ~  NumberOfTimesTalkedTo(0)
Global("M_Done","GLOBAL",0)
~ THEN BEGIN 0 // from:
  SAY #2547 /* ~Greetings. I am Bone Dancer Mytos. I must commend you on your efforts to enter here. Your perseverance is remarkable, to say the least. Now tell me, why are you here?~ */
  IF ~~ THEN REPLY #2548 /* ~I would like to ask you some questions.~ */ GOTO 2
  IF ~~ THEN REPLY #2549 /* ~I seek the evil that plagues Kuldahar. Would that be you?~ */ GOTO 14
  IF ~~ THEN REPLY #2550 /* ~I have nothing to say to you at this time. Farewell.~ */ GOTO 24
END

IF ~  NumTimesTalkedToGT(0)
Global("M_Done","GLOBAL",0)
~ THEN BEGIN 1 // from:
  SAY #2551 /* ~Once again you stand before me. Why?~ */
  IF ~~ THEN REPLY #1420 /* ~I would like to ask you some questions.~ */ GOTO 2
  IF ~~ THEN REPLY #1598 /* ~I seek the evil that plagues Kuldahar.~ */ GOTO 14
  IF ~~ THEN REPLY #2550 /* ~I have nothing to say to you at this time. Farewell.~ */ GOTO 24
END

IF ~~ THEN BEGIN 2 // from: 0.0 1.0 3.4 4.5 5.1 6.1 9.0 11.1 12.0 13.0
  SAY #2555 /* ~What questions?~ */
  IF ~~ THEN REPLY #2556 /* ~Who are you again?~ */ GOTO 3
  IF ~~ THEN REPLY #2557 /* ~Can you tell me about this place?~ */ GOTO 13
  IF ~~ THEN REPLY #1623 /* ~I seek the evil that plagues Kuldahar. Would that be you?~ */ GOTO 14
  IF ~~ THEN REPLY #607 /* ~Never mind. Farewell.~ */ GOTO 24
END

IF ~~ THEN BEGIN 3 // from: 2.0
  SAY #2560 /* ~I am Bone Dancer Mytos, priest of Myrkul.~ */
  IF ~~ THEN REPLY #2561 /* ~What is a bone dancer?~ */ GOTO 4
  IF ~  Class(LastTalkedToBy,CLERIC_ALL)
~ THEN REPLY #2562 /* ~You are a priest of Myrkul, the god of death?~ */ GOTO 12
  IF ~  Class(LastTalkedToBy,PALADIN_ALL)
!Kit(LastTalkedToBy,Blackguard)
~ THEN REPLY #2562 /* ~You are a priest of Myrkul, the god of death?~ */ GOTO 12
  IF ~~ THEN REPLY #2564 /* ~I am not familiar with Myrkul. Can you tell me of him?~ */ GOTO 11
  IF ~~ THEN REPLY #2565 /* ~Let me ask you something else.~ */ GOTO 2
  IF ~~ THEN REPLY #2566 /* ~I must leave now. Farewell.~ */ GOTO 24
END

IF ~~ THEN BEGIN 4 // from: 3.0
  SAY #2567 /* ~A Bone Dancer is a servant of Myrkul. It is our duty to raise guardian dead to protect places of importance to the faith. It is I who raised the guardians of this tomb.~ */
  IF ~  Class(LastTalkedToBy,CLERIC_ALL)
Alignment(LastTalkedToBy,MASK_GOOD)
~ THEN REPLY #2568 /* ~So you are responsible for these vile creatures?~ */ GOTO 5
  IF ~  Class(LastTalkedToBy,PALADIN_ALL)
!Kit(LastTalkedToBy,Blackguard)
~ THEN REPLY #2568 /* ~So you are responsible for these vile creatures?~ */ GOTO 5
  IF ~  Class(LastTalkedToBy,DRUID_ALL)
!Class(LastTalkedToBy,SHAMAN)
~ THEN REPLY #2568 /* ~So you are responsible for these vile creatures?~ */ GOTO 5
  IF ~  Class(LastTalkedToBy,CLERIC_ALL)
Alignment(LastTalkedToBy,MASK_EVIL)
~ THEN REPLY #2571 /* ~You have performed your duties adequately, Mytos. My... compliments to you.~ */ GOTO 26
  IF ~~ THEN REPLY #2564 /* ~I am not familiar with Myrkul. Can you tell me of him?~ */ GOTO 11
  IF ~~ THEN REPLY #1447 /* ~Let me ask you something else.~ */ GOTO 2
  IF ~~ THEN REPLY #2566 /* ~I must leave now. Farewell.~ */ GOTO 24
END

IF ~~ THEN BEGIN 5 // from: 4.0 4.1 4.2
  SAY #2576 /* ~Vile? I would hardly call them that. These guardians have been here for centuries and have harmed no one. If you had not entered here, they would not have attempted to harm you.~ */
  IF ~~ THEN REPLY #2577 /* ~Undead are vile regardless of their actions. They are the product of the dark art of necromancy.~ */ GOTO 6
  IF ~~ THEN REPLY #2578 /* ~This is not a subject I care to debate. Let me ask you something else.~ */ GOTO 2
  IF ~~ THEN REPLY #2566 /* ~I must leave now. Farewell.~ */ GOTO 24
END

IF ~~ THEN BEGIN 6 // from: 5.0
  SAY #2580 /* ~I see... Let me ask you this. Is it not true that healing, the raising of the dead, and resurrection are necromantic as well?~ */
  IF ~~ THEN REPLY #2581 /* ~The healing arts are indeed necromantic in nature. However, necromancy crosses the line of decency and corrupts the art. It is vile, as are its creations.~ */ GOTO 7
  IF ~~ THEN REPLY #2578 /* ~This is not a subject I care to debate. Let me ask you something else.~ */ GOTO 2
  IF ~~ THEN REPLY #2566 /* ~I must leave now. Farewell.~ */ GOTO 24
END

IF ~~ THEN BEGIN 7 // from: 6.0
  SAY #2584 /* ~Being undead myself, I can't help but find your opinion to be close-minded, prejudicial, and personally insulting.~ */
  IF ~~ THEN REPLY #2585 /* ~Well... I find you to be personally insulting.~ */ GOTO 8
  IF ~  Global("CDMytosDiplomacy","MYAREA",0)
~ THEN REPLY #2586 /* ~I meant nothing personal. I was simply expressing my opinion.~ */ DO ~SetGlobal("CDMytosDiplomacy","MYAREA",1)
AddXP2DA("Level_3_Easy")
DisplayStringNoNameDlg(Myself,7923)
~ GOTO 9
  IF ~  Global("CDMytosDiplomacy","MYAREA",0)
Class(LastTalkedToBy,CLERIC_ALL)
~ THEN REPLY #2587 /* ~As a priest, I can afford no other view. I meant nothing personal.~ */ DO ~SetGlobal("CDMytosDiplomacy","MYAREA",1)
AddXP2DA("Level_3_Easy")
DisplayStringNoNameDlg(Myself,7923)
~ GOTO 10
  IF ~  Global("CDMytosDiplomacy","MYAREA",0)
Class(LastTalkedToBy,DRUID_ALL)
!Class(LastTalkedToBy,SHAMAN)
~ THEN REPLY #2588 /* ~As a druid, I can afford no other view. I meant nothing personal.~ */ DO ~SetGlobal("CDMytosDiplomacy","MYAREA",1)
AddXP2DA("Level_3_Easy")
DisplayStringNoNameDlg(Myself,7923)
~ GOTO 10
  IF ~  !Kit(LastTalkedToBy,Blackguard)
Global("CDMytosDiplomacy","MYAREA",0)
Class(LastTalkedToBy,PALADIN_ALL)
~ THEN REPLY #2589 /* ~As a paladin, I can afford no other view. I meant nothing personal.~ */ DO ~SetGlobal("CDMytosDiplomacy","MYAREA",1)
AddXP2DA("Level_3_Easy")
DisplayStringNoNameDlg(Myself,7923)
~ GOTO 10
  IF ~  !Global("CDMytosDiplomacy","MYAREA",0)
~ THEN REPLY #2586 /* ~I meant nothing personal. I was simply expressing my opinion.~ */ GOTO 9
  IF ~  Class(LastTalkedToBy,CLERIC_ALL)
!Global("CDMytosDiplomacy","MYAREA",0)
~ THEN REPLY #2587 /* ~As a priest, I can afford no other view. I meant nothing personal.~ */ GOTO 10
  IF ~  !Global("CDMytosDiplomacy","MYAREA",0)
Class(LastTalkedToBy,DRUID_ALL)
!Class(LastTalkedToBy,SHAMAN)
~ THEN REPLY #2588 /* ~As a druid, I can afford no other view. I meant nothing personal.~ */ GOTO 10
  IF ~  Class(LastTalkedToBy,PALADIN_ALL)
!Kit(LastTalkedToBy,Blackguard)
!Global("CDMytosDiplomacy","MYAREA",0)
~ THEN REPLY #2589 /* ~As a paladin, I can afford no other view. I meant nothing personal.~ */ GOTO 10
END

IF ~~ THEN BEGIN 8 // from: 7.0 26.0
  SAY #2590 /* ~How dare you! Guardians. Slay this fool!~ */
  IF ~~ THEN REPLY #2591 /* ~So be it!~ */ DO ~Enemy()
SetGlobal("M_Done","GLOBAL",1)
~ EXIT
END

IF ~~ THEN BEGIN 9 // from: 7.1 7.5 26.1
  SAY #2592 /* ~Very well, I will take no offense to your words. Shall we continue our conversation?~ */
  IF ~~ THEN REPLY #2593 /* ~Yes. I have more questions.~ */ GOTO 2
  IF ~~ THEN REPLY #2594 /* ~No. I think I should be leaving. Farewell.~ */ GOTO 24
END

IF ~~ THEN BEGIN 10 // from: 7.2 7.3 7.4 7.6 7.7 7.8
  SAY #34 /* ~Yes... Matters of faith often cause such differences of opinion. I think it would be in our best interest to end this discussion now.~ */
  IF ~~ THEN REPLY #162 /* ~Yes. I think I should be leaving. Farewell.~ */ GOTO 24
END

IF ~~ THEN BEGIN 11 // from: 3.3 4.4
  SAY #2598 /* ~Can it be that you know nothing of the Lord of the Dead? Ah, well. It matters not. All things living know of Him eventually.~ */
  IF ~~ THEN REPLY #2599 /* ~So, Myrkul is a death god?~ */ GOTO 12
  IF ~~ THEN REPLY #2601 /* ~I see. Let me ask you something else.~ */ GOTO 2
  IF ~~ THEN REPLY #2566 /* ~I must leave now. Farewell.~ */ GOTO 24
END

IF ~~ THEN BEGIN 12 // from: 3.1 3.2 11.0
  SAY #2603 /* ~No. He presides over the dead, not death itself. Death is nothing more than a simple transition from the world of the living to the world of the dead. Death is fleeting where Myrkul is eternal.~ */
  IF ~~ THEN REPLY #2601 /* ~I see. Let me ask you something else.~ */ GOTO 2
  IF ~~ THEN REPLY #2566 /* ~I must leave now. Farewell.~ */ GOTO 24
END

IF ~~ THEN BEGIN 13 // from: 2.1
  SAY #2606 /* ~There is nothing I can tell you. You are not of the faith and are therefore not privy to such information.~ */
  IF ~~ THEN REPLY #2607 /* ~Very well. Let me ask you something else then.~ */ GOTO 2
  IF ~~ THEN REPLY #2566 /* ~I must leave now. Farewell.~ */ GOTO 24
END

IF ~~ THEN BEGIN 14 // from: 0.1 1.1 2.2
  SAY #2609 /* ~Kuldahar... Do you refer to the little hamlet under the great tree? No, my concerns lie within these walls, not without. I would suggest you continue your search elsewhere.~ */
  IF ~~ THEN REPLY #34518 /* ~Why should I believe you innocent?~ */ GOTO 15
  IF ~~ THEN REPLY #2611 /* ~If you are not responsible, then who is?~ */ GOTO 22
END

IF ~~ THEN BEGIN 15 // from: 14.0 22.0
  SAY #2612 /* ~Amazing... You come here and slay my guardians, you steal the keys to this tomb, you break the seals upon these doors, and you question my innocence? Upon what authority?~ */
  IF ~~ THEN REPLY #2613 /* ~I come with the authority of Kuldahar to seek out the source of the evil that has fallen upon this land.~ */ GOTO 16
  IF ~~ THEN REPLY #2614 /* ~It matters not. I need to investigate this tomb. Will you allow it?~ */ GOTO 20
END

IF ~~ THEN BEGIN 16 // from: 15.0
  SAY #2615 /* ~Ah, I see... And who in Kuldahar holds the deeds to this vale or this tomb? By what right do they send you here with *authority* to kill, loot, and destroy?~ */
  IF ~~ THEN REPLY #2616 /* ~It is the right of any people to take action against a perceived threat.~ */ GOTO 17
  IF ~~ THEN REPLY #2617 /* ~It matters not who sent me here. I need to investigate this tomb. Will you allow it?~ */ GOTO 20
END

IF ~~ THEN BEGIN 17 // from: 16.0
  SAY #2618 /* ~Perceived threat? What are you talking about? These guardians have been here for centuries and have harmed no one! Where is your threat?~ */
  IF ~~ THEN REPLY #2620 /* ~I am curious, Mytos. Why does a *tomb* need this much protection? Unless, of course, it is more than it seems?~ */ GOTO 18
  IF ~~ THEN REPLY #2617 /* ~It matters not who sent me here. I need to investigate this tomb. Will you allow it?~ */ GOTO 20
END

IF ~~ THEN BEGIN 18 // from: 17.0
  SAY #2622 /* ~Bah! You speak rubbish now. You are trying to justify your wanton acts by creating threats where they do not exist.~ */
  IF ~~ THEN REPLY #2623 /* ~You are not answering my question. Why does a tomb need this much protection?~ */ GOTO 19
  IF ~~ THEN REPLY #2625 /* ~Then allow me to investigate this tomb fully, Mytos.~ */ GOTO 20
END

IF ~~ THEN BEGIN 19 // from: 18.0
  SAY #2626 /* ~For no other reason than the fact that the protection was available. As one of the faithful, the person interred here had access to Bone Dancers. So he used them. Nothing sinister is going on.~ */
  IF ~~ THEN REPLY #2625 /* ~Then allow me to investigate this tomb fully, Mytos.~ */ GOTO 20
  IF ~~ THEN REPLY #2629 /* ~I don't understand. What is a bone dancer?~ */ GOTO 23
END

IF ~~ THEN BEGIN 20 // from: 15.1 16.1 17.1 18.1 19.0 23.0 24.1
  SAY #2630 /* ~No. It is forbidden. As a matter of fact, I have spent too much time talking with you and neglecting my duty. I must demand that you surrender the keys in your possession and leave here. I will not ask again.~ */
  IF ~~ THEN REPLY #2631 /* ~I have no intention of leaving until I am satisfied there is no threat to Kuldahar within these walls.~ */ GOTO 21
  IF ~~ THEN REPLY #2632 /* ~Mytos, I am trying to be reasonable here. I cannot in good conscience leave until I have investigated this tomb fully. Can we come to some understanding?~ */ DO ~AddXP2DA("Level_3_Easy")
DisplayStringNoNameDlg(Myself,7928)
~ GOTO 25
END

IF ~~ THEN BEGIN 21 // from: 20.0 24.0
  SAY #2633 /* ~Then you leave me no choice. Guardians. Slay this fool!~ */
  IF ~~ THEN REPLY #1582 /* ~So be it!~ */ DO ~Enemy()
SetGlobal("M_Done","GLOBAL",1)
~ EXIT
END

IF ~~ THEN BEGIN 22 // from: 14.1
  SAY #2635 /* ~I have no idea. What happens outside this vale is of no concern to me.~ */
  IF ~~ THEN REPLY #2636 /* ~Why should I believe you innocent of Kuldahar's woes?~ */ GOTO 15
END

IF ~~ THEN BEGIN 23 // from: 19.1
  SAY #2637 /* ~A Bone Dancer, such as myself, is a servant of Myrkul. It is our duty to raise guardian dead to protect places of importance to the faith. It is I who raised the guardians of this tomb.~ */
  IF ~~ THEN REPLY #2638 /* ~I see. I would ask you to allow me to investigate this tomb fully, Mytos.~ */ GOTO 20
END

IF ~~ THEN BEGIN 24 // from: 0.2 1.2 2.3 3.5 4.6 5.2 6.2 9.1 10.0 11.2 12.1 13.1
  SAY #2639 /* ~No. You may not leave here until you have surrendered the keys you have in your possession.~ */
  IF ~~ THEN REPLY #2640 /* ~I cannot do that at this time.~ */ GOTO 21
  IF ~~ THEN REPLY #2641 /* ~First I must investigate this tomb. Will you allow this?~ */ GOTO 20
END

IF ~~ THEN BEGIN 25 // from: 20.1
  SAY #2642 /* ~No, we cannot. You have your duty, and I have mine. This conflict was inevitable... Guardians. To arms!~ */
  IF ~~ THEN REPLY #2643 /* ~So be it.~ */ DO ~Enemy()
SetGlobal("M_Done","GLOBAL",1)
~ EXIT
END

IF ~~ THEN BEGIN 26 // from: 4.3
  SAY #2644 /* ~Adequately? Are you trying to imply that you could have done better? I think not.~ */
  IF ~~ THEN REPLY #2645 /* ~Your creations could not prevent our entry here, Mytos. If they are a reflection of your abilities as a necromancer, then you need more practice in the art.~ */ GOTO 8
  IF ~~ THEN REPLY #2646 /* ~Forgive me. I meant no insult to you, Mytos.~ */ GOTO 9
END
