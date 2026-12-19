// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : OHRSSM01.DLG
// source   : data/Rasaad.bif
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~OHRSSM01~

IF ~  NumberOfTimesTalkedTo(0)
~ THEN BEGIN 0 // from:
  SAY #77533 /* ~Ah, my head...~ */
  IF ~~ THEN REPLY #77534 /* ~What just happened here?~ */ GOTO 1
  IF ~~ THEN REPLY #77535 /* ~Are you all right?~ */ GOTO 3
  IF ~~ THEN REPLY #77536 /* ~You're lucky you're still alive, monk.~ */ GOTO 7
END

IF ~~ THEN BEGIN 1 // from: 0.0
  SAY #77537 /* ~Base betrayal, that's what happened here.~ */
  IF ~~ THEN REPLY #77538 /* ~You were fighting one of your own.~ */ GOTO 2
END

IF ~~ THEN BEGIN 2 // from: 1.0
  SAY #77539 /* ~He WAS one of our own, but no longer.~ */
  IF ~~ THEN REPLY #77540 /* ~Who are you?~ */ GOTO 7
END

IF ~~ THEN BEGIN 3 // from: 0.1
  SAY #77541 /* ~I'll be fine, no thanks to that traitor Rasaad.~ */
  IF ~~ THEN REPLY #77542 /* ~The one you fought?~ */ GOTO 4
  IF ~~ THEN REPLY #77543 /* ~If that's the name of the man you were fighting, you should thank him for sparing your life.~ */ GOTO 5
END

IF ~~ THEN BEGIN 4 // from: 3.0
  SAY #77544 /* ~Rasaad yn Bashir. He was one of our order, but no longer.~ */
  IF ~~ THEN REPLY #77545 /* ~What happened?~ */ GOTO 7
  IF ~~ THEN REPLY #77546 /* ~You win some and you lose some. Good luck in your future ventures.~ */ DO ~SetGlobal("OHRCUT01","AR2000",2)
~ EXIT
  IF ~~ THEN REPLY #77547 /* ~Given the ease with which he dealt with you, I can see why.~ */ GOTO 6
END

IF ~~ THEN BEGIN 5 // from: 3.1
  SAY #77548 /* ~I'll show that traitor the same gratitude he's shown our order.~ */
  IF ~~ THEN REPLY #77549 /* ~Which order is that?~ */ GOTO 7
END

IF ~~ THEN BEGIN 6 // from: 4.2
  SAY #79360 /* ~He was the greatest of our number. I didn't want to believe he turned, but...~ */
  IF ~~ THEN REPLY #79361 /* ~What led to the attack?~ */ GOTO 9
  IF ~~ THEN REPLY #79362 /* ~A concussion is pretty damning evidence.~ */ EXTERN ~OHRTREYA~ 1
  IF ~~ THEN REPLY #79363 /* ~You're still breathing. There are worse people whose wrath you could face.~ */ EXTERN ~OHRTREYA~ 0
END

IF ~~ THEN BEGIN 7 // from: 0.2 2.0 4.0 5.0
  SAY #77550 /* ~We are members of the Sun Soul order, worshippers of the Moonmaiden, Selûne.~ */
  IF ~~ THEN REPLY #77551 /* ~Go on.~ */ GOTO 12
  IF ~~ THEN REPLY #77552 /* ~And the one you were fighting?~ */ GOTO 8
  IF ~~ THEN REPLY #77553 /* ~Tell me more of this Selûne.~ */ GOTO 32
END

IF ~~ THEN BEGIN 8 // from: 7.1
  SAY #77554 /* ~Rasaad yn Bashir. A great monk once. I would never have believed he could turn on the order had I not fallen victim to his wrath.~ */
  IF ~~ THEN REPLY #77555 /* ~What led to the attack?~ */ GOTO 9
  IF ~~ THEN REPLY #77556 /* ~A concussion is pretty damning evidence.~ */ EXTERN ~OHRTREYA~ 1
  IF ~~ THEN REPLY #77557 /* ~You're still breathing. There are worse people whose wrath you could face.~ */ EXTERN ~OHRTREYA~ 0
END

IF ~~ THEN BEGIN 9 // from: 6.0 8.0
  SAY #77566 /* ~Rasaad has been absent from services these past few weeks. At first, we feared he'd fallen victim to the Dark Moon order. Then rumors began to swirl...~ */
  IF ~~ THEN REPLY #77567 /* ~Rumors?~ */ GOTO 10
  IF ~~ THEN REPLY #77568 /* ~Let me guess—he'd fallen in love with a member of the Dark Moon order. Together they embarked on a passionate love affair that would unite two religions... or destroy them.~ */ EXTERN ~OHRTREYA~ 2
  IF ~~ THEN REPLY #77569 /* ~It was more than rumors that led brother to raise hand to brother.~ */ GOTO 10
END

IF ~~ THEN BEGIN 10 // from: 9.0 9.2
  SAY #77574 /* ~Recently, a new cult has formed, led by a man named Collus Darathon. He preaches the Dark Moon heresy: that our mistress Selûne and Shar of the Dark Moon are two aspects of the same goddess.~ */
  IF ~~ THEN REPLY #77575 /* ~And Rasaad took up the heresy.~ */ GOTO 11
END

IF ~~ THEN BEGIN 11 // from: 10.0
  SAY #77576 /* ~My bruises are testament to it. When we approached him and asked him to return to the temple, he attacked.~ */
  IF ~~ THEN REPLY #77577 /* ~He has adopted a false religion. Everyone knows Shar is a goddess of darkness; Selûne, light.~ */ GOTO 13
  IF ~~ THEN REPLY #77578 /* ~An overreaction, to be sure, but I'm intrigued by this heresy. Shar and Selûne, one and the same? It's an interesting notion.~ */ GOTO 14
  IF ~~ THEN REPLY #77579 /* ~Hm. Well, in my experience, the affairs of the gods are best left alone. I wish you good fortune on your future endeavors.~ */ DO ~SetGlobal("OHRCUT01","AR2000",2)
~ EXIT
END

IF ~~ THEN BEGIN 12 // from: 7.0
  SAY #77580 /* ~Recently, a new cult has broken off from our rivals within the Order of the Dark Moon, led by a man named Collus Darathon. He preaches the Dark Moon heresy: that our mistress Selûne and Shar of the Dark Moon are two aspects of the same goddess.~ */
  IF ~~ THEN REPLY #77581 /* ~What nonsense. One is a goddess of darkness; the other, light.~ */ GOTO 13
  IF ~~ THEN REPLY #77582 /* ~An interesting notion.~ */ GOTO 14
  IF ~~ THEN REPLY #77583 /* ~The affairs of the gods are of no interest to me. I wish you good fortune on your future endeavors.~ */ DO ~SetGlobal("OHRCUT01","AR2000",2)
~ EXIT
END

IF ~~ THEN BEGIN 13 // from: 11.0 12.0
  SAY #77584 /* ~Would that Rasaad saw things as clearly as you.~ */
  IF ~~ THEN REPLY #77585 /* ~I'm sure he'll learn the error of his ways in due course. Farewell.~ */ DO ~SetGlobal("OHRCUT01","AR2000",2)
~ EXIT
END

IF ~~ THEN BEGIN 14 // from: 11.1 12.1
  SAY #77586 /* ~An interesting notion, and a dangerous one. Followers of both Shar of the shadows and the Moonmaiden Selûne flock to his false religion.~ */
  IF ~~ THEN REPLY #77587 /* ~Perhaps this new twin goddess offers something Shar and Selûne can't.~ */ GOTO 15
  IF ~~ THEN REPLY #77588 /* ~That can't be going over well.~ */ GOTO 30
  IF ~~ THEN REPLY #77589 /* ~I can see how that's a major concern for Shar and Selûne, but not for me. Farewell.~ */ DO ~SetGlobal("OHRCUT01","AR2000",2)
~ EXIT
END

IF ~~ THEN BEGIN 15 // from: 14.0
  SAY #77590 /* ~Many will choose a comfortable lie to an unpleasant truth—but the truth remains unchanged.~ */
  IF ~~ THEN REPLY #77591 /* ~That might satisfy one who believes they have all the answers. It's a different story for one who has only questions.~ */ GOTO 18
  IF ~~ THEN REPLY #77592 /* ~Nothing wrong with a little comfort.~ */ GOTO 16
  IF ~~ THEN REPLY #77593 /* ~I can tell you enjoy discussing philosophy. If your goddess smiles upon you, you may find someone who shares your passions soon. I'm not that person. Good evening.~ */ DO ~SetGlobal("OHRCUT01","AR2000",2)
~ EXIT
END

IF ~~ THEN BEGIN 16 // from: 15.1
  SAY #77594 /* ~The only true comfort comes from service to the Moonmaiden.~ */
  IF ~~ THEN REPLY #77595 /* ~I'll take your word for it.~ */ DO ~SetGlobal("OHRCUT01","AR2000",2)
~ EXIT
  IF ~~ THEN REPLY #77596 /* ~Spoken like someone who's never slept between silk sheets on a good mattress. I'll take lounging in a good bed over the comfort of service any day.~ */ GOTO 17
END

IF ~~ THEN BEGIN 17 // from: 16.1
  SAY #77597 /* ~With Selûne's grace, you will discover the error of your ways.~ */
  IF ~~ THEN REPLY #77598 /* ~She can keep her grace. I'll keep my bed.~ */ DO ~SetGlobal("OHRCUT01","AR2000",2)
~ EXIT
END

IF ~~ THEN BEGIN 18 // from: 15.0
  SAY #77599 /* ~Selûne has the answers to all questions, for those who are willing to hear them.~ */
  IF ~~ THEN REPLY #77600 /* ~Yet your friend has chosen heresy.~ */ GOTO 29
  IF ~~ THEN REPLY #77601 /* ~She has answers to all questions, as most gods do. Whether those answers are correct is another matter.~ */ GOTO 19
  IF ~~ THEN REPLY #77602 /* ~There are none so deaf as those who will not hear.~ */ GOTO 20
END

IF ~~ THEN BEGIN 19 // from: 18.1
  SAY #77603 /* ~With Selûne's grace, you will discover the error of your ways.~ */
  IF ~~ THEN REPLY #77604 /* ~I'm sure she'll have plenty of opportunities to show me the light.~ */ DO ~SetGlobal("OHRCUT01","AR2000",2)
~ EXIT
END

IF ~~ THEN BEGIN 20 // from: 18.2
  SAY #77605 /* ~You speak the truth.~ */
  IF ~~ THEN REPLY #77606 /* ~I'm sorry, I can't hear you.~ */ GOTO 21
  IF ~~ THEN REPLY #77607 /* ~I try. And the truth is, I've got to go.~ */ DO ~SetGlobal("OHRCUT01","AR2000",2)
~ EXIT
  IF ~  CheckStatGT(Player1,13,STR)
CheckStatGT(Player1,13,CHR)
~ THEN REPLY #77608 /* ~I do. And the truth is, you and your goddess bore me.~ */ GOTO 25
  IF ~  OR(2)
CheckStatLT(Player1,14,STR)
CheckStatLT(Player1,14,CHR)
~ THEN REPLY #77608 /* ~I do. And the truth is, you and your goddess bore me.~ */ GOTO 24
END

IF ~~ THEN BEGIN 21 // from: 20.0
  SAY #77609 /* ~I said—~ */
  IF ~~ THEN REPLY #77610 /* ~WHAT? COULD YOU SPEAK UP? I CAN'T HEAR A WORD YOU'RE SAYING.~ */ GOTO 22
  IF ~~ THEN REPLY #77611 /* ~No, pay attention. I. Can't. Hear. You.~ */ GOTO 23
END

IF ~~ THEN BEGIN 22 // from: 21.0
  SAY #77612 /* ~WHAT I SAID WAS—~ */
  IF ~~ THEN REPLY #77613 /* ~SORRY, I CAN SEE YOUR LIPS MOVING, BUT I CAN'T HEAR A WORD YOU'RE SAYING.~ */ GOTO 25
  IF ~~ THEN REPLY #77614 /* ~Oh, for pity's sake, it was a joke, you twit. I can't abide those with no sense of humor. Begone.~ */ DO ~SetGlobal("OHRCUT01","AR2000",2)
~ EXIT
END

IF ~~ THEN BEGIN 23 // from: 21.1
  SAY #77615 /* ~You should not make light of faith. These are serious matters worthy of serious consideration.~ */
  IF ~~ THEN REPLY #77616 /* ~For some, perhaps. Not for me.~ */ DO ~SetGlobal("OHRCUT01","AR2000",2)
~ EXIT
  IF ~~ THEN REPLY #77617 /* ~I'd have thought Selûne would appreciate people making light of things. Get it? Making LIGHT? ~ */ GOTO 24
END

IF ~~ THEN BEGIN 24 // from: 20.3 23.1
  SAY #77618 /* ~You tread dangerous ground, <PRO_RACE>. Selûne is not to be mocked.~ */
  IF ~  CheckStatGT(Player1,13,STR)
CheckStatGT(Player1,13,CHR)
~ THEN REPLY #77619 /* ~For a follower of a light goddess, you're not very bright, are you? Get it? Light goddess? Bright?~ */ GOTO 25
  IF ~  OR(2)
CheckStatLT(Player1,14,STR)
CheckStatLT(Player1,14,CHR)
~ THEN REPLY #77619 /* ~For a follower of a light goddess, you're not very bright, are you? Get it? Light goddess? Bright?~ */ GOTO 26
  IF ~  CheckStatGT(Player1,13,STR)
CheckStatGT(Player1,13,CHR)
~ THEN REPLY #77620 /* ~Are you sure?~ */ GOTO 25
  IF ~  OR(2)
CheckStatLT(Player1,14,STR)
CheckStatLT(Player1,14,CHR)
~ THEN REPLY #77620 /* ~Are you sure?~ */ GOTO 27
  IF ~~ THEN REPLY #77621 /* ~Forgive me. I should not have mocked your goddess.~ */ GOTO 28
END

IF ~~ THEN BEGIN 25 // from: 20.2 22.0 24.0 24.2
  SAY #77622 /* ~Insolent <PRO_RACE>. I'll waste no more time with you.~ */
  IF ~~ THEN DO ~SetGlobal("OHRCUT01","AR2000",2)
~ EXIT
END

IF ~~ THEN BEGIN 26 // from: 24.1
  SAY #77623 /* ~I may not be bright, but I'll still teach you a lesson, <PRO_RACE>!~ */
  IF ~~ THEN DO ~SetGlobal("OHRCUT01","AR2000",2)
Enemy()
ActionOverride("OHRTREYA",EscapeArea())
~ EXIT
END

IF ~~ THEN BEGIN 27 // from: 24.3
  SAY #77624 /* ~Your insolence has earned you this beating, <PRO_RACE>.~ */
  IF ~~ THEN DO ~SetGlobal("OHRCUT01","AR2000",2)
Enemy()
ActionOverride("OHRTREYA",EscapeArea())
~ EXIT
END

IF ~~ THEN BEGIN 28 // from: 24.4
  SAY #77625 /* ~Apology accepted. Selûne is a merciful goddess.~ */
  IF ~~ THEN REPLY #77626 /* ~I'll leave you to her, then.~ */ DO ~SetGlobal("OHRCUT01","AR2000",2)
~ EXIT
  IF ~~ THEN REPLY #77627 /* ~Tell me more about her.~ */ GOTO 32
END

IF ~~ THEN BEGIN 29 // from: 18.0
  SAY #77628 /* ~I cannot explain what happened to Rasaad. Those who are true to either Selûne or Shar oppose Darathon. The followers of the Dark Moon have been ruthless in tracking down and killing all who believe the heresy. We gave Rasaad a chance to explain himself—we'll not make that mistake again.~ */
  IF ~~ THEN REPLY #77629 /* ~Well, good luck with your quest. Judging from your success so far, I'd say you're going to need it.~ */ DO ~SetGlobal("OHRCUT01","AR2000",2)
~ EXIT
  IF ~~ THEN REPLY #77630 /* ~You should count yourself fortunate you're still alive to make another mistake.~ */ GOTO 31
END

IF ~~ THEN BEGIN 30 // from: 14.1 33.2 36.0
  SAY #77631 /* ~The followers of the Dark Moon have been ruthless in tracking down and killing all who promote the heresy. We should have been as vigilant in ending the threat. Instead, we gave Rasaad a chance to explain himself. We'll not make that mistake again. ~ */
  IF ~~ THEN REPLY #77632 /* ~Well, best of luck with your quest. Judging from your success so far, I'd say you're going to need it.~ */ DO ~SetGlobal("OHRCUT01","AR2000",2)
~ EXIT
  IF ~~ THEN REPLY #77633 /* ~You should count yourself fortunate you're still alive to make another mistake.~ */ GOTO 31
END

IF ~~ THEN BEGIN 31 // from: 29.1 30.1
  SAY #77634 /* ~You may be right about that. But we learn from our errors—as Rasaad will learn from his.~ */
  IF ~~ THEN DO ~SetGlobal("OHRCUT01","AR2000",2)
~ EXIT
END

IF ~~ THEN BEGIN 32 // from: 7.2 28.1
  SAY #77635 /* ~With pleasure. The Order of the Sun Soul was founded in the time of ancient Netheril. Then it was called the Brotherhood of the Sun.~ */
  IF ~~ THEN REPLY #77636 /* ~Please, go on.~ */ GOTO 33
  IF ~~ THEN REPLY #77637 /* ~I've made a terrible mistake. I don't know what possessed me to ask a monk about his goddess, but it'll not keep me around to listen to it. Farewell.~ */ DO ~SetGlobal("OHRCUT01","AR2000",2)
~ EXIT
END

IF ~~ THEN BEGIN 33 // from: 32.0
  SAY #77638 /* ~We follow the Precepts of Incandescence, a code of conduct that aligns with the principles of the three deities most commonly worshipped within the order: Lathander, Sune, and Selûne.~ */
  IF ~~ THEN REPLY #77639 /* ~I gather you worship Selûne.~ */ GOTO 34
  IF ~~ THEN REPLY #77640 /* ~That is the exact opposite of interesting. Goodbye.~ */ DO ~SetGlobal("OHRCUT01","AR2000",2)
~ EXIT
  IF ~~ THEN REPLY #77641 /* ~And now some turn to the Dark Moon heresy.~ */ GOTO 30
END

IF ~~ THEN BEGIN 34 // from: 33.0
  SAY #77642 /* ~Many of my sect revere the Moonmaiden.~ */
  IF ~~ THEN GOTO 36
  IF ~  IfValidForPartyDialogue("VICONIA")
~ THEN EXTERN ~VICONIJ~ 201
END

IF ~~ THEN BEGIN 35 // from:
  SAY #77644 /* ~You are drow; naturally, you cling to the shadows.~ */
  IF ~~ THEN EXTERN ~VICONIJ~ 406
END

IF ~~ THEN BEGIN 36 // from: 34.0
  SAY #77645 /* ~Now I and my brothers are under attack, not just from our traditional enemies but a new cult led by a man named Collus Darathon. He preaches the Dark Moon heresy—that Selûne and Shar, the Lady of Loss, are aspects of a single deity.~ */
  IF ~~ THEN GOTO 30
END
