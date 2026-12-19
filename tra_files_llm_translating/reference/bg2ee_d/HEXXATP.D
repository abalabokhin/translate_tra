// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : HEXXATP.DLG
// source   : data/25Dialog.bif
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~HEXXATP~

IF ~  Global("OHH_unprovedreturn","GLOBAL",2)
~ THEN BEGIN 0 // from:
  SAY #84394 /* ~Hello, <CHARNAME>.~ [OH84394] */
  IF ~~ THEN REPLY #84397 /* ~Hexxat. How did things go with Cabrina?~ */ DO ~SetGlobal("OHH_unprovedreturn","GLOBAL",3)
~ GOTO 9
  IF ~~ THEN REPLY #84399 /* ~Hello, Hexxat. What's the good word from L?~ */ DO ~SetGlobal("OHH_unprovedreturn","GLOBAL",3)
~ GOTO 10
  IF ~~ THEN REPLY #84401 /* ~Good <DAYNIGHTALL>, Hexxat. Is your business with L complete?~ */ DO ~SetGlobal("OHH_unprovedreturn","GLOBAL",3)
~ GOTO 11
END

IF ~~ THEN BEGIN 1 // from: 3.0 9.1 9.2 10.1 10.2 11.1 11.2 12.0
  SAY #84403 /* ~While L is to blame for my current state, he at least gave me a goal, a reason to keep moving forward in the world.~ [OH84403] */
  IF ~~ THEN REPLY #84405 /* ~You'll find other reasons. Better ones. I hardly think they could be worse.~ */ GOTO 2
  IF ~~ THEN REPLY #84408 /* ~Stay with me, Hexxat. I've goals enough for both of us.~ */ GOTO 4
  IF ~~ THEN REPLY #84410 /* ~No one knows what the future holds. As long as tomorrow awaits, that's reason enough to finish the day.~ */ GOTO 2
END

IF ~~ THEN BEGIN 2 // from: 1.0 1.2
  SAY #84413 /* ~I hope you're right, <CHARNAME>. But I fear you may be wrong.~ [OH84413] */
  IF ~~ THEN DO ~AddJournalEntry(85195,INFO)
SetGlobal("OHH_hexxatjoined","LOCALS",1)
JoinParty()
~ EXIT
END

IF ~~ THEN BEGIN 3 // from: 10.0
  SAY #84414 /* ~It should be, but... I've dreaded this moment, <CHARNAME>.~ [OH84414] */
  IF ~~ THEN GOTO 1
END

IF ~~ THEN BEGIN 4 // from: 1.1
  SAY #84417 /* ~Oh, yes? What goals are those, then?~ [OH84417] */
  IF ~  Gender(Player1,MALE)
~ THEN REPLY #84420 /* ~I think you can probably guess at least one of them.~ */ GOTO 6
  IF ~  Gender(Player1,FEMALE)
~ THEN REPLY #84420 /* ~I think you can probably guess at least one of them.~ */ GOTO 5
  IF ~~ THEN REPLY #84422 /* ~Riches, fame, wealth, glory, gold, prestige, treasure, honor, prosperity... I'm sure I'm missing something. Did I mention riches and fame? ~ */ GOTO 7
  IF ~~ THEN REPLY #84424 /* ~I've an inheritance to claim. It won't be easy.~ */ GOTO 8
END

IF ~~ THEN BEGIN 5 // from: 4.1
  SAY #84427 /* ~I think you're right. I look forward to seeing you achieve it.~ [OH84427] */
  IF ~~ THEN DO ~AddJournalEntry(85195,INFO)
SetGlobal("OHH_hexxatjoined","LOCALS",1)
JoinParty()
~ EXIT
END

IF ~~ THEN BEGIN 6 // from: 4.0
  SAY #84429 /* ~Some things are beyond even your reach, <CHARNAME>.~ [OH84429] */
  IF ~~ THEN DO ~AddJournalEntry(85195,INFO)
SetGlobal("OHH_hexxatjoined","LOCALS",1)
JoinParty()
~ EXIT
END

IF ~~ THEN BEGIN 7 // from: 4.2
  SAY #84432 /* ~Sounds good, but what will we do the day AFTER tomorrow?~ [OH84432] */
  IF ~~ THEN DO ~AddJournalEntry(85195,INFO)
SetGlobal("OHH_hexxatjoined","LOCALS",1)
JoinParty()
~ EXIT
END

IF ~~ THEN BEGIN 8 // from: 4.3
  SAY #84434 /* ~It could be harder. You could have to do it without me...~ [OH84434] */
  IF ~~ THEN DO ~AddJournalEntry(85195,INFO)
SetGlobal("OHH_hexxatjoined","LOCALS",1)
JoinParty()
~ EXIT
END

IF ~~ THEN BEGIN 9 // from: 0.0
  SAY #84436 /* ~Fine. They went fine. My obligation to L is at an end.~ [OH84436] */
  IF ~~ THEN REPLY #84439 /* ~You're finally free.~ */ GOTO 12
  IF ~~ THEN REPLY #84441 /* ~You don't seem as pleased about that as I might have hoped.~ */ GOTO 1
  IF ~~ THEN REPLY #84443 /* ~Good riddance to bad rubbish.~ */ GOTO 1
END

IF ~~ THEN BEGIN 10 // from: 0.1
  SAY #84448 /* ~The word is... freedom. My obligation to L is concluded.~ [OH84448] */
  IF ~~ THEN REPLY #84450 /* ~This is fantastic news!~ */ GOTO 3
  IF ~~ THEN REPLY #84451 /* ~You don't seem as pleased about that as I might have hoped.~ */ GOTO 1
  IF ~~ THEN REPLY #84453 /* ~Good riddance to bad rubbish.~ */ GOTO 1
END

IF ~~ THEN BEGIN 11 // from: 0.2
  SAY #84456 /* ~It is.~ [OH84456] */
  IF ~~ THEN REPLY #84439 /* ~You're finally free.~ */ GOTO 12
  IF ~~ THEN REPLY #84441 /* ~You don't seem as pleased about that as I might have hoped.~ */ GOTO 1
  IF ~~ THEN REPLY #84443 /* ~Good riddance to bad rubbish.~ */ GOTO 1
END

IF ~~ THEN BEGIN 12 // from: 9.0 11.0
  SAY #84459 /* ~Free, yes... Part of me has dreaded this moment, <CHARNAME>.~ [OH84459] */
  IF ~~ THEN GOTO 1
END

IF ~  Global("OHH_hexxatjoined","LOCALS",1)
OR(2)
AreaCheck("OH7100")
AreaCheck("OH7200")
~ THEN BEGIN 13 // from:
  SAY #99809 /* ~You can't be here without me, <CHARNAME>. Send me away and you send yourself.~ [OH99809] */
  IF ~~ THEN REPLY #99812 /* ~That's the plan.~ */ GOTO 14
  IF ~~ THEN REPLY #99813 /* ~It was all a misunderstanding. You're welcome to stay with me.~ */ DO ~JoinParty()
~ EXIT
END

IF ~~ THEN BEGIN 14 // from: 13.0
  SAY #99810 /* ~Really? We're halfway across the world and that's it, you're finished? I thought you were better than that, <CHARNAME>. If you leave now, you won't be seeing me again.~ [OH99810] */
  IF ~~ THEN REPLY #99814 /* ~I can't think of anything I'd like better. Send me home, Hexxat. I'm done with you.~ */ GOTO 15
  IF ~~ THEN REPLY #99815 /* ~Well, when you put it like that, you make a really convincing case. Let's forget all this and keep moving.~ */ DO ~JoinParty()
~ EXIT
END

IF ~~ THEN BEGIN 15 // from: 14.0
  SAY #99811 /* ~Damn you, <CHARNAME>. I thought there was something more to you.~ [OH99811] */
  IF ~~ THEN DO ~ClearAllActions()
StartCutSceneMode()
StartCutScene("ohhcut11")
~ EXIT
END

IF ~  Global("OHH_hexxatjoined","LOCALS",1)
HappinessLT(Myself,-290)
~ THEN BEGIN 16 // from:
  SAY #86614 /* ~I'm leaving, <CHARNAME>.~ [OH86614] */
  IF ~~ THEN REPLY #86624 /* ~Why would you want to do that?~ */ GOTO 17
  IF ~~ THEN REPLY #86625 /* ~Really?~ */ GOTO 20
  IF ~~ THEN REPLY #86626 /* ~You don't want to do that.~ */ GOTO 19
END

IF ~~ THEN BEGIN 17 // from: 16.0 19.0 20.0
  SAY #86615 /* ~You are too easily distracted. I've business that needs my attention. Your little adventures are using up time better spent on other matters.~ [OH86615] */
  IF ~~ THEN REPLY #86627 /* ~What I'm doing is important, Hexxat. It needs to be done.~ */ GOTO 21
  IF ~~ THEN REPLY #86628 /* ~You're a vampire, Hexxat. You've all the time in the world.~ */ GOTO 18
  IF ~~ THEN REPLY #86629 /* ~Go, then. No one's standing in your way.~ */ GOTO 23
END

IF ~~ THEN BEGIN 18 // from: 17.1
  SAY #86616 /* ~And I'd rather spend it dealing with matters that more directly affect me.~ [OH86616] */
  IF ~~ THEN REPLY #86630 /* ~Is there anything I can say to convince you not to leave?~ */ GOTO 22
  IF ~~ THEN REPLY #86631 /* ~You don't see the value in what we do? None at all?~ */ GOTO 24
  IF ~~ THEN REPLY #86632 /* ~I don't disagree. Let me prove it to you. Stay with me awhile yet.~ */ GOTO 25
END

IF ~~ THEN BEGIN 19 // from: 16.2
  SAY #86617 /* ~In truth, you're right. But you're limiting my options.~ [OH86617] */
  IF ~~ THEN GOTO 17
END

IF ~~ THEN BEGIN 20 // from: 16.1
  SAY #86618 /* ~Really.~ [OH86618] */
  IF ~~ THEN GOTO 17
END

IF ~~ THEN BEGIN 21 // from: 17.0
  SAY #86619 /* ~Not by me, it doesn't.~ [OH86619] */
  IF ~~ THEN REPLY #86633 /* ~Is there anything I can say to convince you not to leave?~ */ GOTO 22
  IF ~~ THEN REPLY #86634 /* ~You don't see the value in what we do? None at all?~ */ GOTO 24
  IF ~~ THEN REPLY #86635 /* ~I know better than to try and change your mind. Go, if that's really what you want to do.~ */ GOTO 23
END

IF ~~ THEN BEGIN 22 // from: 18.0 21.0
  SAY #86620 /* ~It's what you do that counts.~ [OH86620] */
  IF ~~ THEN GOTO 23
END

IF ~~ THEN BEGIN 23 // from: 17.2 21.2 22.0 24.0 25.0
  SAY #86621 /* ~When you're ready to get serious and take on the hard tasks, I'll be at the Copper Coronet.~ [OH86621] */
  IF ~~ THEN DO ~SetGlobal("OHH_hexxatjoined","LOCALS",0)
EscapeAreaMove("AR0406",600,1045,SW)
~ EXIT
END

IF ~~ THEN BEGIN 24 // from: 18.1 21.1
  SAY #86622 /* ~All I see are resources and effort wasted.~ [OH86622] */
  IF ~~ THEN GOTO 23
END

IF ~~ THEN BEGIN 25 // from: 18.2
  SAY #86623 /* ~My mind is made up. I'm going. But I'll be watching you, <CHARNAME>.~ [OH86623] */
  IF ~~ THEN GOTO 23
END

IF ~  Global("OHH_hexxatjoined","LOCALS",1)
~ THEN BEGIN 26 // from:
  SAY #87443 /* ~You would have me leave, <CHARNAME>?~ [OH87443] */
  IF ~~ THEN REPLY #87448 /* ~I think so.~ */ GOTO 30
  IF ~~ THEN REPLY #87449 /* ~I hate to see you leave, but I love to watch you go.~ */ GOTO 27
  IF ~~ THEN REPLY #87450 /* ~I have made my decision. Begone.~ */ GOTO 29
END

IF ~~ THEN BEGIN 27 // from: 26.1
  SAY #87444 /* ~Is there nothing I can do to change your mind? ~ [OH87444] */
  IF ~~ THEN GOTO 28
END

IF ~~ THEN BEGIN 28 // from: 27.0 30.0
  SAY #87445 /* ~I have many... talents... that may be of interest to you.~ [OH87445] */
  IF ~~ THEN REPLY #87451 /* ~I don't think so.~ */ GOTO 29
  IF ~~ THEN REPLY #87452 /* ~A tempting quasi-offer, but my mind is made up. See you around, Hexxat.~ */ GOTO 29
  IF ~~ THEN REPLY #87453 /* ~An intriguing proposal. Very well, you may stay, at least until I've a chance to judge these talents for myself.~ */ DO ~JoinParty()
~ EXIT
END

IF ~~ THEN BEGIN 29 // from: 26.2 28.0 28.1
  SAY #87446 /* ~When you change your mind—and you will—you know where to find me.~ [OH87446] */
  IF ~~ THEN DO ~SetGlobal("OHH_hexxatjoined","LOCALS",0)
EscapeAreaMove("AR0406",600,1045,SW)
~ EXIT
END

IF ~~ THEN BEGIN 30 // from: 26.0
  SAY #87447 /* ~I suggest you think again.~ [OH87447] */
  IF ~~ THEN GOTO 28
END

IF ~  Global("OHH_hexxatjoined","LOCALS",0)
ReputationGT(Player1,18)
~ THEN BEGIN 31 // from:
  SAY #102419 /* ~Hello, <CHARNAME>. If you've come to ask me to rejoin you, the answer is no. I prefer the shadows to the limelight you currently enjoy. Perhaps I'll see you again when things quiet down.~ */
  IF ~~ THEN EXIT
END

IF ~  Global("OHH_hexxatjoined","LOCALS",0)
~ THEN BEGIN 32 // from:
  SAY #87454 /* ~Good <DAYNIGHTALL>, <CHARNAME>. How have you been?~ [OH87454] */
  IF ~~ THEN REPLY #87469 /* ~I would have been better with you at my side. I've missed you.~ */ GOTO 33
  IF ~~ THEN REPLY #87470 /* ~I've been fantastic. You really should have seen me—I was quite, quite remarkable.~ */ GOTO 37
  IF ~~ THEN REPLY #87471 /* ~That's no concern of yours.~ */ GOTO 39
END

IF ~~ THEN BEGIN 33 // from: 32.0 37.0
  SAY #87457 /* ~You'd have me once again?~ [OH87457] */
  IF ~~ THEN REPLY #87472 /* ~I would.~ */ GOTO 36
  IF ~~ THEN REPLY #87473 /* ~Have I had you in the first place? I must have missed it.~ */ GOTO 34
  IF ~~ THEN REPLY #87474 /* ~No. I have done fine without your company and expect to continue doing so.~ */ GOTO 38
END

IF ~~ THEN BEGIN 34 // from: 33.1
  SAY #87458 /* ~If that should ever happen, you won't miss it, <CHARNAME>. Believe me.~ [OH87458] */
  IF ~~ THEN REPLY #87475 /* ~I do.~ */ DO ~SetGlobal("OHH_hexxatjoined","LOCALS",1)
JoinParty()
~ EXIT
  IF ~~ THEN REPLY #87476 /* ~I look forward to it.~ */ GOTO 35
  IF ~~ THEN REPLY #87477 /* ~It won't ever happen.~ */ GOTO 43
END

IF ~~ THEN BEGIN 35 // from: 34.1
  SAY #87459 /* ~Not enough, I think. But you may get there.~ [OH87459] */
  IF ~~ THEN DO ~SetGlobal("OHH_hexxatjoined","LOCALS",1)
JoinParty()
~ EXIT
END

IF ~~ THEN BEGIN 36 // from: 33.0
  SAY #87460 /* ~A predictable turn—but not an unwelcome one.~ [OH87460] */
  IF ~~ THEN DO ~SetGlobal("OHH_hexxatjoined","LOCALS",1)
JoinParty()
~ EXIT
END

IF ~~ THEN BEGIN 37 // from: 32.1
  SAY #87461 /* ~Is that an invitation?~ [OH87461] */
  IF ~~ THEN REPLY #87478 /* ~I believe it is.~ */ GOTO 33
  IF ~~ THEN REPLY #87479 /* ~Just an observation. I've been rather brilliant lately.~ */ GOTO 38
  IF ~~ THEN REPLY #87480 /* ~Not for you.~ */ GOTO 40
END

IF ~~ THEN BEGIN 38 // from: 33.2 37.1
  SAY #87462 /* ~I am delighted to hear it. Now, if you'll excuse me, I've business to attend to elsewhere.~ [OH87462] */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 39 // from: 32.2
  SAY #87463 /* ~We may no longer be professional colleagues. There's no reason we can't still be friends.~ [OH87463] */
  IF ~~ THEN REPLY #87481 /* ~You can never have too many friends.~ */ GOTO 44
  IF ~~ THEN REPLY #87482 /* ~Were we ever friends, Hexxat?~ */ GOTO 41
  IF ~~ THEN REPLY #87483 /* ~I think there is.~ */ GOTO 40
END

IF ~~ THEN BEGIN 40 // from: 37.2 39.2 41.2 42.1
  SAY #87464 /* ~As you wish.~ [OH87464] */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 41 // from: 39.1
  SAY #87465 /* ~We can be whatever you wish.~ [OH87465] */
  IF ~~ THEN REPLY #87484 /* ~A hollow promise, I think.~ */ GOTO 42
  IF ~~ THEN REPLY #87485 /* ~Somehow I doubt that.~ */ GOTO 42
  IF ~~ THEN REPLY #87486 /* ~Then we will be nothing.~ */ GOTO 40
END

IF ~~ THEN BEGIN 42 // from: 41.0 41.1
  SAY #87466 /* ~Try me. I may surprise you.~ [OH87466] */
  IF ~~ THEN REPLY #87487 /* ~Very well. Let's see what surprises you have for me.~ */ DO ~SetGlobal("OHH_hexxatjoined","LOCALS",1)
JoinParty()
~ EXIT
  IF ~~ THEN REPLY #87488 /* ~I don't like surprises.~ */ GOTO 40
END

IF ~~ THEN BEGIN 43 // from: 34.2
  SAY #87467 /* ~That IS a pity. You don't know what you're missing.~ [OH87467] */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 44 // from: 39.0
  SAY #87468 /* ~I'm glad you think so. Now, if you'll excuse me, I've business to attend to elsewhere.~ [OH87468] */
  IF ~~ THEN EXIT
END
