// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : HEXXA25P.DLG
// source   : data/25Dialog.bif
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~HEXXA25P~

IF ~  Global("OHH_hexxatjoined","LOCALS",1)
AreaCheck("OH7300")
~ THEN BEGIN 0 // from:
  SAY #99809 /* ~You can't be here without me, <CHARNAME>. Send me away and you send yourself.~ [OH99809] */
  IF ~~ THEN REPLY #99812 /* ~That's the plan.~ */ GOTO 1
  IF ~~ THEN REPLY #99813 /* ~It was all a misunderstanding. You're welcome to stay with me.~ */ DO ~JoinParty()
~ EXIT
END

IF ~~ THEN BEGIN 1 // from: 0.0
  SAY #99810 /* ~Really? We're halfway across the world and that's it, you're finished? I thought you were better than that, <CHARNAME>. If you leave now, you won't be seeing me again.~ [OH99810] */
  IF ~~ THEN REPLY #99814 /* ~I can't think of anything I'd like better. Send me home, Hexxat. I'm done with you.~ */ GOTO 2
  IF ~~ THEN REPLY #99815 /* ~Well, when you put it like that, you make a really convincing case. Let's forget all this and keep moving.~ */ DO ~JoinParty()
~ EXIT
END

IF ~~ THEN BEGIN 2 // from: 1.0
  SAY #99811 /* ~Damn you, <CHARNAME>. I thought there was something more to you.~ [OH99811] */
  IF ~~ THEN DO ~ClearAllActions()
StartCutSceneMode()
StartCutSceneEx("ohhretrn",FALSE)
~ EXIT
END

IF ~  Global("OHH_hexxatjoined","LOCALS",1)
~ THEN BEGIN 3 // from:
  SAY #87519 /* ~Sending me away now is a mistake, <CHARNAME>.~ [OH87519] */
  IF ~~ THEN REPLY #87546 /* ~You would say that, though, wouldn't you?~ */ GOTO 5
  IF ~~ THEN REPLY #87547 /* ~I don't think so.~ */ GOTO 5
  IF ~~ THEN REPLY #87548 /* ~It's one I'm comfortable making. Begone.~ */ GOTO 4
END

IF ~~ THEN BEGIN 4 // from: 3.2 5.3
  SAY #87520 /* ~So be it. When things go sour, remember you could have had me as an ally.~ [OH87520] */
  IF ~~ THEN DO ~SetGlobal("ohh_hexxatjoined","LOCALS",0)
CreateVisualEffectObject("spdimndr",Myself)
Wait(2)
MoveBetweenAreas("AR4500",[1788.1148],SE)
~ EXIT
END

IF ~~ THEN BEGIN 5 // from: 3.0 3.1
  SAY #87521 /* ~You need my skills, my strength, now more than ever.~ [OH87521] */
  IF ~~ THEN REPLY #87549 /* ~Perhaps you're right. Stay with me, for a while, anyway. I will consider the matter further.~ */ GOTO 10
  IF ~  !Gender(Player1,FEMALE)
~ THEN REPLY #87550 /* ~What if I want more than that?~ */ GOTO 6
  IF ~  Global("HexxatRomanceActive","GLOBAL",2)
~ THEN REPLY #87550 /* ~What if I want more than that?~ */ GOTO 7
  IF ~~ THEN REPLY #87551 /* ~I need no one, Hexxat. If you don't know that by now, you don't know me at all.~ */ GOTO 4
END

IF ~~ THEN BEGIN 6 // from: 5.1
  SAY #87522 /* ~I have nothing more to give.~ [OH87522] */
  IF ~~ THEN REPLY #87552 /* ~I guess I'll have to be satisfied with that, then.~ */ DO ~JoinParty()
~ EXIT
  IF ~~ THEN REPLY #87553 /* ~That's not enough for me. Go, now. Please.~ */ GOTO 8
  IF ~~ THEN REPLY #87554 /* ~Then go. I would look upon you no more.~ */ GOTO 8
END

IF ~~ THEN BEGIN 7 // from: 5.2
  SAY #87523 /* ~It could be yours.~ [OH87523] */
  IF ~~ THEN REPLY #87555 /* ~Then you may stay with me for a time—at least until I discover what I can and cannot have.~ */ GOTO 10
  IF ~~ THEN REPLY #87556 /* ~I'm no gambler, Hexxat.~ */ GOTO 9
  IF ~~ THEN REPLY #87557 /* ~"Could"? I have no use for could. Leave. Now.~ */ GOTO 8
END

IF ~~ THEN BEGIN 8 // from: 6.1 6.2 7.2 9.2 11.1
  SAY #87524 /* ~It's your call, <CHARNAME>. But you're making the wrong one.~ [OH87524] */
  IF ~~ THEN DO ~SetGlobal("ohh_hexxatjoined","LOCALS",0)
CreateVisualEffectObject("spdimndr",Myself)
Wait(2)
MoveBetweenAreas("AR4500",[1788.1148],SE)
~ EXIT
END

IF ~~ THEN BEGIN 9 // from: 7.1
  SAY #87525 /* ~No reward comes without risk.~ [OH87525] */
  IF ~~ THEN REPLY #87558 /* ~All right. Stay with me awhile longer, then.~ */ GOTO 10
  IF ~~ THEN REPLY #87559 /* ~I would risk much for you. Too much, I think.~ */ GOTO 11
  IF ~~ THEN REPLY #87560 /* ~Some rewards aren't worth the risk. Go, get out of my sight.~ */ GOTO 8
END

IF ~~ THEN BEGIN 10 // from: 5.0 7.0 9.0 11.0
  SAY #87526 /* ~You're making the right decision, <CHARNAME>. You won't regret it.~ [OH87526] */
  IF ~~ THEN REPLY #87561 /* ~We shall see.~ */ DO ~JoinParty()
~ EXIT
  IF ~~ THEN REPLY #87562 /* ~I hope you're right.~ */ DO ~JoinParty()
~ EXIT
  IF ~~ THEN REPLY #87563 /* ~I better not.~ */ DO ~JoinParty()
~ EXIT
END

IF ~~ THEN BEGIN 11 // from: 9.1
  SAY #87527 /* ~I will stay with you, then?~ [OH87527] */
  IF ~~ THEN REPLY #87564 /* ~Aye. For now, at least.~ */ GOTO 10
  IF ~~ THEN REPLY #87565 /* ~No. You and I are finished.~ */ GOTO 8
END

IF ~  Global("OHH_hexxatjoined","LOCALS",0)
~ THEN BEGIN 12 // from:
  SAY #87528 /* ~Hello, <CHARNAME>. It is good to see you again.~ [OH87528] */
  IF ~~ THEN REPLY #87566 /* ~And you, Hexxat.~ */ GOTO 13
  IF ~~ THEN REPLY #87567 /* ~I am happy to see you too. I've missed you more than I expected.~ */ GOTO 17
  IF ~~ THEN REPLY #87568 /* ~Would that I could say the same.~ */ GOTO 16
END

IF ~~ THEN BEGIN 13 // from: 12.0 17.0
  SAY #87529 /* ~What have you been up to without me?~ [OH87529] */
  IF ~~ THEN REPLY #87569 /* ~Nothing worth talking about. Things were more exciting with you at my side.~ */ GOTO 18
  IF ~~ THEN REPLY #87570 /* ~That will take some time to tell.~ */ GOTO 14
  IF ~~ THEN REPLY #87571 /* ~That is none of your concern.~ */ GOTO 25
END

IF ~~ THEN BEGIN 14 // from: 13.1 25.1
  SAY #87530 /* ~Time is something I have in abundance these days.~ [OH87530] */
  IF ~~ THEN REPLY #87572 /* ~Perhaps you'd like to spend some of it with me.~ */ GOTO 15
  IF ~~ THEN REPLY #87573 /* ~That must be terribly boring.~ */ GOTO 23
  IF ~~ THEN REPLY #87574 /* ~I shall leave you to it. Farewell, Hexxat.~ */ GOTO 21
END

IF ~~ THEN BEGIN 15 // from: 14.0 18.1 19.0 26.0
  SAY #87531 /* ~I think I would.~ [OH87531] */
  IF ~~ THEN DO ~SetGlobal("OHH_hexxatjoined","LOCALS",1)
JoinParty()
~ EXIT
END

IF ~~ THEN BEGIN 16 // from: 12.2 18.2
  SAY #87532 /* ~Have no worries. You'll not see me long.~ [OH87532] */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 17 // from: 12.1
  SAY #87533 /* ~I pride myself on defying expectations.~ [OH87533] */
  IF ~~ THEN GOTO 13
END

IF ~~ THEN BEGIN 18 // from: 13.0 23.1 24.0 29.1
  SAY #87534 /* ~That sounds like an invitation.~ [OH87534] */
  IF ~~ THEN REPLY #87575 /* ~And if it were?~ */ GOTO 19
  IF ~~ THEN REPLY #87576 /* ~I guess it is. Would you like to join me?~ */ GOTO 15
  IF ~~ THEN REPLY #87577 /* ~It isn't.~ */ GOTO 16
END

IF ~~ THEN BEGIN 19 // from: 18.0
  SAY #87535 /* ~Then I might accept it.~ [OH87535] */
  IF ~~ THEN REPLY #87578 /* ~I'll take the risk. Would you be willing to join me in my travels?~ */ GOTO 15
  IF ~~ THEN REPLY #87579 /* ~"Might"?~ */ GOTO 20
  IF ~~ THEN REPLY #87580 /* ~Play games with someone else, vampire. I've no patience for them.~ */ GOTO 22
END

IF ~~ THEN BEGIN 20 // from: 19.1 26.1 26.2
  SAY #87536 /* ~You've one way to find out.~ [OH87536] */
  IF ~~ THEN REPLY #87581 /* ~Whatever awaits me, I would have you stand beside me.~ */ GOTO 27
  IF ~~ THEN REPLY #87582 /* ~I could use a woman like you, Hexxat. Have you any use for a <PRO_MANWOMAN> like me?~ */ GOTO 28
  IF ~~ THEN REPLY #87583 /* ~I don't care enough to know. Farewell, Hexxat.~ */ GOTO 21
END

IF ~~ THEN BEGIN 21 // from: 14.2 20.2 23.2 25.2
  SAY #87537 /* ~Goodbye, <CHARNAME>.~ [OH87537] */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 22 // from: 19.2 24.2 29.2
  SAY #87538 /* ~Your loss, <CHARNAME>.~ [OH87538] */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 23 // from: 14.1
  SAY #87539 /* ~It has ups and downs. I'm good at entertaining myself.~ [OH87539] */
  IF ~~ THEN REPLY #87584 /* ~You're good at a lot of things.~ */ GOTO 24
  IF ~~ THEN REPLY #87585 /* ~I bet I could entertain you better.~ */ GOTO 18
  IF ~~ THEN REPLY #87586 /* ~Then I shall leave you to it.~ */ GOTO 21
END

IF ~~ THEN BEGIN 24 // from: 23.0
  SAY #87540 /* ~Oh, <CHARNAME>. You have no idea.~ [OH87540] */
  IF ~~ THEN REPLY #87587 /* ~I'd like to get one.~ */ GOTO 18
  IF ~~ THEN REPLY #87588 /* ~Well, now you have to join me.~ */ GOTO 26
  IF ~~ THEN REPLY #87589 /* ~A loss I'm prepared to live with. Farewell, Hexxat.~ */ GOTO 22
END

IF ~~ THEN BEGIN 25 // from: 13.2
  SAY #87541 /* ~You never were one for small talk, were you?~ [OH87541] */
  IF ~~ THEN REPLY #87590 /* ~I've many talents, but casual conversation is not among them.~ */ GOTO 29
  IF ~~ THEN REPLY #87591 /* ~Who has time for small talk?~ */ GOTO 14
  IF ~~ THEN REPLY #87592 /* ~No. Farewell.~ */ GOTO 21
END

IF ~~ THEN BEGIN 26 // from: 24.1 29.0
  SAY #87542 /* ~What makes you think I want to join you?~ [OH87542] */
  IF ~~ THEN REPLY #87593 /* ~I am an optimist. What do you say? Would you like to join me?~ */ GOTO 15
  IF ~~ THEN REPLY #87594 /* ~Who wouldn't?~ */ GOTO 20
  IF ~~ THEN REPLY #87595 /* ~You're saying you don't?~ */ GOTO 20
END

IF ~~ THEN BEGIN 27 // from: 20.0
  SAY #87543 /* ~We'll make a good team.~ [OH87543] */
  IF ~~ THEN DO ~SetGlobal("OHH_hexxatjoined","LOCALS",1)
JoinParty()
~ EXIT
END

IF ~~ THEN BEGIN 28 // from: 20.1
  SAY #87544 /* ~I'm sure I can think of something.~ [OH87544] */
  IF ~~ THEN DO ~SetGlobal("OHH_hexxatjoined","LOCALS",1)
JoinParty()
~ EXIT
END

IF ~~ THEN BEGIN 29 // from: 25.0
  SAY #87545 /* ~Then let's forgo casual and talk of weightier issues.~ [OH87545] */
  IF ~~ THEN REPLY #87596 /* ~Let's forgo conversation altogether. It's actions that define us. You should accompany me on my travels.~ */ GOTO 26
  IF ~~ THEN REPLY #87597 /* ~Indeed. But let's not do it here. I've much to do and little time in which to do it.~ */ GOTO 18
  IF ~~ THEN REPLY #87598 /* ~No. Not with you.~ */ GOTO 22
END
