// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : OHNHAYES.DLG
// source   : data/Neera.bif
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~OHNHAYES~

IF ~  Global("OHN_TELANA_PLOT","GLOBAL",2)
Global("OHN_HAYES_MOVE","LOCALS",1)
AreaCheck("AR0500")
Global("OHN_HAYES_DAXUS","LOCALS",0)
~ THEN BEGIN 0 // from:
  SAY #88128 /* ~Greetings. Telana told me to meet you here. I am to escort Daxus back to the Hidden Refuge after you convince him to come, correct?~ [OH88128] */
  IF ~~ THEN REPLY #88129 /* ~That sounds about right. We'll return with Daxus soon.~ */ DO ~SetGlobal("OHN_HAYES_DAXUS","LOCALS",1)
~ EXIT
  IF ~  PartyHasItem("OHNAMUL1")
~ THEN REPLY #88130 /* ~No. I have a Talisman of the Hearthfire. He can teleport there himself.~ */ DO ~SetGlobal("OHN_HAYES_DAXUS","LOCALS",1)
~ GOTO 1
  IF ~~ THEN REPLY #88131 /* ~I believe so. Do you think the two of you will be safe?~ */ DO ~SetGlobal("OHN_HAYES_DAXUS","LOCALS",1)
~ GOTO 2
END

IF ~~ THEN BEGIN 1 // from: 0.1
  SAY #88132 /* ~Ah. Good. I did not relish the idea of traveling with him. But I'll wait here just in case.~ [OH88132] */
  IF ~~ THEN REPLY #88133 /* ~Very well. Goodbye, Hayes.~ */ EXIT
END

IF ~~ THEN BEGIN 2 // from: 0.2
  SAY #88134 /* ~I see no reason to expect complications. We'll leave quickly once you get him here.~ [OH88134] */
  IF ~~ THEN REPLY #88135 /* ~Excellent. We'll back soon, Hayes.~ */ EXIT
END

IF ~  Global("OHN_TELANA_PLOT","GLOBAL",2)
Global("OHN_HAYES_MOVE","LOCALS",1)
AreaCheck("AR0500")
Global("OHN_HAYES_DAXUS","LOCALS",1)
~ THEN BEGIN 3 // from:
  SAY #88136 /* ~Daxus is at Delosar's Inn, on the east side of the bridge.~ [OH88136] */
  IF ~~ THEN EXIT
END

IF ~  Global("OHN_TELANA_PLOT","GLOBAL",4)
!Dead("OHNDAXUS")
See("OHNDAXUS")
AreaCheck("AR0500")
~ THEN BEGIN 4 // from:
  SAY #88180 /* ~You got him? Good. I saw the tussle; congratulations on getting him through it in one piece. I'll take him from here.~ [OH88180] */
  IF ~~ THEN REPLY #88181 /* ~Daxus, this is Hayes. He'll get you to the camp safely.~ */ DO ~AddJournalEntry(94501,QUEST)
~ EXTERN ~OHNDAXUS~ 2
  IF ~~ THEN REPLY #88182 /* ~You saw? Why didn't you help?~ */ DO ~AddJournalEntry(94501,QUEST)
~ GOTO 5
  IF ~~ THEN REPLY #88183 /* ~Good riddance to both of you, then.~ */ DO ~AddJournalEntry(94501,QUEST)
~ GOTO 6
END

IF ~~ THEN BEGIN 5 // from: 4.1
  SAY #88188 /* ~It didn't look like you needed help. Besides, I'm just the escort; you're the muscle.~ [OH88188] */
  IF ~~ THEN EXTERN ~OHNDAXUS~ 4
END

IF ~~ THEN BEGIN 6 // from: 4.2
  SAY #88191 /* ~Good riddance indeed. Come along, Daxus. We've a long journey ahead of us.~ [OH88191] */
  IF ~~ THEN DO ~ClearAllActions()
StartCutSceneMode()
StartCutScene("OHNCUT6A")
~ EXIT
END

IF ~~ THEN BEGIN 7 // from: 8.0
  SAY #88196 /* ~Come along, Daxus. We've a long journey ahead of us.~ [OH88196] */
  IF ~~ THEN DO ~ClearAllActions()
StartCutSceneMode()
StartCutScene("OHNCUT6A")
~ EXIT
END

IF ~~ THEN BEGIN 8 // from:
  SAY #88197 /* ~There's a smart one.~ [OH88197] */
  IF ~~ THEN GOTO 7
END

IF ~  Global("OHN_TELANA_PLOT","GLOBAL",4)
Dead("OHNDAXUS")
AreaCheck("AR0500")
~ THEN BEGIN 9 // from:
  SAY #88198 /* ~Where's Daxus?~ [OH88198] */
  IF ~~ THEN REPLY #88199 /* ~Daxus didn't make it. The Red Wizards attacked and killed him.~ */ GOTO 10
  IF ~~ THEN REPLY #88200 /* ~The fool got himself killed when the Order attacked.~ */ GOTO 10
END

IF ~~ THEN BEGIN 10 // from: 9.0 9.1
  SAY #88201 /* ~Oh? Well, this was a waste of my time. Farewell.~ [OH88201] */
  IF ~~ THEN DO ~EscapeAreaMove("AR2010",745,522,NE)
~ EXIT
  IF ~  IfValidForPartyDialogue("NEERA")
~ THEN EXTERN ~NEERAJ~ 95
END

IF ~  OR(2)
!IfValidForPartyDialogue("NEERA")
!See("neera")
Global("OHN_ENTER_REFUGE","GLOBAL",0)
AreaCheck("OH6100")
~ THEN BEGIN 11 // from:
  SAY #87599 /* ~Stop. Turn around and go. There is nothing here for you.~ [OH87599] */
  IF ~  InPartyAllowDead("NEERA")
Dead("NEERA")
~ THEN REPLY #87600 /* ~Wait! I know Neera.~ */ GOTO 12
  IF ~  Kit(Player1,WILDMAGE)
~ THEN REPLY #87601 /* ~I'm here to help. I'm a wild mage myself.~ */ GOTO 13
  IF ~~ THEN REPLY #87602 /* ~Relax, friend. I am here to help.~ */ GOTO 14
  IF ~  OR(2)
!InPartyAllowDead("NEERA")
!Dead("NEERA")
~ THEN REPLY #87603 /* ~Neera is nearby. She can vouch for me.~ */ GOTO 15
  IF ~~ THEN REPLY #87604 /* ~I will be the judge of that. Let me in.~ */ GOTO 16
END

IF ~~ THEN BEGIN 12 // from: 11.0 13.0
  SAY #87605 /* ~Good for you. Now go away!~ [OH87605] */
  IF ~~ THEN DO ~SetGlobal("OHN_ENTER_REFUGE","GLOBAL",1)
~ EXIT
END

IF ~~ THEN BEGIN 13 // from: 11.1
  SAY #87606 /* ~Yes, I can sense it. But we're not offering sanctuary to unknown mages at the moment.~ [OH87606] */
  IF ~  InPartyAllowDead("NEERA")
Dead("NEERA")
~ THEN REPLY #87607 /* ~Wait! I know Neera.~ */ GOTO 12
  IF ~  OR(2)
!InPartyAllowDead("NEERA")
!Dead("NEERA")
~ THEN REPLY #87608 /* ~Neera is nearby. She can vouch for me.~ */ GOTO 15
  IF ~~ THEN REPLY #87609 /* ~You'll get to know me more well than you'd like if you don't let me pass.~ */ GOTO 16
  IF ~~ THEN REPLY #87610 /* ~Very well. Farewell for now.~ */ EXIT
END

IF ~~ THEN BEGIN 14 // from: 11.2
  SAY #87611 /* ~We need no help from strangers. Turn around lest I strike you down!~ [OH87611] */
  IF ~~ THEN REPLY #87610 /* ~Very well. Farewell for now.~ */ EXIT
  IF ~  OR(2)
!InPartyAllowDead("NEERA")
!Dead("NEERA")
~ THEN REPLY #87612 /* ~Wait, wait! Neera is coming; she can vouch for me.~ */ GOTO 15
  IF ~~ THEN REPLY #87613 /* ~You would die before you had a chance to lift a finger, mageling.~ */ GOTO 16
END

IF ~~ THEN BEGIN 15 // from: 11.3 13.1 14.1
  SAY #87614 /* ~Then where is she? Why isn't she with you?~ [OH87614] */
  IF ~~ THEN DO ~SetGlobal("OHN_ENTER_REFUGE","GLOBAL",1)
~ EXIT
END

IF ~~ THEN BEGIN 16 // from: 11.4 13.2 14.2
  SAY #87615 /* ~Are you daft? The power in this camp would rip you apart. This conversation is over. Begone!~ [OH87615] */
  IF ~~ THEN DO ~SetGlobal("OHN_ENTER_REFUGE","GLOBAL",1)
~ EXIT
END

IF ~  Global("OHN_ENTER_REFUGE","GLOBAL",1)
~ THEN BEGIN 17 // from:
  SAY #87617 /* ~You cannot enter. Turn around.~ [OH87617] */
  IF ~~ THEN EXIT
END

IF ~  Global("OHN_ENTER_REFUGE","GLOBAL",2)
AreaCheck("OH6100")
Global("OHN_REFUGE_TALK","LOCALS",0)
~ THEN BEGIN 18 // from:
  SAY #87700 /* ~<CHARNAME>. Sorry I was abrupt earlier. Uh—did you need something?~ [OH87700] */
  IF ~~ THEN REPLY #87701 /* ~Hello, Hayes. I had some questions for you.~ */ DO ~SetGlobal("OHN_REFUGE_TALK","LOCALS",1)
~ GOTO 19
  IF ~~ THEN REPLY #87702 /* ~No, nothing. Farewell.~ */ DO ~SetGlobal("OHN_REFUGE_TALK","LOCALS",1)
~ EXIT
END

IF ~~ THEN BEGIN 19 // from: 18.0 20.0 21.2 22.0 23.0 25.0 26.0 27.0 28.0
  SAY #87703 /* ~Okay. Shoot.~ [OH87703] */
  IF ~~ THEN REPLY #87704 /* ~Tell me about Telana.~ */ GOTO 20
  IF ~~ THEN REPLY #87705 /* ~Tell me about yourself. What did you do before all this?~ */ DO ~SetGlobal("OHN_KNOW_HAYES","LOCALS",1)
~ GOTO 23
  IF ~  Global("OHN_KNOW_HAYES","LOCALS",1)
CheckStatGT(Player1,13,WIS)
~ THEN REPLY #87706 /* ~You seem unhappy here. Why is that?~ */ GOTO 21
  IF ~~ THEN REPLY #87707 /* ~Can you tell me anything about the other wild mages?~ */ GOTO 26
  IF ~~ THEN REPLY #87708 /* ~Has the Order been much trouble?~ */ GOTO 27
  IF ~~ THEN REPLY #87709 /* ~Never mind. Farewell.~ */ EXIT
END

IF ~~ THEN BEGIN 20 // from: 19.0
  SAY #87710 /* ~She's my wife. You've met her. If you want to know more about her, she's standing right over there.~ [OH87710] */
  IF ~~ THEN REPLY #87711 /* ~I see. Can I ask you something else?~ */ GOTO 19
  IF ~~ THEN REPLY #87712 /* ~Ah. Thanks for the advice. Farewell.~ */ EXIT
END

IF ~~ THEN BEGIN 21 // from: 19.2
  SAY #87713 /* ~I was a merchant. Telana and I had a place in Athkatla and a small country home near Trademeet. Now I'm poor, hunted, and in no position to be doling out favors. But that's why I'm here, isn't it? For the sake of charity?~ [OH87713] */
  IF ~~ THEN REPLY #87714 /* ~Perhaps you should have been made of sterner stuff.~ */ GOTO 22
  IF ~  CheckStatGT(Player1,13,WIS)
~ THEN REPLY #87715 /* ~You don't seem to value your mission very highly.~ */ GOTO 24
  IF ~~ THEN REPLY #87716 /* ~That's too bad, Hayes. Can I ask you something else?~ */ GOTO 19
  IF ~~ THEN REPLY #87717 /* ~Interesting. Farewell.~ */ EXIT
END

IF ~~ THEN BEGIN 22 // from: 21.0
  SAY #87718 /* ~You should mind your own business.~ [OH87718] */
  IF ~~ THEN REPLY #87719 /* ~Perhaps. But before I start, could I ask another question?~ */ GOTO 19
  IF ~~ THEN REPLY #87720 /* ~I've no time for your insolence. Farewell.~ */ EXIT
END

IF ~~ THEN BEGIN 23 // from: 19.1
  SAY #87721 /* ~I made money trading in clothes and textiles. Now, as you can see, I stand in the middle of the woods and guard lunatics.~ [OH87721] */
  IF ~~ THEN REPLY #87722 /* ~That's quite a change. Can I ask you something else?~ */ GOTO 19
  IF ~~ THEN REPLY #87723 /* ~Yes. I suppose you should get back to it. Farewell.~ */ EXIT
END

IF ~~ THEN BEGIN 24 // from: 21.1
  SAY #87724 /* ~It's not really my mission, is it? Chance brought me here.~ [OH87724] */
  IF ~~ THEN GOTO 25
  IF ~  IfValidForPartyDialogue("NEERA")
~ THEN EXTERN ~NEERAJ~ 97
END

IF ~~ THEN BEGIN 25 // from: 24.0
  SAY #87726 /* ~Anything else, or are we done?~ [OH87726] */
  IF ~~ THEN REPLY #87727 /* ~I do have something else to ask.~ */ GOTO 19
  IF ~~ THEN REPLY #87728 /* ~No, that's all. Farewell.~ */ EXIT
END

IF ~~ THEN BEGIN 26 // from: 19.3
  SAY #87729 /* ~Nothing nice. If you're curious about them, talk to them.~ [OH87729] */
  IF ~~ THEN REPLY #87730 /* ~Very well. Could I ask you something else?~ */ GOTO 19
  IF ~~ THEN REPLY #87731 /* ~Maybe that's what I'll do, then. Farewell.~ */ EXIT
END

IF ~~ THEN BEGIN 27 // from: 19.4
  SAY #87732 /* ~That's why we're here, isn't it?~ [OH87732] */
  IF ~~ THEN REPLY #87733 /* ~Of course. Let me ask you something different.~ */ GOTO 19
  IF ~~ THEN REPLY #87734 /* ~Right. Farewell.~ */ EXIT
END

IF ~  Global("OHN_ENTER_REFUGE","GLOBAL",2)
AreaCheck("OH6100")
Global("OHN_REFUGE_TALK","LOCALS",1)
~ THEN BEGIN 28 // from:
  SAY #87735 /* ~Don't you have someplace you need to be?~ [OH87735] */
  IF ~~ THEN REPLY #87727 /* ~I do have something else to ask.~ */ GOTO 19
  IF ~~ THEN REPLY #87709 /* ~Never mind. Farewell.~ */ EXIT
END

IF ~  Global("OHN_HAYES_BETRAYAL","GLOBAL",1)
AreaCheck("AR2010")
Global("OHN_HAYES_FINALE","LOCALS",0)
~ THEN BEGIN 29 // from:
  SAY #93583 /* ~So... you found me. Well, I don't care... I don't care at all. Nope. Not—at—all.~ [OH93583] */
  IF ~~ THEN REPLY #93584 /* ~Are you drunk, Hayes?~ */ GOTO 30
  IF ~~ THEN REPLY #93585 /* ~How could you betray everyone like that? Your own wife?~ */ GOTO 31
  IF ~~ THEN REPLY #93586 /* ~You'll care when you're choking on your own blood.~ */ GOTO 34
END

IF ~~ THEN BEGIN 30 // from: 29.0
  SAY #93587 /* ~Drunk as can be. Hm. Drink's my element now. A fish has drink, a babe has air, but a guilty man needs both. ~ [OH93587] */
  IF ~~ THEN REPLY #93585 /* ~How could you betray everyone like that? Your own wife?~ */ GOTO 31
  IF ~~ THEN REPLY #93586 /* ~You'll care when you're choking on your own blood.~ */ GOTO 34
  IF ~~ THEN REPLY #93590 /* ~I see. I will leave you in your misery, then.~ */ DO ~SetGlobal("OHN_HAYES_FINALE","LOCALS",1)
~ EXIT
END

IF ~~ THEN BEGIN 31 // from: 29.1 30.0
  SAY #93591 /* ~My wife? Bah! She cared more for wild mages than for me. We used to have EVERYTHING. A nice place in town, a good business... I wasn't giving up much, betraying her; I had nothing left to give. ~ [OH93591] */
  IF ~~ THEN GOTO 32
END

IF ~~ THEN BEGIN 32 // from: 31.0
  SAY #93592 /* ~So I traded nothing for 500 gold pieces. And I'm going to use it... mmph... to buy more nothing.~ [OH93592] */
  IF ~~ THEN REPLY #93593 /* ~I'll give you something. Prepare to die.~ */ GOTO 34
  IF ~~ THEN REPLY #93594 /* ~That's pathetic. I'd kill you, but death would be too much of a mercy. Goodbye, Hayes.~ */ DO ~SetGlobal("OHN_HAYES_FINALE","LOCALS",1)
~ EXIT
END

IF ~  Global("OHN_HAYES_BETRAYAL","GLOBAL",1)
AreaCheck("AR2010")
Global("OHN_HAYES_FINALE","LOCALS",1)
~ THEN BEGIN 33 // from:
  SAY #93592 /* ~So I traded nothing for 500 gold pieces. And I'm going to use it... mmph... to buy more nothing.~ [OH93592] */
  IF ~~ THEN REPLY #93593 /* ~I'll give you something. Prepare to die.~ */ GOTO 34
  IF ~~ THEN REPLY #93594 /* ~That's pathetic. I'd kill you, but death would be too much of a mercy. Goodbye, Hayes.~ */ EXIT
END

IF ~~ THEN BEGIN 34 // from: 29.2 30.1 32.0 33.0
  SAY #93595 /* ~NO! I won't let you kill me! I'm gonna live, damn it, even if it means I live for naught!~ [OH93595] */
  IF ~~ THEN DO ~Enemy()
~ EXIT
END

IF ~~ THEN BEGIN 35 // from:
  SAY #87621 /* ~Hmm. PERHAPS I misjudged you. I'm Hayes.~ [OH87621] */
  IF ~~ THEN EXTERN ~OHNTELAN~ 65
END
