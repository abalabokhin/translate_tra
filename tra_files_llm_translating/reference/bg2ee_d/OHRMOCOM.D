// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : OHRMOCOM.DLG
// source   : data/Rasaad.bif
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~OHRMOCOM~

IF ~  RandomNum(4,1)
GlobalGT("OHR_PLOT","GLOBAL",5)
AreaCheck("OH4101")
~ THEN BEGIN 0 // from:
  SAY #95151 /* ~The Trust prevails over its enemies!~ */
  IF ~~ THEN EXIT
END

IF ~  RandomNum(4,2)
GlobalGT("OHR_PLOT","GLOBAL",5)
AreaCheck("OH4101")
~ THEN BEGIN 1 // from:
  SAY #95152 /* ~Misguided faith has spelled their defeat.~ */
  IF ~~ THEN EXIT
END

IF ~  RandomNum(4,3)
GlobalGT("OHR_PLOT","GLOBAL",5)
AreaCheck("OH4101")
~ THEN BEGIN 2 // from:
  SAY #95153 /* ~Together we have stood strong. Perhaps there is a truth to be gleaned from this.~ */
  IF ~~ THEN EXIT
END

IF ~  RandomNum(4,4)
GlobalGT("OHR_PLOT","GLOBAL",5)
AreaCheck("OH4101")
~ THEN BEGIN 3 // from:
  SAY #95154 /* ~How long before another attack comes, and then another? We must be vigilant.~ */
  IF ~~ THEN EXIT
END

IF ~  NumberOfTimesTalkedTo(0)
Global("OHR_MOC_SPAWN","OH4101",1)
Global("OHR_TRIALS_DONE","OH4101",0)
IfValidForPartyDialogue("RASAAD")
Global("OHR_RASAAD_TFT","GLOBAL",0)
~ THEN BEGIN 4 // from:
  SAY #79553 /* ~RASAAD! End this madness!~ [OH79553] */
  IF ~~ THEN EXTERN ~RASAADJ~ 531
END

IF ~~ THEN BEGIN 5 // from:
  SAY #79555 /* ~It is I, Rasaad. Lay down your arms—there is still time to salvage this disaster.~ [OH79555] */
  IF ~~ THEN REPLY #79556 /* ~Rasaad, you know this man?~ */ EXTERN ~RASAADJ~ 532
  IF ~~ THEN REPLY #79557 /* ~Lay down my arms? I don't think so. I'd rather have my arms standing upright. Which is an odd thing for arms to do, now that I think of it. It'd make more sense if they were actually called legs.~ */ EXTERN ~RASAADJ~ 534
  IF ~~ THEN REPLY #79558 /* ~I'm afraid you're right out of time, monk!~ */ EXTERN ~RASAADJ~ 534
END

IF ~~ THEN BEGIN 6 // from:
  SAY #79560 /* ~Once, but no longer.~ [OH79560] */
  IF ~~ THEN EXTERN ~RASAADJ~ 533
END

IF ~~ THEN BEGIN 7 // from:
  SAY #79566 /* ~Selûne's servants still number in the thousands. Ultimately, they will come to the Twofold Truth, even as I have.~ [OH79566] */
  IF ~~ THEN EXTERN ~RASAADJ~ 533
END

IF ~~ THEN BEGIN 8 // from:
  SAY #79567 /* ~Just remember, you chose this fight, <PRO_GIRLBOY>.~ [OH79567] */
  IF ~~ THEN DO ~SetGlobal("OHR_SENTRY","OH4101",1)
Enemy()
~ EXIT
END

IF ~~ THEN BEGIN 9 // from:
  SAY #79568 /* ~I know nothing of Alorgoth. I serve Collus Darathon and the Twofold Trust. As for why... It was you who set me on the Twofold path.~ [OH79568] */
  IF ~~ THEN REPLY #79569 /* ~Rasaad believes Darathon and Alorgoth are one and the same.~ */ GOTO 17
  IF ~~ THEN REPLY #79570 /* ~Huh. I did not see that coming.~ */ EXTERN ~RASAADJ~ 536
  IF ~~ THEN REPLY #79571 /* ~You've walked a crooked path yourself, Rasaad. Might be worth listening to what he has to say.~ */ EXTERN ~RASAADJ~ 535
END

IF ~~ THEN BEGIN 10 // from:
  SAY #79573 /* ~Mind your tongue, Rasaad. I may no longer be of the Sun Soul, but I earned my title. You ask me why I turned to the Twofold Truth?~ [OH79573] */
  IF ~~ THEN GOTO 12
END

IF ~~ THEN BEGIN 11 // from:
  SAY #79575 /* ~"Impossible." Why must you always think in such absolute terms? No, don't answer—I'm well aware of why. But I tell you again, you were the one who inspired me to seek the truth.~ [OH79575] */
  IF ~~ THEN GOTO 12
END

IF ~~ THEN BEGIN 12 // from: 10.0 11.0
  SAY #79576 /* ~For years I watched you—the most promising student I ever had—use deception to spare your brother's feelings. Over time, I came to realize that there is more than the blinding light and darkness of the Sun Soul philosophy. This is a world painted in shades of gray. There are times when subtlety, even lies, serve the greater good.~ [OH79576] */
  IF ~~ THEN REPLY #79577 /* ~Don't listen to him, Rasaad. He seeks only to undermine your faith.~ */ DO ~AddJournalEntry(85060,INFO)
~ GOTO 13
  IF ~~ THEN REPLY #79578 /* ~Makes sense to me.~ */ DO ~AddJournalEntry(85060,INFO)
~ EXTERN ~RASAADJ~ 538
  IF ~~ THEN REPLY #79579 /* ~Your world is about to be painted in shades of bloody crimson, monk!~ */ DO ~AddJournalEntry(85060,INFO)
~ EXTERN ~OHRTWOFO~ 0
END

IF ~~ THEN BEGIN 13 // from: 12.0
  SAY #79580 /* ~I would not, and I need not. I know what I saw—if Rasaad denies the truth of my words, he's told the greatest lie to himself.~ [OH79580] */
  IF ~~ THEN REPLY #79581 /* ~If you believe that, you don't know Rasaad.~ */ EXTERN ~RASAADJ~ 537
  IF ~~ THEN REPLY #79582 /* ~He has a point, Rasaad. You turned to deception readily enough when it served your purposes.~ */ EXTERN ~RASAADJ~ 547
  IF ~~ THEN REPLY #79583 /* ~Rasaad couldn't fool a five-year old with candy in his hand, never mind himself.~ */ EXTERN ~RASAADJ~ 537
END

IF ~~ THEN BEGIN 14 // from:
  SAY #79591 /* ~I ask only that you consider the possibility, Rasaad.~ [OH79591] */
  IF ~~ THEN REPLY #79592 /* ~A little consideration goes a long way.~ */ EXTERN ~RASAADJ~ 544
  IF ~~ THEN REPLY #79593 /* ~There are many possibilities worth considering here, my friend.~ */ EXTERN ~RASAADJ~ 541
  IF ~~ THEN REPLY #79594 /* ~The only possibilities meriting consideration here are exactly how you will die, old man.~ */ EXTERN ~OHRTWOFO~ 0
END

IF ~~ THEN BEGIN 15 // from:
  SAY #79599 /* ~What?~ [OH79599] */
  IF ~~ THEN EXTERN ~RASAADJ~ 543
END

IF ~~ THEN BEGIN 16 // from:
  SAY #79605 /* ~Listen to them, Rasaad. There is a better way than you have been taught.~ [OH79605] */
  IF ~~ THEN EXTERN ~OHRTWOFO~ 0
END

IF ~~ THEN BEGIN 17 // from: 9.0
  SAY #79607 /* ~Really? You grasp at straws, Rasaad. Collus is in all ways opposed to the Dark Moon order.~ [OH79607] */
  IF ~~ THEN REPLY #79608 /* ~I fear his grief blinds him to reality.~ */ GOTO 18
  IF ~~ THEN REPLY #79609 /* ~See, the mistake you're making here is that you're trying to talk sense to a man obsessed.~ */ GOTO 18
  IF ~~ THEN REPLY #79610 /* ~There may be more going on here than you know.~ */ GOTO 20
END

IF ~~ THEN BEGIN 18 // from: 17.0 17.1
  SAY #79611 /* ~Perfectly understandable. There can be no greater loss than a family member.~ [OH79611] */
  IF ~~ THEN EXTERN ~RASAADJ~ 545
END

IF ~~ THEN BEGIN 19 // from:
  SAY #79626 /* ~It is the truth, Rasaad. As part of the Trust, you need hide no longer.~ [OH79626] */
  IF ~~ THEN EXTERN ~RASAADJ~ 550
END

IF ~~ THEN BEGIN 20 // from: 17.2
  SAY #79628 /* ~I cannot deny the possibility. What can you tell me that would change my mind?~ [OH79628] */
  IF ~  IfValidForPartyDialogue("VICONIA")
~ THEN REPLY #79629 /* ~I trust Rasaad above all. If he says Alorgoth and Collus are the same man, then they are the same man.~ */ EXTERN ~VICONIJ~ 332
  IF ~  !IfValidForPartyDialogue("VICONIA")
CheckStatGT(Player1,15,CHR)
~ THEN REPLY #79629 /* ~I trust Rasaad above all. If he says Alorgoth and Collus are the same man, then they are the same man.~ */ GOTO 21
  IF ~  !IfValidForPartyDialogue("VICONIA")
CheckStatLT(Player1,16,CHR)
~ THEN REPLY #79629 /* ~I trust Rasaad above all. If he says Alorgoth and Collus are the same man, then they are the same man.~ */ GOTO 22
  IF ~~ THEN REPLY #79630 /* ~Nothing. But I'm glad you're open to the possibility.~ */ EXTERN ~OHRTWOFO~ 0
  IF ~~ THEN REPLY #79631 /* ~He's playing for time. Don't be deceived.~ */ GOTO 23
END

IF ~~ THEN BEGIN 21 // from: 20.1
  SAY #79632 /* ~I have never known Rasaad to take action without good reason. Perhaps there is something to what you say.~ [OH79632] */
  IF ~~ THEN EXTERN ~OHRTWOFO~ 0
END

IF ~~ THEN BEGIN 22 // from: 20.2
  SAY #79633 /* ~I have never known Rasaad to take action without good reason. But the loss of his brother has made him a different man than the one I knew.~ [OH79633] */
  IF ~~ THEN EXTERN ~OHRTWOFO~ 0
END

IF ~~ THEN BEGIN 23 // from: 20.4
  SAY #79634 /* ~Your friend is wise, Rasaad.~ [OH79634] */
  IF ~~ THEN EXTERN ~OHRTWOFO~ 0
END

IF ~  Global("OHR_TRIALS_DONE","OH4101",1)
Global("OHR_RASAAD_TFT","GLOBAL",0)
~ THEN BEGIN 24 // from:
  SAY #79635 /* ~Worthy aspirants! You have passed the tests and earned your place in the Twofold Trust.~ [OH79635] */
  IF ~~ THEN REPLY #79636 /* ~Where is Collus Darathon? We were told he'd be here.~ */ GOTO 27
  IF ~~ THEN REPLY #79637 /* ~Awesome. Do we get a medal?~ */ EXTERN ~RASAADJ~ 551
  IF ~~ THEN REPLY #79638 /* ~I am pretty awesome. Really, far too awesome to waste my time with you lot.~ */ EXTERN ~RASAADJ~ 551
  IF ~~ THEN REPLY #79639 /* ~It better prove worth the effort, monk.~ */ EXTERN ~RASAADJ~ 551
END

IF ~~ THEN BEGIN 25 // from: 28.0
  SAY #79644 /* ~It is good to see you again, Rasaad.~ [OH79644] */
  IF ~~ THEN REPLY #79645 /* ~Rasaad, you know this man?~ */ EXTERN ~RASAADJ~ 552
  IF ~~ THEN REPLY #79646 /* ~Who are you?~ */ GOTO 29
END

IF ~~ THEN BEGIN 26 // from: 29.0
  SAY #79651 /* ~Once, but no longer.~ [OH79651] */
  IF ~~ THEN REPLY #79652 /* ~Obviously.~ */ EXTERN ~RASAADJ~ 553
END

IF ~~ THEN BEGIN 27 // from: 24.0
  SAY #79654 /* ~Collus was called away on urgent business. He promises to return soon.~ [OH79654] */
  IF ~~ THEN EXTERN ~RASAADJ~ 551
END

IF ~~ THEN BEGIN 28 // from:
  SAY #79655 /* ~Don't be alarmed. Rasaad and I are old friends.~ [OH79655] */
  IF ~~ THEN GOTO 25
END

IF ~~ THEN BEGIN 29 // from: 25.1
  SAY #79656 /* ~Once, I was the Sun Soul order's Master of Combat.~ [OH79656] */
  IF ~~ THEN GOTO 26
END

IF ~~ THEN BEGIN 30 // from:
  SAY #79566 /* ~Selûne's servants still number in the thousands. Ultimately, they will come to the Twofold Truth, even as I have.~ [OH79566] */
  IF ~~ THEN EXTERN ~RASAADJ~ 553
END

IF ~~ THEN BEGIN 31 // from: 35.2
  SAY #79657 /* ~The Trust could use someone like you. It's unfortunate you don't see the value in it that it sees in you. Just remember, you chose this fight.~ [OH79657] */
  IF ~~ THEN DO ~SetGlobal("OHR_SENTRY","OH4101",1)
Enemy()
~ EXIT
END

IF ~~ THEN BEGIN 32 // from:
  SAY #79658 /* ~Alorgoth? You misunderstand the Trust, Rasaad. I serve Collus Darathon. As for why... It was you who set me on this path.~ [OH79658] */
  IF ~~ THEN REPLY #79569 /* ~Rasaad believes Darathon and Alorgoth are one and the same.~ */ GOTO 40
  IF ~~ THEN REPLY #79570 /* ~Huh. I did not see that coming.~ */ EXTERN ~RASAADJ~ 556
  IF ~~ THEN REPLY #79571 /* ~You've walked a crooked path yourself, Rasaad. Might be worth listening to what he has to say.~ */ EXTERN ~RASAADJ~ 555
END

IF ~~ THEN BEGIN 33 // from:
  SAY #79573 /* ~Mind your tongue, Rasaad. I may no longer be of the Sun Soul, but I earned my title. You ask me why I turned to the Twofold Truth?~ [OH79573] */
  IF ~~ THEN GOTO 35
END

IF ~~ THEN BEGIN 34 // from:
  SAY #79575 /* ~"Impossible." Why must you always think in such absolute terms? No, don't answer—I'm well aware of why. But I tell you again, you were the one who inspired me to seek the truth.~ [OH79575] */
  IF ~~ THEN GOTO 35
END

IF ~~ THEN BEGIN 35 // from: 33.0 34.0
  SAY #79576 /* ~For years I watched you—the most promising student I ever had—use deception to spare your brother's feelings. Over time, I came to realize that there is more than the blinding light and darkness of the Sun Soul philosophy. This is a world painted in shades of gray. There are times when subtlety, even lies, serve the greater good.~ [OH79576] */
  IF ~~ THEN REPLY #79577 /* ~Don't listen to him, Rasaad. He seeks only to undermine your faith.~ */ DO ~AddJournalEntry(85061,INFO)
~ GOTO 36
  IF ~~ THEN REPLY #79578 /* ~Makes sense to me.~ */ DO ~AddJournalEntry(85061,INFO)
~ EXTERN ~RASAADJ~ 558
  IF ~~ THEN REPLY #79579 /* ~Your world is about to be painted in shades of bloody crimson, monk!~ */ DO ~AddJournalEntry(85061,INFO)
~ GOTO 31
END

IF ~~ THEN BEGIN 36 // from: 35.0
  SAY #79580 /* ~I would not, and I need not. I know what I saw—if Rasaad denies the truth of my words, he's told the greatest lie to himself.~ [OH79580] */
  IF ~~ THEN REPLY #79581 /* ~If you believe that, you don't know Rasaad.~ */ EXTERN ~RASAADJ~ 557
  IF ~~ THEN REPLY #79582 /* ~He has a point, Rasaad. You turned to deception readily enough when it served your purposes.~ */ EXTERN ~RASAADJ~ 567
  IF ~~ THEN REPLY #79583 /* ~Rasaad couldn't fool a five-year old with candy in his hand, never mind himself.~ */ EXTERN ~RASAADJ~ 557
END

IF ~~ THEN BEGIN 37 // from:
  SAY #79591 /* ~I ask only that you consider the possibility, Rasaad.~ [OH79591] */
  IF ~~ THEN REPLY #79592 /* ~A little consideration goes a long way.~ */ EXTERN ~RASAADJ~ 564
  IF ~~ THEN REPLY #79593 /* ~There are many possibilities worth considering here, my friend.~ */ EXTERN ~RASAADJ~ 561
  IF ~~ THEN REPLY #79594 /* ~The only possibilities meriting consideration here are exactly how you will die, old man.~ */ EXTERN ~OHRTWOFO~ 0
END

IF ~~ THEN BEGIN 38 // from:
  SAY #79599 /* ~What?~ [OH79599] */
  IF ~~ THEN EXTERN ~RASAADJ~ 563
END

IF ~~ THEN BEGIN 39 // from:
  SAY #79605 /* ~Listen to them, Rasaad. There is a better way than you have been taught.~ [OH79605] */
  IF ~~ THEN EXTERN ~OHRTWOFO~ 0
END

IF ~~ THEN BEGIN 40 // from: 32.0
  SAY #79607 /* ~Really? You grasp at straws, Rasaad. Collus is in all ways opposed to the Dark Moon order.~ [OH79607] */
  IF ~~ THEN REPLY #79608 /* ~I fear his grief blinds him to reality.~ */ GOTO 41
  IF ~~ THEN REPLY #79609 /* ~See, the mistake you're making here is that you're trying to talk sense to a man obsessed.~ */ GOTO 41
  IF ~~ THEN REPLY #79610 /* ~There may be more going on here than you know.~ */ GOTO 43
END

IF ~~ THEN BEGIN 41 // from: 40.0 40.1
  SAY #79611 /* ~Perfectly understandable. There can be no greater loss than a family member.~ [OH79611] */
  IF ~~ THEN EXTERN ~RASAADJ~ 565
END

IF ~~ THEN BEGIN 42 // from:
  SAY #79626 /* ~It is the truth, Rasaad. As part of the Trust, you need hide no longer.~ [OH79626] */
  IF ~~ THEN EXTERN ~RASAADJ~ 570
END

IF ~~ THEN BEGIN 43 // from: 40.2
  SAY #79628 /* ~I cannot deny the possibility. What can you tell me that would change my mind?~ [OH79628] */
  IF ~  CheckStatGT(Player1,15,CHR)
~ THEN REPLY #79629 /* ~I trust Rasaad above all. If he says Alorgoth and Collus are the same man, then they are the same man.~ */ GOTO 44
  IF ~  CheckStatLT(Player1,16,CHR)
~ THEN REPLY #79629 /* ~I trust Rasaad above all. If he says Alorgoth and Collus are the same man, then they are the same man.~ */ GOTO 45
  IF ~~ THEN REPLY #79630 /* ~Nothing. But I'm glad you're open to the possibility.~ */ EXTERN ~OHRTWOFO~ 0
  IF ~~ THEN REPLY #79631 /* ~He's playing for time. Don't be deceived.~ */ GOTO 46
END

IF ~~ THEN BEGIN 44 // from: 43.0
  SAY #79632 /* ~I have never known Rasaad to take action without good reason. Perhaps there is something to what you say.~ [OH79632] */
  IF ~~ THEN EXTERN ~OHRTWOFO~ 0
END

IF ~~ THEN BEGIN 45 // from: 43.1
  SAY #79633 /* ~I have never known Rasaad to take action without good reason. But the loss of his brother has made him a different man than the one I knew.~ [OH79633] */
  IF ~~ THEN EXTERN ~OHRTWOFO~ 0
END

IF ~~ THEN BEGIN 46 // from: 43.3
  SAY #79634 /* ~Your friend is wise, Rasaad.~ [OH79634] */
  IF ~~ THEN EXTERN ~OHRTWOFO~ 0
END

IF ~~ THEN BEGIN 47 // from:
  SAY #79660 /* ~How many men have the Sharrans mustered together?~ [OH79660] */
  IF ~~ THEN EXTERN ~OHRTWOFO~ 1
  IF ~  IfValidForPartyDialogue("VICONIA")
~ THEN EXTERN ~VICONIJ~ 340
END

IF ~~ THEN BEGIN 48 // from:
  SAY #79666 /* ~Four strike forces—one to block each possible escape route.~ [OH79666] */
  IF ~~ THEN EXTERN ~RASAADJ~ 571
END

IF ~~ THEN BEGIN 49 // from:
  SAY #79668 /* ~We're not yet prepared. Damn it, how did the Sharrans find the temple so quickly? It should have taken them weeks to be able to gather enough men to strike at us!~ [OH79668] */
  IF ~~ THEN EXTERN ~RASAADJ~ 572
END

IF ~~ THEN BEGIN 50 // from:
  SAY #79706 /* ~Your friend has the truth of the matter, Rasaad. I am old... weak. There is no one here better suited to lead the Trust against the Dark Moon.~ [OH79706] */
  IF ~~ THEN EXTERN ~RASAADJ~ 584
END

IF ~~ THEN BEGIN 51 // from: 55.1 57.0 59.0
  SAY #79714 /* ~HEAR MY WORDS, YOU WHO SOUGHT THE TWOFOLD TRUTH! In moments, we shall face the servants of Shar. Prepare yourselves!~ [OH79714] */
  IF ~~ THEN DO ~ClearAllActions()
ActionOverride("OHRBSM",DestroySelf())
ActionOverride("OHRBMM",DestroySelf())
ActionOverride("OHRPHM",DestroySelf())
ActionOverride("OHRROPM1",DestroySelf())
ActionOverride("OHRROPML",DestroySelf())
ActionOverride("OHRROPM2",DestroySelf())
ActionOverride("OHRROPM3",DestroySelf())
ActionOverride("OHRROPM4",DestroySelf())
ActionOverride("OHRROPM5",DestroySelf())
SetGlobal("OHR_TEMPLE_HOSTILE","GLOBAL",0)
SetGlobal("OHR_RASAAD_TFT","GLOBAL",2)
SetGlobalTimer("OHR_TFT_EXIT","oh4101",6)
TriggerActivation("oh4101ex",TRUE)
TriggerActivation("Tranoh4100",FALSE)
ActionOverride(Player1,MakeUnselectable(3600))
ActionOverride(Player2,MakeUnselectable(3600))
ActionOverride(Player3,MakeUnselectable(3600))
ActionOverride(Player4,MakeUnselectable(3600))
ActionOverride(Player5,MakeUnselectable(3600))
ActionOverride(Player6,MakeUnselectable(3600))
SetCutSceneLite(TRUE)
MoveViewPoint([1285.1325],VERY_FAST)
~ EXIT
END

IF ~~ THEN BEGIN 52 // from:
  SAY #79717 /* ~Rasaad tells it true. By dawn, the Dark Moon will know the Truth of the Twofold goddess!~ [OH79717] */
  IF ~~ THEN DO ~ClearAllActions()
ActionOverride("OHRBSM",DestroySelf())
ActionOverride("OHRBMM",DestroySelf())
ActionOverride("OHRPHM",DestroySelf())
ActionOverride("OHRROPM1",DestroySelf())
ActionOverride("OHRROPML",DestroySelf())
ActionOverride("OHRROPM2",DestroySelf())
ActionOverride("OHRROPM3",DestroySelf())
ActionOverride("OHRROPM4",DestroySelf())
ActionOverride("OHRROPM5",DestroySelf())
SetGlobal("OHR_TEMPLE_HOSTILE","GLOBAL",0)
SetGlobal("OHR_RASAAD_TFT","GLOBAL",1)
SetGlobalTimer("OHR_TFT_EXIT","oh4101",6)
TriggerActivation("oh4101ex",TRUE)
TriggerActivation("Tranoh4100",FALSE)
AddJournalEntry(85064,INFO)
AddJournalEntry(85067,QUEST)
ActionOverride(Player1,MakeUnselectable(3600))
ActionOverride(Player2,MakeUnselectable(3600))
ActionOverride(Player3,MakeUnselectable(3600))
ActionOverride(Player4,MakeUnselectable(3600))
ActionOverride(Player5,MakeUnselectable(3600))
ActionOverride(Player6,MakeUnselectable(3600))
SetCutSceneLite(TRUE)
MoveViewPoint([1285.1325],VERY_FAST)
~ EXIT
END

IF ~~ THEN BEGIN 53 // from:
  SAY #79719 /* ~How many men have the Sharrans mustered together?~ [OH79719] */
  IF ~~ THEN EXTERN ~OHRTWOFO~ 4
  IF ~  IfValidForPartyDialogue("VICONIA")
~ THEN EXTERN ~VICONIJ~ 346
END

IF ~~ THEN BEGIN 54 // from:
  SAY #79724 /* ~Four strike forces—one to block each possible escape route.~ [OH79724] */
  IF ~~ THEN GOTO 55
  IF ~  IfValidForPartyDialogue("VICONIA")
~ THEN EXTERN ~VICONIJ~ 347
END

IF ~~ THEN BEGIN 55 // from: 54.0
  SAY #79725 /* ~We're not yet prepared. Damn it, how did the Sharrans find the temple so quickly? It should have taken them weeks to be able to gather enough men to strike at us!~ [OH79725] */
  IF ~~ THEN REPLY #79726 /* ~How they did it is of no consequence. All that matters is how we respond.~ */ GOTO 56
  IF ~~ THEN REPLY #79727 /* ~I smell a mystery. Unfortunately, I also smell an imminent slaughter, so I'll just be going now.~ */ DO ~AddJournalEntry(85063,INFO)
AddJournalEntry(85068,QUEST)
~ GOTO 51
  IF ~~ THEN REPLY #79728 /* ~You've been betrayed, monk. It's the only way the Dark Moon could have organized this assault so quickly.~ */ GOTO 60
END

IF ~~ THEN BEGIN 56 // from: 55.0 60.1
  SAY #79729 /* ~Will you stand with us against the Dark Moon, then?~ [OH79729] */
  IF ~  IfValidForPartyDialogue("VICONIA")
~ THEN REPLY #79730 /* ~I will.~ */ EXTERN ~VICONIJ~ 348
  IF ~  !IfValidForPartyDialogue("VICONIA")
~ THEN REPLY #79730 /* ~I will.~ */ GOTO 59
  IF ~  IfValidForPartyDialogue("VICONIA")
~ THEN REPLY #79731 /* ~Uh, no. No, I will not. I will stand nearby and watch you fight them, though.~ */ EXTERN ~VICONIJ~ 349
  IF ~  !IfValidForPartyDialogue("VICONIA")
CheckStatGT(Player1,13,CHR)
CheckStatGT(Player1,13,STR)
~ THEN REPLY #79731 /* ~Uh, no. No, I will not. I will stand nearby and watch you fight them, though.~ */ GOTO 57
  IF ~  !IfValidForPartyDialogue("VICONIA")
OR(2)
CheckStatLT(Player1,14,CHR)
CheckStatLT(Player1,14,STR)
~ THEN REPLY #79731 /* ~Uh, no. No, I will not. I will stand nearby and watch you fight them, though.~ */ GOTO 58
  IF ~  IfValidForPartyDialogue("VICONIA")
~ THEN REPLY #79732 /* ~I stand with no one but myself.~ */ EXTERN ~VICONIJ~ 350
  IF ~  !IfValidForPartyDialogue("VICONIA")
CheckStatGT(Player1,13,CHR)
CheckStatGT(Player1,13,STR)
~ THEN REPLY #79732 /* ~I stand with no one but myself.~ */ GOTO 57
  IF ~  !IfValidForPartyDialogue("VICONIA")
OR(2)
CheckStatLT(Player1,14,CHR)
CheckStatLT(Player1,14,STR)
~ THEN REPLY #79732 /* ~I stand with no one but myself.~ */ GOTO 58
END

IF ~~ THEN BEGIN 57 // from: 56.3 56.6 60.2
  SAY #79733 /* ~Count yourself lucky I've better things to worry about right now. If you won't help us, begone from this place!~ [OH79733] */
  IF ~~ THEN DO ~AddJournalEntry(85063,INFO)
AddJournalEntry(85068,QUEST)
~ GOTO 51
END

IF ~~ THEN BEGIN 58 // from: 56.4 56.7 60.3
  SAY #79734 /* ~If you're not with us, you're a liability. Kill them!~ [OH79734] */
  IF ~~ THEN DO ~SetGlobal("OHR_RASAAD_TFT","GLOBAL",3)
SetGlobal("OHR_TEMPLE_HOSTILE","GLOBAL",1)
TriggerActivation("oh4101ex",TRUE)
TriggerActivation("Tranoh4100",FALSE)
AddJournalEntry(85063,INFO)
AddJournalEntry(85069,QUEST)
DestroyItem("MINHP1")
Enemy()
~ EXIT
END

IF ~~ THEN BEGIN 59 // from: 56.1 60.0
  SAY #79735 /* ~Then let us go forth and meet the enemy!~ [OH79735] */
  IF ~~ THEN DO ~AddJournalEntry(85062,INFO)
AddJournalEntry(85066,QUEST)
~ GOTO 51
END

IF ~~ THEN BEGIN 60 // from: 55.2
  SAY #79736 /* ~I'll seek the culprit out after we've repelled the Sharrans.~ [OH79736] */
  IF ~~ THEN REPLY #79737 /* ~We'll show the Sharrans a darkness deeper than any they ever imagined.~ */ GOTO 59
  IF ~~ THEN REPLY #79738 /* ~I think you mean IF you repel them. Well, they clearly find you repellent or they wouldn't be—oh, never mind.~ */ GOTO 56
  IF ~  CheckStatGT(Player1,13,CHR)
CheckStatGT(Player1,13,STR)
~ THEN REPLY #79739 /* ~When you say "we" I assume you're referring to your doomed followers and not to me, correct?~ */ GOTO 57
  IF ~  OR(2)
CheckStatLT(Player1,14,CHR)
CheckStatLT(Player1,14,STR)
~ THEN REPLY #79739 /* ~When you say "we" I assume you're referring to your doomed followers and not to me, correct?~ */ GOTO 58
END

IF ~~ THEN BEGIN 61 // from:
  SAY #80331 /* ~Collus! Why have you turned against us?~ [OH80331] */
  IF ~~ THEN EXTERN ~RASAADJ~ 631
END

IF ~~ THEN BEGIN 62 // from:
  SAY #80370 /* ~Collus? But—how is this possible?~ [OH80370] */
  IF ~~ THEN EXTERN ~RASAADJ~ 639
END

IF ~~ THEN BEGIN 63 // from:
  SAY #80376 /* ~No! No, it cannot be!~ [OH80376] */
  IF ~~ THEN EXTERN ~RASAADJ~ 642
  IF ~  IfValidForPartyDialogue("VICONIA")
~ THEN EXTERN ~VICONIJ~ 334
END

IF ~~ THEN BEGIN 64 // from:
  SAY #80384 /* ~That darkness may take us all this day... but not without a struggle! To me, my Trust!~ [OH80384] */
  IF ~~ THEN REPLY #80385 /* ~Strike now, in the Twofold's name!~ */ EXTERN ~OHRDMH2~ 4
  IF ~~ THEN REPLY #80386 /* ~Strike now, in the name of the goddess of your choosing!~ */ EXTERN ~OHRALOR~ 9
  IF ~~ THEN REPLY #80387 /* ~Strike now, and you will become legend!~ */ DO ~AddJournalEntry(85085,INFO)
AddJournalEntry(85086,QUEST_DONE)
SetGlobal("OHR_PLOT","GLOBAL",5)
UnhideGUI()
EndCutSceneMode()
ActionOverride("OHRALOR",EscapeArea())
~ EXIT
END

IF ~~ THEN BEGIN 65 // from:
  SAY #80871 /* ~Collus? But... how is this possible?~ [OH80871] */
  IF ~~ THEN EXTERN ~OHRCOLLU~ 30
END

IF ~  AreaCheck("OH4100")
Global("OHR_PLOT","GLOBAL",5)
Global("ohr_sharrans_dead","oh4100",1)
~ THEN BEGIN 66 // from:
  SAY #80471 /* ~We are triumphant!~ [OH80471] */
  IF ~~ THEN DO ~SetGlobal("OHR_PLOT","GLOBAL",6)
~ EXIT
  IF ~  IfValidForPartyDialogue("rasaad")
~ THEN DO ~SetGlobal("OHR_PLOT","GLOBAL",6)
~ EXTERN ~RASAADJ~ 655
  IF ~  IfValidForPartyDialogue("VICONIA")
~ THEN DO ~SetGlobal("OHR_PLOT","GLOBAL",6)
~ EXTERN ~VICONIJ~ 362
END

IF ~~ THEN BEGIN 67 // from:
  SAY #80491 /* ~That need not be so, Rasaad.~ [OH80491] */
  IF ~~ THEN REPLY #80492 /* ~Your friend is right.~ */ GOTO 69
  IF ~~ THEN REPLY #80493 /* ~Something to consider another time. I'd be away from this ill-starred place.~ */ DO ~AddJournalEntry(85088,INFO)
~ EXIT
  IF ~~ THEN REPLY #80494 /* ~What have you to offer him, monk?~ */ GOTO 68
END

IF ~~ THEN BEGIN 68 // from: 67.2
  SAY #80495 /* ~A home. Perhaps... a purpose.~ [OH80495] */
  IF ~~ THEN GOTO 69
  IF ~  IfValidForPartyDialogue("VICONIA")
~ THEN EXTERN ~VICONIJ~ 365
END

IF ~~ THEN BEGIN 69 // from: 67.0 68.0
  SAY #80496 /* ~The Twofold Truth has been revealed for the falsehood it is. But clearly the established sects of Shar and Selûne are not offering their followers something they need. How else could the Trust have drawn so many to it in so short a time?~ [OH80496] */
  IF ~~ THEN REPLY #80497 /* ~He's right, Rasaad.~ */ GOTO 70
  IF ~~ THEN REPLY #80498 /* ~What are you suggesting?~ */ GOTO 70
  IF ~~ THEN REPLY #80499 /* ~Forget the Selûnites' leaders. Would she herself turn away those who are true to her in their hearts?~ */ GOTO 72
END

IF ~~ THEN BEGIN 70 // from: 69.0 69.1
  SAY #80500 /* ~Alorgoth built the Trust intending to destroy it. I'll not give him the satisfaction. We will rebuild. A better, stronger Trust will emerge.~ [OH80500] */
  IF ~~ THEN REPLY #80501 /* ~You should consider joining him, Rasaad.~ */ EXTERN ~RASAADJ~ 664
  IF ~~ THEN REPLY #97218 /* ~And who will this new Trust worship? Clearly, the Twofold Goddess is no longer an option.~ */ EXTERN ~RASAADJ~ 662
END

IF ~~ THEN BEGIN 71 // from:
  SAY #97283 /* ~The Selûnite sect of the Sun Soul order will not have us back now. You can be sure of that.~ [OH97283] */
  IF ~~ THEN REPLY #97284 /* ~Forget the Selûnites' leaders. Would she herself turn away those who are true to her in their hearts?~ */ GOTO 72
  IF ~~ THEN REPLY #97285 /* ~No great loss.~ */ EXTERN ~RASAADJ~ 663
END

IF ~~ THEN BEGIN 72 // from: 69.2 71.0
  SAY #97291 /* ~We shall see.~ [OH97291] */
  IF ~~ THEN REPLY #97292 /* ~You must join him, Rasaad.~ */ EXTERN ~RASAADJ~ 664
  IF ~~ THEN REPLY #97293 /* ~What do you think, Rasaad? Is this new Selûnite faction a worthy venture?~ */ EXTERN ~RASAADJ~ 679
  IF ~~ THEN REPLY #97294 /* ~I will watch with interest... from what I hope is a safe distance. Let's be away from this place.~ */ EXTERN ~RASAADJ~ 679
END

IF ~~ THEN BEGIN 73 // from:
  SAY #97295 /* ~You are a true servant of Selûne, Rasaad. You would be most welcome. Please excuse me. I must tend to the wounded.~ [OH97295] */
  IF ~  IfValidForPartyDialogue("VICONIA")
~ THEN REPLY #80513 /* ~Listen to your heart, Rasaad. What does it say?~ */ EXTERN ~VICONIJ~ 368
  IF ~  !IfValidForPartyDialogue("VICONIA")
~ THEN REPLY #80513 /* ~Listen to your heart, Rasaad. What does it say?~ */ EXTERN ~RASAADJ~ 669
  IF ~~ THEN REPLY #80514 /* ~He's right, Rasaad. The restraints of the Selûnites held you back, but your heart has ever been with the goddess.~ */ EXTERN ~RASAADJ~ 669
  IF ~  IfValidForPartyDialogue("VICONIA")
~ THEN REPLY #80515 /* ~I don't say you should join the Trust, Rasaad. I say you should lead it.~ */ EXTERN ~VICONIJ~ 366
  IF ~  !IfValidForPartyDialogue("VICONIA")
~ THEN REPLY #80515 /* ~I don't say you should join the Trust, Rasaad. I say you should lead it.~ */ EXTERN ~RASAADJ~ 674
END

IF ~~ THEN BEGIN 74 // from:
  SAY #80570 /* ~Of course, Rasaad. I have always time for a favorite pupil.~ [OH80570] */
  IF ~~ THEN REPLY #80571 /* ~Tell him, Rasaad. Tell him how things will be from now on.~ */ EXTERN ~RASAADJ~ 689
  IF ~~ THEN REPLY #80572 /* ~It's time for your favorite student to graduate, I think.~ */ GOTO 83
  IF ~~ THEN REPLY #80573 /* ~He's a pupil no longer, Battle Master. The time has come for him to lead.~ */ GOTO 75
END

IF ~~ THEN BEGIN 75 // from: 74.2
  SAY #80574 /* ~I don't like your tone.~ [OH80574] */
  IF ~~ THEN REPLY #80575 /* ~I hope you'll forgive me it. If I appear gruff, it is only because this is a matter of utmost importance.~ */ EXTERN ~RASAADJ~ 689
  IF ~~ THEN REPLY #80576 /* ~What you like is irrelevant. What you do is all that matters. Rasaad should lead the Trust.~ */ GOTO 79
  IF ~~ THEN REPLY #80577 /* ~Then you'll like my actions even less.~ */ GOTO 76
END

IF ~~ THEN BEGIN 76 // from: 75.2
  SAY #80578 /* ~I've fought countless men and women in my time, <PRO_GIRLBOY>. One more will make no difference.~ [OH80578] */
  IF ~~ THEN EXTERN ~RASAADJ~ 687
END

IF ~~ THEN BEGIN 77 // from:
  SAY #80583 /* ~This day has exacted a heavy toll from us all.~ [OH80583] */
  IF ~~ THEN EXTERN ~RASAADJ~ 689
END

IF ~~ THEN BEGIN 78 // from: 83.2
  SAY #80584 /* ~One more death, then!~ [OH80584] */
  IF ~~ THEN DO ~SetGlobal("ohr_watch_rasaad_mocom","oh4100",2)
Enemy()
~ EXIT
END

IF ~~ THEN BEGIN 79 // from: 75.1
  SAY #80585 /* ~Is this true, Rasaad? Would you lead these people you so recently deceived?~ [OH80585] */
  IF ~~ THEN EXTERN ~RASAADJ~ 688
END

IF ~~ THEN BEGIN 80 // from:
  SAY #80590 /* ~You'll not find me so easily brushed aside.~ [OH80590] */
  IF ~~ THEN DO ~ActionOverride(Player1,MakeUnselectable(3600000))
ActionOverride(Player2,MakeUnselectable(3600000))
ActionOverride(Player3,MakeUnselectable(3600000))
ActionOverride(Player4,MakeUnselectable(3600000))
ActionOverride(Player5,MakeUnselectable(3600000))
ActionOverride(Player6,MakeUnselectable(3600000))
ActionOverride("rasaad",MakeUnselectable(0))
Rest()
ReallyForceSpell(Myself,CLERIC_HEAL)
ChangeEnemyAlly(Myself,GOODBUTRED)
SetGlobal("ohr_watch_rasaad_mocom","oh4100",1)
~ EXIT
END

IF ~~ THEN BEGIN 81 // from:
  SAY #80591 /* ~You'll die trying!~ [OH80591] */
  IF ~~ THEN DO ~SetGlobal("ohr_watch_rasaad_mocom","oh4100",2)
Enemy()
~ EXIT
END

IF ~~ THEN BEGIN 82 // from: 83.0
  SAY #80592 /* ~Rasaad? You would lead these people you so recently deceived?~ [OH80592] */
  IF ~~ THEN EXTERN ~RASAADJ~ 688
END

IF ~~ THEN BEGIN 83 // from: 74.1
  SAY #80593 /* ~Speak clearly.~ [OH80593] */
  IF ~~ THEN REPLY #80594 /* ~Very well. You must stand aside. Allow Rasaad to take control of the Trust.~ */ GOTO 82
  IF ~~ THEN REPLY #80595 /* ~I leave the clear speaking to Rasaad.~ */ EXTERN ~RASAADJ~ 689
  IF ~~ THEN REPLY #80596 /* ~I'll let your corpse speak for me, old man.~ */ GOTO 78
END

IF ~~ THEN BEGIN 84 // from:
  SAY #80598 /* ~Would that I could deny the truth of your words, Rasaad. Go on.~ [OH80598] */
  IF ~~ THEN EXTERN ~RASAADJ~ 690
END

IF ~~ THEN BEGIN 85 // from:
  SAY #80600 /* ~You would rule the Trust?~ [OH80600] */
  IF ~~ THEN EXTERN ~RASAADJ~ 691
END

IF ~~ THEN BEGIN 86 // from:
  SAY #80605 /* ~My kneeling days are over. And all your days are ended!~ [OH80605] */
  IF ~~ THEN DO ~SetGlobal("ohr_watch_rasaad_mocom","oh4100",2)
Enemy()
~ EXIT
END

IF ~~ THEN BEGIN 87 // from:
  SAY #80606 /* ~There is only one way to know who is worthy to lead.~ [OH80606] */
  IF ~~ THEN EXTERN ~RASAADJ~ 692
END

IF ~~ THEN BEGIN 88 // from:
  SAY #80611 /* ~Defend yourself, boy!~ [OH80611] */
  IF ~~ THEN DO ~ActionOverride(Player1,MakeUnselectable(3600000))
ActionOverride(Player2,MakeUnselectable(3600000))
ActionOverride(Player3,MakeUnselectable(3600000))
ActionOverride(Player4,MakeUnselectable(3600000))
ActionOverride(Player5,MakeUnselectable(3600000))
ActionOverride(Player6,MakeUnselectable(3600000))
ActionOverride("rasaad",MakeUnselectable(0))
Rest()
ReallyForceSpell(Myself,CLERIC_HEAL)
ChangeEnemyAlly(Myself,GOODBUTRED)
SetGlobal("ohr_watch_rasaad_mocom","oh4100",1)
~ EXIT
END

IF ~  Global("ohr_watch_rasaad_mocom","oh4100",1)
~ THEN BEGIN 89 // from:
  SAY #80627 /* ~Enough, Rasaad! I yield!~ [OH80627] */
  IF ~~ THEN REPLY #80628 /* ~Spare him, Rasaad.~ */ DO ~ClearAllActions()
SetGlobal("ohr_watch_rasaad_mocom","oh4100",0)
ActionOverride(Player1,MakeUnselectable(0))
ActionOverride(Player2,MakeUnselectable(0))
ActionOverride(Player3,MakeUnselectable(0))
ActionOverride(Player4,MakeUnselectable(0))
ActionOverride(Player5,MakeUnselectable(0))
ActionOverride(Player6,MakeUnselectable(0))
~ GOTO 92
  IF ~~ THEN REPLY #80629 /* ~And...?~ */ DO ~ClearAllActions()
SetGlobal("ohr_watch_rasaad_mocom","oh4100",0)
ActionOverride(Player1,MakeUnselectable(0))
ActionOverride(Player2,MakeUnselectable(0))
ActionOverride(Player3,MakeUnselectable(0))
ActionOverride(Player4,MakeUnselectable(0))
ActionOverride(Player5,MakeUnselectable(0))
ActionOverride(Player6,MakeUnselectable(0))
~ GOTO 90
  IF ~~ THEN REPLY #80630 /* ~Do you swear to serve him faithfully as the leader of the Trust?~ */ DO ~ClearAllActions()
SetGlobal("ohr_watch_rasaad_mocom","oh4100",0)
ActionOverride(Player1,MakeUnselectable(0))
ActionOverride(Player2,MakeUnselectable(0))
ActionOverride(Player3,MakeUnselectable(0))
ActionOverride(Player4,MakeUnselectable(0))
ActionOverride(Player5,MakeUnselectable(0))
ActionOverride(Player6,MakeUnselectable(0))
~ GOTO 90
END

IF ~~ THEN BEGIN 90 // from: 89.1 89.2 92.0
  SAY #80631 /* ~You will lead the Trust, Rasaad, and I will be your servant.~ [OH80631] */
  IF ~  IfValidForPartyDialogue("VICONIA")
~ THEN REPLY #80632 /* ~An ideal arrangement, I think.~ */ EXTERN ~VICONIJ~ 370
  IF ~  !IfValidForPartyDialogue("VICONIA")
~ THEN REPLY #80632 /* ~An ideal arrangement, I think.~ */ EXTERN ~RASAADJ~ 700
  IF ~~ THEN REPLY #80633 /* ~Servants are handy things to have. Tell him to get us some food. I'm starving.~ */ GOTO 93
  IF ~  CheckStatGT(Player1,15,CHR)
~ THEN REPLY #80634 /* ~You cannot trust him. He'll turn on you as quickly as he did the Sun Soul.~ */ EXTERN ~RASAADJ~ 696
  IF ~  CheckStatLT(Player1,16,CHR)
~ THEN REPLY #80634 /* ~You cannot trust him. He'll turn on you as quickly as he did the Sun Soul.~ */ EXTERN ~RASAADJ~ 700
END

IF ~~ THEN BEGIN 91 // from:
  SAY #80636 /* ~Your people? You've been here for less than a day, Rasaad. I have led the Trust for months!~ [OH80636] */
  IF ~~ THEN EXTERN ~RASAADJ~ 697
END

IF ~~ THEN BEGIN 92 // from: 89.0
  SAY #80639 /* ~The student has exceeded the master. You are more than worthy to command those who serve the Twofold.~ [OH80639] */
  IF ~~ THEN GOTO 90
END

IF ~~ THEN BEGIN 93 // from: 90.2
  SAY #80640 /* ~You think me some serving wench?~ [OH80640] */
  IF ~~ THEN EXTERN ~RASAADJ~ 699
END

IF ~~ THEN BEGIN 94 // from:
  SAY #80643 /* ~As do I. With you leading us, there is nothing the Trust cannot accomplish.~ [OH80643] */
  IF ~~ THEN DO ~SetGlobal("ohr_watch_rasaad_mocom","oh4100",0)
SetGlobal("ohr_rasaad_stays_tft","global",2)
AddJournalEntry(85089,INFO)
AddJournalEntry(85092,QUEST_DONE)
~ EXIT
END
