// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : OHRSAHAN.DLG
// source   : data/Rasaad.bif
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~OHRSAHAN~

IF ~~ THEN BEGIN 0 // from:
  SAY #78457 /* ~We are the Tears of Selûne. We will avenge our fallen brothers and sisters.~ [OH78457] */
  IF ~~ THEN EXTERN ~RASAADJ~ 404
END

IF ~~ THEN BEGIN 1 // from:
  SAY #78470 /* ~You mock our fallen brothers and sisters?~ [OH78470] */
  IF ~~ THEN REPLY #78471 /* ~I would never mock the dead. You accuse my friend of a grave crime. Where is your evidence?~ */ EXTERN ~OHRSSCAR~ 7
  IF ~~ THEN REPLY #78472 /* ~No, no, you misunderstand. I'm mocking you.~ */ EXTERN ~OHRSSCAR~ 13
  IF ~~ THEN REPLY #78473 /* ~Sometimes you've just got to laugh. No, not laugh. The other thing. Die in agony.~ */ EXTERN ~OHRSSCAR~ 14
END

IF ~~ THEN BEGIN 2 // from:
  SAY #78483 /* ~The Moonmaiden weeps for her fallen servants.~ [OH78483] */
  IF ~~ THEN EXTERN ~RASAADJ~ 409
END

IF ~~ THEN BEGIN 3 // from:
  SAY #78489 /* ~You threaten us, <PRO_RACE>?~ [OH78489] */
  IF ~~ THEN REPLY #78490 /* ~And if I do?~ */ EXTERN ~RASAADJ~ 410
  IF ~~ THEN REPLY #78491 /* ~I'll do more than threaten, you sniveling wretch.~ */ EXTERN ~OHRSSCAR~ 15
END

IF ~~ THEN BEGIN 4 // from:
  SAY #78542 /* ~Perhaps they are right, Sixscar. Rasaad was the best of us once.~ [OH78542] */
  IF ~~ THEN EXTERN ~OHRSSCAR~ 21
  IF ~  IfValidForPartyDialogue("VICONIA")
~ THEN EXTERN ~VICONIJ~ 271
END

IF ~~ THEN BEGIN 5 // from:
  SAY #78580 /* ~Sixscar! You cannot mean to attack one of your own.~ [OH78580] */
  IF ~~ THEN EXTERN ~OHRSSCAR~ 29
END

IF ~~ THEN BEGIN 6 // from:
  SAY #78617 /* ~Then why did he flee from us?~ [OH78617] */
  IF ~~ THEN REPLY #78618 /* ~He seeks to infiltrate the Dark Moon heretics. But he could not tell anyone in the Sun Soul that, for fear of discovery.~ */ GOTO 7
  IF ~~ THEN REPLY #78619 /* ~Did he flee from you? Were you there?~ */ GOTO 10
  IF ~~ THEN REPLY #78620 /* ~I really couldn't say. Personally, I would've killed you.~ */ EXTERN ~OHRSSCAR~ 65
END

IF ~~ THEN BEGIN 7 // from: 6.0
  SAY #78621 /* ~He would deceive his friends to gain the trust of his enemies?~ [OH78621] */
  IF ~~ THEN REPLY #78622 /* ~You finally understand.~ */ EXTERN ~OHRSSCAR~ 41
END

IF ~~ THEN BEGIN 8 // from:
  SAY #78625 /* ~Why, Rasaad? Surely there are better ways than this to root out the heretics. What could possibly possess you to forsake your vows?~ [OH78625] */
  IF ~~ THEN REPLY #78626 /* ~He seeks to avenge his brother.~ */ GOTO 14
  IF ~~ THEN REPLY #78627 /* ~Nothing, you idiot. That's what I've been trying to tell you.~ */ EXTERN ~RASAADJ~ 424
END

IF ~~ THEN BEGIN 9 // from:
  SAY #78630 /* ~I've heard of him.~ [OH78630] */
  IF ~~ THEN EXTERN ~RASAADJ~ 426
END

IF ~~ THEN BEGIN 10 // from: 6.1
  SAY #78633 /* ~I was not.~ [OH78633] */
  IF ~~ THEN REPLY #78634 /* ~Perhaps you assume too much about the way things played out.~ */ GOTO 11
  IF ~~ THEN REPLY #78635 /* ~Well, I was. And the question isn't why did he run, but why did your friends attack him?~ */ GOTO 11
  IF ~~ THEN REPLY #78636 /* ~You weren't there when he was attacked by your fellows; you weren't there when he supposedly massacred your temple. It seems to me Selûne's Tears are operating on a hell of a lot of assumptions.~ */ EXTERN ~OHRTREYA~ 8
END

IF ~~ THEN BEGIN 11 // from: 10.0 10.1
  SAY #78637 /* ~None of our order would attack Rasaad without good reason.~ [OH78637] */
  IF ~~ THEN REPLY #78638 /* ~And Rasaad would not fight back without an equally valid reason.~ */ EXTERN ~OHRTREYA~ 8
  IF ~~ THEN REPLY #78639 /* ~Well, being attacked is a pretty damn good reason to flee, in my book. Am I wrong?~ */ EXTERN ~OHRSSCAR~ 43
  IF ~~ THEN REPLY #78640 /* ~Yet here you stand, ready to kill him on the flimsiest of evidence.~ */ EXTERN ~OHRSSCAR~ 44
END

IF ~~ THEN BEGIN 12 // from:
  SAY #78643 /* ~Rasaad was once the greatest of our number. Perhaps there is more to this than meets the eye.~ [OH78643] */
  IF ~~ THEN EXTERN ~OHRSSCAR~ 43
END

IF ~~ THEN BEGIN 13 // from:
  SAY #78689 /* ~Alorgoth? What does the high priest of the Dark Moon order have to do with any of this?~ [OH78689] */
  IF ~~ THEN REPLY #78690 /* ~If Rasaad is right, he's everything to do with it.~ */ EXTERN ~RASAADJ~ 425
  IF ~~ THEN REPLY #78691 /* ~You have no idea how glad I am you asked that question.~ */ EXTERN ~RASAADJ~ 425
  IF ~~ THEN REPLY #78692 /* ~It's a pity you won't live long enough to find out.~ */ EXTERN ~OHRSSCAR~ 65
END

IF ~~ THEN BEGIN 14 // from: 8.0
  SAY #78693 /* ~What does the heresy have to do with Gamaz? 'Twas Alorgoth that took Rasaad's brother.~ [OH78693] */
  IF ~~ THEN EXTERN ~RASAADJ~ 438
END

IF ~~ THEN BEGIN 15 // from:
  SAY #78709 /* ~It is the truth, Sixscar. He had Karell and the others at his mercy and stayed his hand.~ [OH78709] */
  IF ~~ THEN EXTERN ~RASAADJ~ 440
END

IF ~~ THEN BEGIN 16 // from:
  SAY #78717 /* ~And that is why you turned against your own and joined the heretics. To hunt down your brother's killer.~ [OH78717] */
  IF ~~ THEN EXTERN ~OHRSSCAR~ 53
END

IF ~~ THEN BEGIN 17 // from:
  SAY #78733 /* ~Perhaps there is hope for you yet, Rasaad. Selûne forgives all. Return to Athkatla with us; help us rebuild our sect.~ [OH78733] */
  IF ~~ THEN EXTERN ~RASAADJ~ 444
END

IF ~~ THEN BEGIN 18 // from:
  SAY #78735 /* ~Here, Rasaad. Take this. It will remind you of Selûne's favor.~ [OH78735] */
  IF ~~ THEN DO ~GiveItem("ohrclck1","rasaad")
~ EXTERN ~OHRSSCAR~ 57
END

IF ~~ THEN BEGIN 19 // from:
  SAY #78744 /* ~I hope you'll find what you're looking for, Rasaad. Farewell.~ [OH78744] */
  IF ~~ THEN EXTERN ~OHRSSCAR~ 58
END

IF ~~ THEN BEGIN 20 // from:
  SAY #78807 /* ~Forgive her, Rasaad. Since the temple—grief has consumed us, driven us to the brink of madness.~ [OH78807] */
  IF ~~ THEN EXTERN ~RASAADJ~ 471
  IF ~  IfValidForPartyDialogue("NEERA")
~ THEN EXTERN ~NEERAJ~ 1
END

IF ~~ THEN BEGIN 21 // from:
  SAY #78810 /* ~It is not too late to turn back to Selûne's light, Rasaad.~ [OH78810] */
  IF ~~ THEN REPLY #78811 /* ~She's right, Rasaad. Turn away from this path of darkness.~ */ EXTERN ~RASAADJ~ 472
  IF ~~ THEN REPLY #78812 /* ~It's not too late to accept the Twofold Truth, either.~ */ EXTERN ~RASAADJ~ 475
  IF ~~ THEN REPLY #78813 /* ~Not too late. Far too soon. ~ */ GOTO 23
END

IF ~~ THEN BEGIN 22 // from:
  SAY #78817 /* ~I hope you find what you're looking for, Rasaad. Farewell.~ [OH78817] */
  IF ~~ THEN DO ~SetGlobal("OHR_TEARS_OUTCOME","GLOBAL",1)
AddJournalEntry(85031,INFO)
~ EXTERN ~RASAADJ~ 448
END

IF ~~ THEN BEGIN 23 // from: 21.2
  SAY #78818 /* ~This one tempts you down a dark and dangerous path, Rasaad.~ [OH78818] */
  IF ~~ THEN EXTERN ~RASAADJ~ 473
  IF ~  IfValidForPartyDialogue("VICONIA")
~ THEN EXTERN ~VICONIJ~ 292
END

IF ~~ THEN BEGIN 24 // from:
  SAY #78820 /* ~Perhaps because you should not.~ [OH78820] */
  IF ~~ THEN EXTERN ~RASAADJ~ 474
END
