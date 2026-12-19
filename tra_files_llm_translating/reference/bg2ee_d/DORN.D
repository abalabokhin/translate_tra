// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : DORN.DLG
// source   : data/25Dialog.bif
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~DORN~

IF ~  Global("OHD_PLOT","GLOBAL",0)
~ THEN BEGIN 0 // from:
  SAY #74508 /* ~Hrmm. What are you looking at?~ [OH74508] */
  IF ~~ THEN REPLY #74509 /* ~Me? I'm not looking at anything, sir.~ */ GOTO 2
  IF ~~ THEN REPLY #74510 /* ~I'm looking at you, Dorn. It hasn't been so long; surely you remember me?~ */ DO ~SetGlobal("OHD_KNOWS_DORN","LOCALS",1)
~ GOTO 3
  IF ~  IfValidForPartyDialogue("MINSC")
!IfValidForPartyDialogue("NEERA")
~ THEN REPLY #74511 /* ~I'm looking at one of the ugliest half-orcs I've ever had the misfortune to lay eyes upon.~ */ EXTERN ~MINSCJ~ 248
  IF ~  IfValidForPartyDialogue("NEERA")
~ THEN REPLY #74511 /* ~I'm looking at one of the ugliest half-orcs I've ever had the misfortune to lay eyes upon.~ */ EXTERN ~NEERAJ~ 8
  IF ~  !IfValidForPartyDialogue("MINSC")
!IfValidForPartyDialogue("NEERA")
~ THEN REPLY #74511 /* ~I'm looking at one of the ugliest half-orcs I've ever had the misfortune to lay eyes upon.~ */ GOTO 1
END

IF ~~ THEN BEGIN 1 // from: 0.4
  SAY #74515 /* ~Who dares insult Dorn Il-Khan? Tell me your name, <PRO_RACE>. Whose blood will slake my blade's thirst?~ [OH74515] */
  IF ~~ THEN REPLY #74517 /* ~You know my name, Dorn Il-Khan. It wasn't so long ago we traveled the Sword Coast together.~ */ DO ~SetGlobal("OHD_KNOWS_DORN","LOCALS",1)
~ GOTO 3
  IF ~~ THEN REPLY #74518 /* ~Calm yourself. I intended it as a compliment. What finds you here outside a temple? Forgive my bluntness, but you don't strike me as the pious type.~ */ GOTO 10
  IF ~~ THEN REPLY #74519 /* ~I've been drunk before, but never from a sword. Farewell, Dorn-Il-Khan.~ */ EXIT
END

IF ~~ THEN BEGIN 2 // from: 0.0
  SAY #74520 /* ~Then look elsewhere before I pluck the eyes from your skull. Begone!~ [OH74520] */
  IF ~  !IfValidForPartyDialogue("EDWIN")
~ THEN REPLY #74521 /* ~As you wish.~ */ EXIT
  IF ~  IfValidForPartyDialogue("EDWIN")
~ THEN REPLY #74521 /* ~As you wish.~ */ EXTERN ~EDWINJ~ 194
  IF ~  !IfValidForPartyDialogue("NEERA")
~ THEN REPLY #74522 /* ~I'll look where I please, and nothing would please me more than not looking at you.~ */ EXIT
  IF ~  IfValidForPartyDialogue("NEERA")
~ THEN REPLY #74522 /* ~I'll look where I please, and nothing would please me more than not looking at you.~ */ EXTERN ~NEERAJ~ 9
  IF ~  !IfValidForPartyDialogue("ANOMEN")
~ THEN REPLY #74523 /* ~And if my way is to that temple your eyes are so enamored with?~ */ GOTO 10
  IF ~  IfValidForPartyDialogue("ANOMEN")
~ THEN REPLY #74523 /* ~And if my way is to that temple your eyes are so enamored with?~ */ EXTERN ~ANOMENJ~ 318
END

IF ~~ THEN BEGIN 3 // from: 0.1 1.0 10.1
  SAY #74530 /* ~<CHARNAME>, of course. It's been a while. I am... pleased to see that you haven't been strangled to death with your own wit.~ [OH74530] */
  IF ~  !IfValidForPartyDialogue("KELDORN")
~ THEN REPLY #74531 /* ~It has. What finds you skulking around here? You're not seeking redemption after a life of crime and violence, are you? Given your exploits, that ship has sailed.~ */ GOTO 5
  IF ~  IfValidForPartyDialogue("KELDORN")
~ THEN REPLY #74531 /* ~It has. What finds you skulking around here? You're not seeking redemption after a life of crime and violence, are you? Given your exploits, that ship has sailed.~ */ EXTERN ~KELDORJ~ 259
  IF ~~ THEN REPLY #74532 /* ~Not long enough for my tastes.~ */ GOTO 4
END

IF ~~ THEN BEGIN 4 // from: 3.2
  SAY #74533 /* ~You'll taste steel in your gut if you don't still your wagging tongue!~ [OH74533] */
  IF ~~ THEN REPLY #74534 /* ~Hey now, let's not turn this into something even less pleasant! What are you doing here?~ */ GOTO 5
END

IF ~~ THEN BEGIN 5 // from: 3.0 4.0
  SAY #74537 /* ~What business is that of yours?~ [OH74537] */
  IF ~~ THEN REPLY #74538 /* ~Call me crazy, but there's something about a lurking blackguard I find worrisome. I just want to make sure whatever bloodshed's about to occur doesn't stain my clothes.~ */ GOTO 6
  IF ~  Global("OHD_KNOWS_DORN","LOCALS",1)
~ THEN REPLY #74539 /* ~None whatsoever, but I am curious.~ */ GOTO 13
  IF ~  !Global("OHD_KNOWS_DORN","LOCALS",1)
~ THEN REPLY #74539 /* ~None whatsoever, but I am curious.~ */ GOTO 10
  IF ~~ THEN REPLY #74540 /* ~Perhaps I sense an opportunity.~ */ GOTO 17
END

IF ~~ THEN BEGIN 6 // from: 5.0 12.0
  SAY #74541 /* ~Then you'd be well advised to seek another house of worship.~ [OH74541] */
  IF ~  !IfValidForPartyDialogue("KELDORN")
!IfValidForPartyDialogue("ANOMEN")
~ THEN REPLY #74542 /* ~Seems like sound advice.~ */ EXIT
  IF ~  IfValidForPartyDialogue("ANOMEN")
!IfValidForPartyDialogue("KELDORN")
~ THEN REPLY #74542 /* ~Seems like sound advice.~ */ EXTERN ~ANOMENJ~ 319
  IF ~  IfValidForPartyDialogue("KELDORN")
~ THEN REPLY #74542 /* ~Seems like sound advice.~ */ EXTERN ~KELDORJ~ 260
  IF ~~ THEN REPLY #74543 /* ~Now that sounds interesting. Tell me more.~ */ GOTO 18
  IF ~  !IfValidForPartyDialogue("KELDORN")
!IfValidForPartyDialogue("ANOMEN")
~ THEN REPLY #74544 /* ~We might have a problem here. It sounds like you're preparing to attack the same temple I am. Or perhaps what we actually have is an opportunity.~ */ GOTO 17
  IF ~  IfValidForPartyDialogue("ANOMEN")
!IfValidForPartyDialogue("KELDORN")
~ THEN REPLY #74544 /* ~We might have a problem here. It sounds like you're preparing to attack the same temple I am. Or perhaps what we actually have is an opportunity.~ */ EXTERN ~ANOMENJ~ 319
  IF ~  IfValidForPartyDialogue("KELDORN")
~ THEN REPLY #74544 /* ~We might have a problem here. It sounds like you're preparing to attack the same temple I am. Or perhaps what we actually have is an opportunity.~ */ EXTERN ~KELDORJ~ 262
END

IF ~~ THEN BEGIN 7 // from:
  SAY #74549 /* ~So be it—the prospect of your soul has always excited my patron!~ [OH74549] */
  IF ~~ THEN DO ~SetGlobal("OHD_PLOT","GLOBAL",-1)
LeaveParty()
Enemy()
~ EXIT
END

IF ~~ THEN BEGIN 8 // from: 13.1 14.2 16.1 23.0
  SAY #74555 /* ~Then pay the price for your folly!~ [OH74555] */
  IF ~~ THEN DO ~SetGlobal("OHD_PLOT","GLOBAL",-1)
LeaveParty()
Enemy()
~ EXIT
END

IF ~~ THEN BEGIN 9 // from:
  SAY #74564 /* ~Deal with my blade, foolish <PRO_RACE>!~ [OH74564] */
  IF ~~ THEN DO ~SetGlobal("OHD_PLOT","GLOBAL",-1)
LeaveParty()
Enemy()
~ EXIT
END

IF ~~ THEN BEGIN 10 // from: 1.1 2.4 5.2
  SAY #74565 /* ~Do I know you, <PRO_RACE>? You seem familiar... ~ [OH74565] */
  IF ~~ THEN REPLY #74566 /* ~I don't think so. You've got the sort of face that's hard to forget.~ */ GOTO 11
  IF ~~ THEN REPLY #74567 /* ~I fear you've been in one too many battles, with one helmet less than required. We know each other well, Dorn Il-Khan.~ */ DO ~SetGlobal("OHD_KNOWS_DORN","LOCALS",1)
~ GOTO 3
END

IF ~~ THEN BEGIN 11 // from: 10.0
  SAY #74569 /* ~You'll find my face my most pleasing aspect if you don't mind your tongue.~ [OH74569] */
  IF ~~ THEN REPLY #74570 /* ~My name is <CHARNAME>. And you still haven't answered my question.~ */ GOTO 12
END

IF ~~ THEN BEGIN 12 // from: 11.0
  SAY #74571 /* ~Dorn Il-Khan. And you still haven't told me what business that is of yours.~ [OH74571] */
  IF ~~ THEN REPLY #74572 /* ~I just want to avoid trouble.~ */ GOTO 6
  IF ~~ THEN REPLY #102540 /* ~It isn't my business, but it doesn't have to be that way.~ */ GOTO 13
  IF ~~ THEN REPLY #74573 /* ~Don't play coy, half-orc. I smell an opportunity here.~ */ GOTO 17
END

IF ~~ THEN BEGIN 13 // from: 5.1 12.1 17.1
  SAY #74578 /* ~Hrmm... 'Tis true we could make quicker work of this together than apart.~ [OH74578] */
  IF ~~ THEN REPLY #102532 /* ~Great. Now that we've sorted that out, we can get down to business. Who are we killing today?~ */ GOTO 14
  IF ~~ THEN REPLY #102533 /* ~I'd sooner die than foul myself helping the likes of you.~ */ GOTO 8
END

IF ~~ THEN BEGIN 14 // from: 13.0
  SAY #102534 /* ~My patron demands the death of Bollard Firejaw of the Order of the Golden Lions.~ */
  IF ~~ THEN REPLY #102535 /* ~Your patron?~ */ GOTO 15
  IF ~~ THEN REPLY #102536 /* ~You have a patron. You. You have a patron. Really?~ */ GOTO 15
  IF ~~ THEN REPLY #102537 /* ~Fiend! I'll not tolerate such perfidy!~ */ GOTO 8
END

IF ~~ THEN BEGIN 15 // from: 14.0 14.1
  SAY #102538 /* ~Ur-Gothoz.~ */
  IF ~~ THEN GOTO 16
END

IF ~~ THEN BEGIN 16 // from: 15.0
  SAY #74596 /* ~I've put countless men to the blade in Ur-Gothoz's name—women and children too. It's one thing to slaughter the occasional village, but lately what he asks is more specific... and often more dangerous.~ [OH74596] */
  IF ~~ THEN REPLY #102539 /* ~A tale of glory, written in the blood of the innocent. I would have some of that glory for my own.~ */ GOTO 29
  IF ~~ THEN REPLY #74597 /* ~Be silent. A vile tale told by a monster—I'll endure it no longer. Your story ends here, Dorn Il-Khan.~ */ GOTO 8
END

IF ~~ THEN BEGIN 17 // from: 5.3 6.4 12.2
  SAY #74574 /* ~And what opportunity would that be?~ [OH74574] */
  IF ~~ THEN REPLY #74575 /* ~The opportunity to help a powerful friend and ally—and to have that friend and ally in my debt.~ */ GOTO 18
  IF ~~ THEN REPLY #74576 /* ~The chance to enrich myself and my friends. Whatever you plan, surely many hands will make easier work of it than just your own?~ */ GOTO 13
  IF ~~ THEN REPLY #74577 /* ~The opportunity to spill the blood of the pious. Are you saying I'm wrong?~ */ GOTO 19
END

IF ~~ THEN BEGIN 18 // from: 6.3 17.0
  SAY #74578 /* ~Hrmm... 'Tis true we could make quicker work of this together than apart.~ [OH74578] */
  IF ~  Global("OHD_KNOWS_DORN","LOCALS",1)
~ THEN REPLY #74579 /* ~What work needs doing this <DAYNIGHT>?~ */ GOTO 20
  IF ~  !Global("OHD_KNOWS_DORN","LOCALS",1)
~ THEN REPLY #74579 /* ~What work needs doing this <DAYNIGHT>?~ */ GOTO 22
  IF ~  IfValidForPartyDialogue("Haerdalis")
~ THEN EXTERN ~HAERDAJ~ 160
  IF ~  IfValidForPartyDialogue("Jaheira")
~ THEN EXTERN ~JAHEIRAJ~ 537
  IF ~  IfValidForPartyDialogue("Valygar")
~ THEN EXTERN ~VALYGARJ~ 126
  IF ~  IfValidForPartyDialogue("Aerie")
~ THEN EXTERN ~AERIEJ~ 223
END

IF ~~ THEN BEGIN 19 // from: 17.2
  SAY #74586 /* ~You know me well.~ [OH74586] */
  IF ~  Global("OHD_KNOWS_DORN","LOCALS",1)
~ THEN GOTO 20
  IF ~  !Global("OHD_KNOWS_DORN","LOCALS",1)
~ THEN GOTO 22
  IF ~  IfValidForPartyDialogue("Korgan")
~ THEN EXTERN ~KORGANJ~ 230
  IF ~  IfValidForPartyDialogue("Imoen2")
~ THEN EXTERN ~IMOEN2J~ 52
  IF ~  IfValidForPartyDialogue("Neera")
~ THEN EXTERN ~NEERAJ~ 10
END

IF ~~ THEN BEGIN 20 // from: 18.0 19.0
  SAY #74592 /* ~When we parted ways, I roamed the Sword Coast, seeking my fortune and occasionally doing as my patron bid me.~ [OH74592] */
  IF ~~ THEN GOTO 21
END

IF ~~ THEN BEGIN 21 // from: 20.0 22.0
  SAY #74593 /* ~I must admit, his "occasional" demands are becoming more frequent.~ [OH74593] */
  IF ~~ THEN REPLY #74594 /* ~The inevitable consequence of a life of service.~ */ GOTO 23
  IF ~~ THEN REPLY #74595 /* ~But the power he supplies is surely worth the effort.~ */ GOTO 25
END

IF ~~ THEN BEGIN 22 // from: 18.1 19.1
  SAY #102465 /* ~I have roamed the Sword Coast, seeking my fortune and occasionally doing as my patron bid me.~ */
  IF ~~ THEN GOTO 21
END

IF ~~ THEN BEGIN 23 // from: 21.0
  SAY #74596 /* ~I've put countless men to the blade in Ur-Gothoz's name—women and children too. It's one thing to slaughter the occasional village, but lately what he asks is more specific... and often more dangerous.~ [OH74596] */
  IF ~~ THEN REPLY #74597 /* ~Be silent. A vile tale told by a monster—I'll endure it no longer. Your story ends here, Dorn Il-Khan.~ */ GOTO 8
  IF ~~ THEN REPLY #74598 /* ~A tale of glory, written in the blood of the innocent. Tell me more, Dorn.~ */ GOTO 24
END

IF ~~ THEN BEGIN 24 // from: 23.1
  SAY #74599 /* ~Glory, yes...~ [OH74599] */
  IF ~~ THEN REPLY #74600 /* ~You sound uncertain.~ */ GOTO 25
END

IF ~~ THEN BEGIN 25 // from: 21.1 24.0
  SAY #74601 /* ~At first, I enjoyed the work, drunk on the power Ur-Gothoz provides...~ [OH74601] */
  IF ~~ THEN REPLY #74602 /* ~But now?~ */ GOTO 26
END

IF ~~ THEN BEGIN 26 // from: 25.0
  SAY #74603 /* ~Now...? It matters not.~ [OH74603] */
  IF ~~ THEN GOTO 27
END

IF ~~ THEN BEGIN 27 // from: 26.0 38.0 38.2
  SAY #74604 /* ~My patron demands the death of Bollard Firejaw of the Order of the Golden Lions. He demands it happen here in the temple of the Radiant Heart, and he demands it happen soon.~ [OH74604] */
  IF ~~ THEN REPLY #74605 /* ~I cannot allow such villainy to befall a house of worship.~ */ GOTO 28
  IF ~~ THEN REPLY #74606 /* ~The assassination of a priest? I cannot be a part of this.~ */ GOTO 39
  IF ~~ THEN REPLY #74607 /* ~I've never seen a Radiant Heart bleed before. When do we begin?~ */ DO ~SetGlobal("OHD_PLOT","GLOBAL",1)
SetGlobalTimer("OHD_CRASH_WEDDING","GLOBAL",TWO_DAYS)
ReputationInc(-1)
JoinParty()
~ EXIT
  IF ~~ THEN REPLY #74608 /* ~Your patron's a pretty demanding person, isn't he?~ */ GOTO 31
END

IF ~~ THEN BEGIN 28 // from: 27.0
  SAY #74609 /* ~Only a fool would think he can stop it.~ [OH74609] */
  IF ~  !IfValidForPartyDialogue("Mazzy")
!IfValidForPartyDialogue("Minsc")
~ THEN REPLY #74610 /* ~Draw your sword, Dorn Il-Khan. We'll see who the fool is here.~ */ GOTO 30
  IF ~~ THEN REPLY #74611 /* ~I like a joke as much as the next <PRO_GIRLBOY>, but I'm no fool. Goodbye.~ */ EXIT
  IF ~~ THEN REPLY #74612 /* ~I'd try and stop the tides before I stood against you, Dorn.~ */ GOTO 29
  IF ~  IfValidForPartyDialogue("Mazzy")
!IfValidForPartyDialogue("Minsc")
~ THEN EXTERN ~MAZZYJ~ 207
  IF ~  IfValidForPartyDialogue("Minsc")
~ THEN EXTERN ~MINSCJ~ 249
END

IF ~~ THEN BEGIN 29 // from: 16.0 28.2
  SAY #74613 /* ~Join me, then. Together, we shall wade through the blood of all who would oppose us.~ [OH74613] */
  IF ~~ THEN REPLY #74614 /* ~Wade? We'll need to swim!~ */ DO ~SetGlobal("OHD_PLOT","GLOBAL",1)
SetGlobalTimer("OHD_CRASH_WEDDING","GLOBAL",TWO_DAYS)
ReputationInc(-1)
JoinParty()
~ EXIT
END

IF ~~ THEN BEGIN 30 // from: 28.0
  SAY #74618 /* ~In the name of Ur-Gothoz, die!~ [OH74618] */
  IF ~~ THEN DO ~SetGlobal("OHD_PLOT","GLOBAL",-1)
Enemy()
~ EXIT
END

IF ~~ THEN BEGIN 31 // from: 27.3
  SAY #74619 /* ~He is. I won't deny that it can be... frustrating. But the power he offers is irresistible.~ [OH74619] */
  IF ~~ THEN REPLY #74620 /* ~I understand, but there must be other ways to acquire this power.~ */ GOTO 32
  IF ~~ THEN REPLY #74621 /* ~I understand. Well, the church is right there. Shall we do what your patron demands?~ */ DO ~SetGlobal("OHD_PLOT","GLOBAL",1)
SetGlobalTimer("OHD_CRASH_WEDDING","GLOBAL",TWO_DAYS)
ReputationInc(-1)
JoinParty()
~ EXIT
  IF ~~ THEN REPLY #74622 /* ~The pursuit of power is a game I know well. Enough talking. Let's do as your patron demands.~ */ DO ~SetGlobal("OHD_PLOT","GLOBAL",1)
SetGlobalTimer("OHD_CRASH_WEDDING","GLOBAL",TWO_DAYS)
ReputationInc(-1)
JoinParty()
~ EXIT
END

IF ~~ THEN BEGIN 32 // from: 31.0
  SAY #74623 /* ~That's easy for you to say, Bhaalspawn. Not all of us had the good fortune to be born to power. For the rest of us, 'tis better to have power and seek more than have none and clutch at any.~ [OH74623] */
  IF ~~ THEN REPLY #74624 /* ~Your cynicism saddens me, but I see there's nothing I can say to change your mind.~ */ GOTO 33
  IF ~~ THEN REPLY #74625 /* ~If you're happy to live as a servant, who am I to argue?~ */ GOTO 34
  IF ~~ THEN REPLY #74626 /* ~In this world, the wise seize what they can when they're able. But enough talk. I believe church awaits?~ */ DO ~SetGlobal("OHD_PLOT","GLOBAL",1)
SetGlobalTimer("OHD_CRASH_WEDDING","GLOBAL",TWO_DAYS)
ReputationInc(-1)
JoinParty()
~ EXIT
END

IF ~~ THEN BEGIN 33 // from: 32.0
  SAY #74627 /* ~Words are hollow. It's actions that define us.~ [OH74627] */
  IF ~~ THEN REPLY #74628 /* ~I couldn't agree more. Which is why I'm getting the hell out of here.~ */ EXIT
  IF ~~ THEN REPLY #74629 /* ~I couldn't agree more. Shall we define ourselves on yon house of worship?~ */ DO ~SetGlobal("OHD_PLOT","GLOBAL",1)
SetGlobalTimer("OHD_CRASH_WEDDING","GLOBAL",TWO_DAYS)
ReputationInc(-1)
JoinParty()
~ EXIT
END

IF ~~ THEN BEGIN 34 // from: 32.1
  SAY #74630 /* ~Watch your tongue, <CHARNAME>. I can use you, but I don't need you.~ [OH74630] */
  IF ~~ THEN REPLY #74631 /* ~Forgive me, Dorn. I know this must be a... delicate topic for you.~ */ GOTO 35
  IF ~~ THEN REPLY #74632 /* ~What? I just said I wished you were happy.~ */ GOTO 36
  IF ~~ THEN REPLY #74633 /* ~The feeling is mutual, half-orc. Now shall we continue to tarry here glaring at the temple and drawing attention to ourselves, or would you rather do as your master commands?~ */ GOTO 37
END

IF ~~ THEN BEGIN 35 // from: 34.0
  SAY #74634 /* ~Hrmmm.~ [OH74634] */
  IF ~~ THEN REPLY #74635 /* ~Shall we be about our bloody business, then?~ */ DO ~SetGlobal("OHD_PLOT","GLOBAL",1)
SetGlobalTimer("OHD_CRASH_WEDDING","GLOBAL",TWO_DAYS)
ReputationInc(-1)
JoinParty()
~ EXIT
  IF ~~ THEN REPLY #74636 /* ~There there. I'm sure things will look brighter tomorrow, with Bollard Firejaw's blood upon your sword. Shall we?~ */ DO ~SetGlobal("OHD_PLOT","GLOBAL",1)
SetGlobalTimer("OHD_CRASH_WEDDING","GLOBAL",TWO_DAYS)
ReputationInc(-1)
JoinParty()
~ EXIT
  IF ~~ THEN REPLY #74637 /* ~Enough talk. The church and Bollard Firejaw await!~ */ DO ~SetGlobal("OHD_PLOT","GLOBAL",1)
SetGlobalTimer("OHD_CRASH_WEDDING","GLOBAL",TWO_DAYS)
ReputationInc(-1)
JoinParty()
~ EXIT
END

IF ~~ THEN BEGIN 36 // from: 34.1
  SAY #74634 /* ~Hrmmm.~ [OH74634] */
  IF ~~ THEN REPLY #74638 /* ~Well, I tried. Perhaps a trip to the church of the Radiant Heart will cheer you up.~ */ DO ~SetGlobal("OHD_PLOT","GLOBAL",1)
SetGlobalTimer("OHD_CRASH_WEDDING","GLOBAL",TWO_DAYS)
ReputationInc(-1)
JoinParty()
~ EXIT
  IF ~~ THEN REPLY #74639 /* ~There's the cheerful, upbeat half-orc I remember so well! Ready to go to church?~ */ DO ~SetGlobal("OHD_PLOT","GLOBAL",1)
SetGlobalTimer("OHD_CRASH_WEDDING","GLOBAL",TWO_DAYS)
ReputationInc(-1)
JoinParty()
~ EXIT
  IF ~~ THEN REPLY #74640 /* ~Couldn't have put it better myself. But enough talk. I've a thirst that can only be quenched by the spilling of blood, and a Radiant Heart beats before us.~ */ DO ~SetGlobal("OHD_PLOT","GLOBAL",1)
SetGlobalTimer("OHD_CRASH_WEDDING","GLOBAL",TWO_DAYS)
ReputationInc(-1)
JoinParty()
~ EXIT
END

IF ~~ THEN BEGIN 37 // from: 34.2
  SAY #74634 /* ~Hrmmm.~ [OH74634] */
  IF ~~ THEN DO ~SetGlobal("OHD_PLOT","GLOBAL",1)
SetGlobalTimer("OHD_CRASH_WEDDING","GLOBAL",TWO_DAYS)
ReputationInc(-1)
JoinParty()
~ EXIT
END

IF ~~ THEN BEGIN 38 // from:
  SAY #74641 /* ~I've heard of you, <CHARNAME>. Your reputation is... impressive.~ [OH74641] */
  IF ~  !InParty("KELDORN")
~ THEN REPLY #74642 /* ~As is yours. What finds you here, skulking outside a temple of the Radiant Heart?~ */ GOTO 27
  IF ~  InParty("KELDORN")
~ THEN REPLY #74642 /* ~As is yours. What finds you here, skulking outside a temple of the Radiant Heart?~ */ EXTERN ~KELDORJ~ 259
  IF ~  !InParty("KELDORN")
~ THEN REPLY #74643 /* ~You don't look like the kind of man I usually picture hanging around a temple of the Radiant Heart.~ */ GOTO 27
  IF ~  InParty("KELDORN")
~ THEN REPLY #74643 /* ~You don't look like the kind of man I usually picture hanging around a temple of the Radiant Heart.~ */ EXTERN ~KELDORJ~ 259
  IF ~~ THEN REPLY #74644 /* ~Yours, too. Which is reason enough for me to take my leave of you.~ */ EXIT
  IF ~~ THEN REPLY #74645 /* ~Not long enough, for my tastes.~ */ EXIT
END

IF ~~ THEN BEGIN 39 // from: 27.1
  SAY #74646 /* ~No one asked you to. Just let me do my job, and we'll have no problems.~ [OH74646] */
  IF ~~ THEN REPLY #74647 /* ~Then I'm afraid we have some problems.~ */ DO ~SetGlobal("ohd_plot","GLOBAL",-1)
Enemy()
~ EXIT
  IF ~~ THEN REPLY #74648 /* ~The last thing I want is problems with you. Farewell.~ */ EXIT
END
