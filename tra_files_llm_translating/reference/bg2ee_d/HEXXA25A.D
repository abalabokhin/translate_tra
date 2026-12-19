// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : HEXXA25A.DLG
// source   : data/25Dialog.bif
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~HEXXA25A~

IF ~  Global("OHH_HexxatSummoned","GLOBAL",0)
~ THEN BEGIN 0 // from:
  SAY #87528 /* ~Hello, <CHARNAME>. It is good to see you again.~ [OH87528] */
  IF ~~ THEN REPLY #87566 /* ~And you, Hexxat.~ */ GOTO 12
  IF ~~ THEN REPLY #87567 /* ~I am happy to see you too. I've missed you more than I expected.~ */ GOTO 16
  IF ~~ THEN REPLY #87568 /* ~Would that I could say the same.~ */ GOTO 15
END

IF ~  Global("OHH_HexxatSummoned","GLOBAL",1)
~ THEN BEGIN 1 // from:
  SAY #86590 /* ~<CHARNAME>. Where is it you've brought me to now?~ [OH86590] */
  IF ~~ THEN REPLY #86591 /* ~It's where you go next that's important.~ */ DO ~SetGlobal("OHH_HexxatSummoned","GLOBAL",2)
~ GOTO 4
  IF ~~ THEN REPLY #86592 /* ~My home away from home.~ */ DO ~SetGlobal("OHH_HexxatSummoned","GLOBAL",2)
~ GOTO 3
  IF ~~ THEN REPLY #86593 /* ~It's called a pocket plane.~ */ DO ~SetGlobal("OHH_HexxatSummoned","GLOBAL",2)
~ GOTO 11
END

IF ~  Global("OHH_HexxatSummoned","GLOBAL",2)
~ THEN BEGIN 2 // from: 3.0
  SAY #87501 /* ~Time heals all wounds, or so they say. But let's not dwell on the past. What do you need from me?~ [OH87501] */
  IF ~~ THEN REPLY #86604 /* ~Come with me.~ */ GOTO 10
  IF ~~ THEN REPLY #86605 /* ~Wait here until I have need of you.~ */ GOTO 7
END

IF ~~ THEN BEGIN 3 // from: 1.1
  SAY #86594 /* ~You have a home?~ [OH86594] */
  IF ~~ THEN REPLY #86595 /* ~Not since Gorion was murdered. That seems so long ago now... I've hardly thought of him these past weeks.~ */ GOTO 2
  IF ~~ THEN REPLY #86596 /* ~Well, no, but look at this place—do you really think I want to call it home?~ */ GOTO 4
  IF ~~ THEN REPLY #86597 /* ~It's a figure of speech.~ */ GOTO 4
END

IF ~~ THEN BEGIN 4 // from: 1.0 3.1 3.2
  SAY #86598 /* ~Fair enough. ~ [OH86598] */
  IF ~~ THEN GOTO 5
END

IF ~~ THEN BEGIN 5 // from: 4.0 11.0
  SAY #86599 /* ~Why have you summoned me?~ [OH86599] */
  IF ~~ THEN REPLY #86600 /* ~I have need of your talents.~ */ GOTO 6
  IF ~~ THEN REPLY #86601 /* ~I've missed your company.~ */ GOTO 8
  IF ~~ THEN REPLY #86602 /* ~I'm about to embark on a great adventure. I'd have you join me.~ */ GOTO 6
END

IF ~~ THEN BEGIN 6 // from: 5.0 5.2 8.0 8.2
  SAY #86603 /* ~No surprises there. What would you have me do?~ [OH86603] */
  IF ~~ THEN REPLY #86604 /* ~Come with me.~ */ GOTO 10
  IF ~~ THEN REPLY #86605 /* ~Wait here until I have need of you.~ */ GOTO 7
END

IF ~~ THEN BEGIN 7 // from: 2.1 6.1 9.1
  SAY #86606 /* ~I'm not accustomed to waiting on others, <CHARNAME>. For you, I'll make an exception.~ [OH86606] */
  IF ~~ THEN DO ~MoveToPointNoInterrupt([1788.1148])
Face(SE)
~ EXIT
END

IF ~~ THEN BEGIN 8 // from: 5.1
  SAY #86607 /* ~Ever the flatterer. Why am I really here?~ [OH86607] */
  IF ~~ THEN REPLY #86608 /* ~Acid wit and all, I really have missed you, Hexxat. But I also have need of your skills.~ */ GOTO 6
  IF ~~ THEN REPLY #86609 /* ~Would you believe I'm about to embark on a great adventure and destiny has bound us together?~ */ GOTO 9
  IF ~~ THEN REPLY #86610 /* ~I could use a woman of your talents on the adventure I'm about to embark upon.~ */ GOTO 6
END

IF ~~ THEN BEGIN 9 // from: 8.1
  SAY #86611 /* ~I'd rather not, so let's skip reasons and get to the heart of the matter. What would you have me do?~ [OH86611] */
  IF ~~ THEN REPLY #86604 /* ~Come with me.~ */ GOTO 10
  IF ~~ THEN REPLY #86605 /* ~Wait here until I have need of you.~ */ GOTO 7
END

IF ~~ THEN BEGIN 10 // from: 2.0 6.0 9.0
  SAY #9749 /* ~As you wish.~ */
  IF ~~ THEN DO ~SetGlobal("OHH_HexxatSummoned","GLOBAL",2)
SetGlobal("OHH_hexxatjoined","LOCALS",1)
JoinParty()
~ EXIT
END

IF ~~ THEN BEGIN 11 // from: 1.2
  SAY #86612 /* ~Looks like someone's pocket needs turning out.~ [OH86612] */
  IF ~~ THEN GOTO 5
END

IF ~~ THEN BEGIN 12 // from: 0.0 16.0
  SAY #87529 /* ~What have you been up to without me?~ [OH87529] */
  IF ~~ THEN REPLY #87569 /* ~Nothing worth talking about. Things were more exciting with you at my side.~ */ GOTO 17
  IF ~~ THEN REPLY #87570 /* ~That will take some time to tell.~ */ GOTO 13
  IF ~~ THEN REPLY #87571 /* ~That is none of your concern.~ */ GOTO 24
END

IF ~~ THEN BEGIN 13 // from: 12.1 24.1
  SAY #87530 /* ~Time is something I have in abundance these days.~ [OH87530] */
  IF ~~ THEN REPLY #87572 /* ~Perhaps you'd like to spend some of it with me.~ */ GOTO 14
  IF ~~ THEN REPLY #87573 /* ~That must be terribly boring.~ */ GOTO 22
  IF ~~ THEN REPLY #87574 /* ~I shall leave you to it. Farewell, Hexxat.~ */ GOTO 20
END

IF ~~ THEN BEGIN 14 // from: 13.0 17.1 18.0 25.0
  SAY #87531 /* ~I think I would.~ [OH87531] */
  IF ~~ THEN DO ~SetGlobal("OHH_HexxatSummoned","GLOBAL",2)
SetGlobal("OHH_hexxatjoined","LOCALS",1)
JoinParty()
~ EXIT
END

IF ~~ THEN BEGIN 15 // from: 0.2 17.2
  SAY #87532 /* ~Have no worries. You'll not see me long.~ [OH87532] */
  IF ~~ THEN DO ~EscapeArea()
~ EXIT
END

IF ~~ THEN BEGIN 16 // from: 0.1
  SAY #87533 /* ~I pride myself on defying expectations.~ [OH87533] */
  IF ~~ THEN GOTO 12
END

IF ~~ THEN BEGIN 17 // from: 12.0 22.1 23.0 28.1
  SAY #87534 /* ~That sounds like an invitation.~ [OH87534] */
  IF ~~ THEN REPLY #87575 /* ~And if it were?~ */ GOTO 18
  IF ~~ THEN REPLY #87576 /* ~I guess it is. Would you like to join me?~ */ GOTO 14
  IF ~~ THEN REPLY #87577 /* ~It isn't.~ */ GOTO 15
END

IF ~~ THEN BEGIN 18 // from: 17.0
  SAY #87535 /* ~Then I might accept it.~ [OH87535] */
  IF ~~ THEN REPLY #87578 /* ~I'll take the risk. Would you be willing to join me in my travels?~ */ GOTO 14
  IF ~~ THEN REPLY #87579 /* ~"Might"?~ */ GOTO 19
  IF ~~ THEN REPLY #87580 /* ~Play games with someone else, vampire. I've no patience for them.~ */ GOTO 21
END

IF ~~ THEN BEGIN 19 // from: 18.1 25.1 25.2
  SAY #87536 /* ~You've one way to find out.~ [OH87536] */
  IF ~~ THEN REPLY #87581 /* ~Whatever awaits me, I would have you stand beside me.~ */ GOTO 26
  IF ~~ THEN REPLY #87582 /* ~I could use a woman like you, Hexxat. Have you any use for a <PRO_MANWOMAN> like me?~ */ GOTO 27
  IF ~~ THEN REPLY #87583 /* ~I don't care enough to know. Farewell, Hexxat.~ */ GOTO 20
END

IF ~~ THEN BEGIN 20 // from: 13.2 19.2 22.2 24.2
  SAY #87537 /* ~Goodbye, <CHARNAME>.~ [OH87537] */
  IF ~~ THEN DO ~MoveToPointNoInterrupt([1788.1148])
Face(SE)
~ EXIT
END

IF ~~ THEN BEGIN 21 // from: 18.2 23.2 28.2
  SAY #87538 /* ~Your loss, <CHARNAME>.~ [OH87538] */
  IF ~~ THEN DO ~MoveToPointNoInterrupt([1788.1148])
Face(SE)
~ EXIT
END

IF ~~ THEN BEGIN 22 // from: 13.1
  SAY #87539 /* ~It has ups and downs. I'm good at entertaining myself.~ [OH87539] */
  IF ~~ THEN REPLY #87584 /* ~You're good at a lot of things.~ */ GOTO 23
  IF ~~ THEN REPLY #87585 /* ~I bet I could entertain you better.~ */ GOTO 17
  IF ~~ THEN REPLY #87586 /* ~Then I shall leave you to it.~ */ GOTO 20
END

IF ~~ THEN BEGIN 23 // from: 22.0
  SAY #87540 /* ~Oh, <CHARNAME>. You have no idea.~ [OH87540] */
  IF ~~ THEN REPLY #87587 /* ~I'd like to get one.~ */ GOTO 17
  IF ~~ THEN REPLY #87588 /* ~Well, now you have to join me.~ */ GOTO 25
  IF ~~ THEN REPLY #87589 /* ~A loss I'm prepared to live with. Farewell, Hexxat.~ */ GOTO 21
END

IF ~~ THEN BEGIN 24 // from: 12.2
  SAY #87541 /* ~You never were one for small talk, were you?~ [OH87541] */
  IF ~~ THEN REPLY #87590 /* ~I've many talents, but casual conversation is not among them.~ */ GOTO 28
  IF ~~ THEN REPLY #87591 /* ~Who has time for small talk?~ */ GOTO 13
  IF ~~ THEN REPLY #87592 /* ~No. Farewell.~ */ GOTO 20
END

IF ~~ THEN BEGIN 25 // from: 23.1 28.0
  SAY #87542 /* ~What makes you think I want to join you?~ [OH87542] */
  IF ~~ THEN REPLY #87593 /* ~I am an optimist. What do you say? Would you like to join me?~ */ GOTO 14
  IF ~~ THEN REPLY #87594 /* ~Who wouldn't?~ */ GOTO 19
  IF ~~ THEN REPLY #87595 /* ~You're saying you don't?~ */ GOTO 19
END

IF ~~ THEN BEGIN 26 // from: 19.0
  SAY #87543 /* ~We'll make a good team.~ [OH87543] */
  IF ~~ THEN DO ~SetGlobal("OHH_HexxatSummoned","GLOBAL",2)
SetGlobal("OHH_hexxatjoined","LOCALS",1)
JoinParty()
~ EXIT
END

IF ~~ THEN BEGIN 27 // from: 19.1
  SAY #87544 /* ~I'm sure I can think of something.~ [OH87544] */
  IF ~~ THEN DO ~SetGlobal("OHH_HexxatSummoned","GLOBAL",2)
SetGlobal("OHH_hexxatjoined","LOCALS",1)
JoinParty()
~ EXIT
END

IF ~~ THEN BEGIN 28 // from: 24.0
  SAY #87545 /* ~Then let's forgo casual and talk of weightier issues.~ [OH87545] */
  IF ~~ THEN REPLY #87596 /* ~Let's forgo conversation altogether. It's actions that define us. You should accompany me on my travels.~ */ GOTO 25
  IF ~~ THEN REPLY #87597 /* ~Indeed. But let's not do it here. I've much to do and little time in which to do it.~ */ GOTO 17
  IF ~~ THEN REPLY #87598 /* ~No. Not with you.~ */ GOTO 21
END
