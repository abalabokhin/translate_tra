// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : OHRSSCAR.DLG
// source   : data/Rasaad.bif
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~OHRSSCAR~

IF ~  NumberOfTimesTalkedTo(0)
~ THEN BEGIN 0 // from:
  SAY #78444 /* ~Rasaad yn Bashir! We have found you at last! Come, face the vengeance of Selûne!~ [OH78444] */
  IF ~~ THEN REPLY #78445 /* ~Who are you?~ */ DO ~EndCutSceneMode()
~ EXTERN ~OHRSAHAN~ 0
  IF ~~ THEN REPLY #78446 /* ~Selûne's here? Fantastic, I've been hoping to meet her. She's got some questions to answer.~ */ DO ~EndCutSceneMode()
~ GOTO 8
  IF ~~ THEN REPLY #78447 /* ~Selûne will judge Rasaad in her own time. Right now, you will answer to me.~ */ DO ~EndCutSceneMode()
~ GOTO 13
END

IF ~~ THEN BEGIN 1 // from:
  SAY #78448 /* ~Stand aside. Our business is with the traitor.~ [OH78448] */
  IF ~~ THEN EXTERN ~RASAADJ~ 402
  IF ~  IfValidForPartyDialogue("Viconia")
~ THEN EXTERN ~VICONIJ~ 267
END

IF ~~ THEN BEGIN 2 // from:
  SAY #78450 /* ~I understand you are a traitor and a murderer, and you will pay for your crimes.~ [OH78450] */
  IF ~~ THEN REPLY #78451 /* ~You call Rasaad a murderer? I don't believe it.~ */ GOTO 3
  IF ~~ THEN REPLY #78452 /* ~Let's just back it up a moment. Who are you again?~ */ EXTERN ~OHRSAHAN~ 0
  IF ~~ THEN REPLY #78453 /* ~Whoa, whoa, whoa. Murderer? ~ */ EXTERN ~OHRGHELL~ 4
  IF ~~ THEN REPLY #78454 /* ~I'm impressed, Rasaad. I knew you'd betrayed the Sun Soul order, but murder? I didn't think you had it in you.~ */ EXTERN ~RASAADJ~ 403
END

IF ~~ THEN BEGIN 3 // from: 2.0
  SAY #78456 /* ~What you believe is of no consequence. We know who slew our brothers and sisters, and he will pay for his perfidy.~ [OH78456] */
  IF ~~ THEN EXTERN ~RASAADJ~ 406
  IF ~  IfValidForPartyDialogue("Viconia")
~ THEN EXTERN ~VICONIJ~ 268
END

IF ~~ THEN BEGIN 4 // from:
  SAY #78459 /* ~Do not play the fool with us, Bashir. The Tears of Selûne will not fall prey to your deceit.~ [OH78459] */
  IF ~~ THEN REPLY #78460 /* ~Now you see what happens when you choose the path of deception, Rasaad.~ */ EXTERN ~RASAADJ~ 405
  IF ~~ THEN REPLY #78461 /* ~Play the fool? Who's playing? I have no idea what you're babbling on about.~ */ EXTERN ~OHRGHELL~ 4
  IF ~~ THEN REPLY #78462 /* ~The Tears of Selûne will fall prey to my wrath.~ */ GOTO 14
END

IF ~~ THEN BEGIN 5 // from:
  SAY #78464 /* ~She'll judge you for more than that, murderer!~ [OH78464] */
  IF ~~ THEN EXTERN ~RASAADJ~ 406
END

IF ~~ THEN BEGIN 6 // from:
  SAY #78466 /* ~I need accuse you of nothing, traitor. Your victims accuse you from beyond the grave.~ [OH78466] */
  IF ~~ THEN REPLY #78467 /* ~You sound like a madwoman. Explain yourself.~ */ EXTERN ~OHRGHELL~ 4
  IF ~~ THEN REPLY #78468 /* ~Making accusations from beyond the grave? That's pretty impressive. When I'm dead, the most I plan to do is mold a little bit.~ */ EXTERN ~OHRSAHAN~ 1
  IF ~~ THEN REPLY #78469 /* ~Prepare to join them!~ */ GOTO 14
END

IF ~~ THEN BEGIN 7 // from:
  SAY #78474 /* ~Scrawled in blood on the wall of the Sun Soul temple, in the hand of one of his victims.~ [OH78474] */
  IF ~~ THEN EXTERN ~RASAADJ~ 407
  IF ~  IfValidForPartyDialogue("Viconia")
~ THEN EXTERN ~VICONIJ~ 269
END

IF ~~ THEN BEGIN 8 // from: 0.1
  SAY #78478 /* ~Stand aside, <PRO_SIRMAAM>. The Tears of Selûne have no quarrel with you.~ [OH78478] */
  IF ~  CheckStatGT(Player1,14,STR)
~ THEN REPLY #78479 /* ~You have a problem with Rasaad, which means you have a problem with me.~ */ GOTO 18
  IF ~  CheckStatLT(Player1,15,STR)
~ THEN REPLY #78479 /* ~You have a problem with Rasaad, which means you have a problem with me.~ */ GOTO 14
  IF ~  False()
~ THEN REPLY #78480 /* ~Oh. Good. I'll just be going now, then.~ */ DO ~SetGlobal("OHR_TEARS_OUTCOME","GLOBAL",5)
SetCutSceneLite(TRUE)
~ EXIT
  IF ~~ THEN REPLY #78481 /* ~What's Selûne got to be crying over? She's a goddess, for pity's sake!~ */ EXTERN ~OHRSAHAN~ 2
  IF ~~ THEN REPLY #78482 /* ~I beg to differ.~ */ GOTO 11
END

IF ~~ THEN BEGIN 9 // from:
  SAY #78485 /* ~As if you don't already know.~ [OH78485] */
  IF ~~ THEN REPLY #78486 /* ~If you won't answer him, then indulge me. Who has died?~ */ GOTO 12
  IF ~~ THEN REPLY #78487 /* ~He may know, but I'm clueless. What the hell's going on here?~ */ EXTERN ~OHRGHELL~ 4
  IF ~~ THEN REPLY #78488 /* ~I know not and care not for who has died—far more interesting is who's about to.~ */ EXTERN ~OHRSAHAN~ 3
END

IF ~~ THEN BEGIN 10 // from:
  SAY #78493 /* ~You dare to call your victims friends, murderer?~ [OH78493] */
  IF ~~ THEN EXTERN ~RASAADJ~ 411
END

IF ~~ THEN BEGIN 11 // from: 8.4
  SAY #78495 /* ~If you stand with this murderer, you shall share his fate.~ [OH78495] */
  IF ~~ THEN REPLY #78496 /* ~Again you accuse him of murder. Where is your evidence?~ */ EXTERN ~OHRGHELL~ 1
  IF ~~ THEN REPLY #78497 /* ~I've shared worse fates in my time.~ */ GOTO 14
  IF ~~ THEN REPLY #78498 /* ~That may be true. What is undeniably true is that you will share the fate of his supposed victims.~ */ GOTO 15
END

IF ~~ THEN BEGIN 12 // from: 9.0
  SAY #78501 /* ~Everyone! We are all that remains of Athkatla's Sun Soul chapter.~ [OH78501] */
  IF ~~ THEN EXTERN ~RASAADJ~ 413
END

IF ~~ THEN BEGIN 13 // from: 0.2
  SAY #78503 /* ~Stand aside, <PRO_RACE>. This doesn't concern you.~ [OH78503] */
  IF ~~ THEN REPLY #78504 /* ~It concerns my friend. It concerns me.~ */ EXTERN ~RASAADJ~ 402
  IF ~~ THEN REPLY #78505 /* ~If only that were true.~ */ GOTO 16
  IF ~~ THEN REPLY #78506 /* ~It's true that you don't concern me—I am rarely concerned by the dead.~ */ GOTO 14
END

IF ~~ THEN BEGIN 14 // from: 4.2 6.2 8.1 11.1 13.2 18.2 21.2 37.2
  SAY #78507 /* ~They stand with the traitor! Kill them all!~ [OH78507] */
  IF ~~ THEN DO ~SetGlobal("OHR_TEARS_OUTCOME","global",4)
AddJournalEntry(85029,INFO)
Enemy()
ActionOverride("OHRSAHAN",Enemy())
ActionOverride("OHRTREYA",Enemy())
ActionOverride("OHRGHELL",Enemy())
~ EXIT
END

IF ~~ THEN BEGIN 15 // from: 11.2 16.3 18.1 35.0 40.0 63.0
  SAY #78508 /* ~Feel the wrath of Selûne's Tears!~ [OH78508] */
  IF ~~ THEN DO ~SetGlobal("OHR_TEARS_OUTCOME","global",4)
AddJournalEntry(85029,INFO)
Enemy()
ActionOverride("OHRSAHAN",Enemy())
ActionOverride("OHRTREYA",Enemy())
ActionOverride("OHRGHELL",Enemy())
~ EXIT
END

IF ~~ THEN BEGIN 16 // from: 13.1
  SAY #78509 /* ~Standing with this murderer makes you an accomplice to his crimes. Go now, while you are still able.~ [OH78509] */
  IF ~~ THEN REPLY #78510 /* ~You accuse my friend of crimes he didn't commit. I'll not abandon him in his time of need.~ */ EXTERN ~RASAADJ~ 402
  IF ~  False()
~ THEN REPLY #78511 /* ~Yeah, all right.~ */ DO ~SetGlobal("OHR_TEARS_OUTCOME","GLOBAL",5)
SetCutSceneLite(TRUE)
~ EXIT
  IF ~  CheckStatGT(Player1,15,STR)
~ THEN REPLY #78512 /* ~Bold words. You really think you can back them up?~ */ GOTO 18
  IF ~  CheckStatLT(Player1,16,STR)
~ THEN REPLY #78512 /* ~Bold words. You really think you can back them up?~ */ GOTO 15
END

IF ~~ THEN BEGIN 17 // from:
  SAY #78518 /* ~Pretty words, Rasaad. But pretty words will not shield you from the repercussions of your depravity.~ [OH78518] */
  IF ~~ THEN REPLY #78519 /* ~Depravity? Rasaad? Now you're really stretching. Explain yourselves. What are these supposed acts of depravity Rasaad engaged in?~ */ EXTERN ~OHRGHELL~ 4
  IF ~~ THEN REPLY #78520 /* ~Depravity? Sounds like my sort of thing. Paint me a picture, monks. I would know the details of what my friend has supposedly done.~ */ EXTERN ~OHRGHELL~ 4
END

IF ~~ THEN BEGIN 18 // from: 8.0 16.2
  SAY #78525 /* ~You would sacrifice your life for this butcher?~ [OH78525] */
  IF ~~ THEN REPLY #78526 /* ~You are a member of the order he served for decades, yet I know him better than you ever will. He is capable of many things, but cold-blooded murder is not among them.~ */ EXTERN ~OHRGHELL~ 3
  IF ~~ THEN REPLY #78527 /* ~A butcher, yes. Probably a baker, too. A candlestick maker, I'd have to think about.~ */ GOTO 15
  IF ~~ THEN REPLY #78528 /* ~I'd sacrifice your life for him, and I'd sleep perfectly well having done so.~ */ GOTO 14
END

IF ~~ THEN BEGIN 19 // from:
  SAY #78538 /* ~It is well known that Rasaad has embraced the Dark Moon heresy.~ [OH78538] */
  IF ~~ THEN REPLY #78539 /* ~Many well-known things are incorrect.~ */ EXTERN ~OHRSAHAN~ 4
  IF ~~ THEN REPLY #78540 /* ~It's one thing to embrace a new belief system (which he hasn't actually done, by the way). Mercilessly slaughtering your friends and students is another altogether.~ */ EXTERN ~OHRTREYA~ 7
  IF ~  CheckStatGT(Player1,13,CHR)
~ THEN REPLY #96211 /* ~And if he has? He was the greatest among you—do you think he'd turn without good reason? You should consider the Twofold Truth, not condemn it.~ */ EXTERN ~RASAADJ~ 418
  IF ~  CheckStatLT(Player1,14,CHR)
~ THEN REPLY #96211 /* ~And if he has? He was the greatest among you—do you think he'd turn without good reason? You should consider the Twofold Truth, not condemn it.~ */ GOTO 65
  IF ~~ THEN REPLY #78541 /* ~If only that were true.~ */ EXTERN ~RASAADJ~ 427
END

IF ~~ THEN BEGIN 20 // from: 36.1
  SAY #78543 /* ~Those who are true to Selûne never resort to deception.~ */
  IF ~~ THEN REPLY #78545 /* ~Spoken like someone skilled in deceiving herself.~ */ GOTO 35
  IF ~~ THEN REPLY #78546 /* ~Not all followers of Selûne are as close-minded as you, Sixscar.~ */ GOTO 37
END

IF ~~ THEN BEGIN 21 // from:
  SAY #78551 /* ~Once, Sahana. Before he turned his back on the Sun Soul.~ [OH78551] */
  IF ~~ THEN REPLY #78552 /* ~He hasn't turned his back on the Sun Soul philosophy.~ */ GOTO 36
  IF ~~ THEN REPLY #78553 /* ~Perhaps he had a good reason to turn his back on you. You lot have been trying to kill him, after all.~ */ EXTERN ~OHRSAHAN~ 11
  IF ~~ THEN REPLY #78554 /* ~It is you who have turned on him, Sixscar. And now you will pay the price for it.~ */ GOTO 14
END

IF ~~ THEN BEGIN 22 // from:
  SAY #78559 /* ~You'd have better luck at that than turning Selûne's Tears from her grace, <PRO_RACE>.~ [OH78559] */
  IF ~~ THEN REPLY #78560 /* ~A rough grace indeed, considering Rasaad's treatment.~ */ GOTO 61
  IF ~~ THEN REPLY #78561 /* ~I gave it a shot.~ */ GOTO 62
  IF ~~ THEN REPLY #78562 /* ~I'll settle for turning you into worm food, Sixscar!~ */ GOTO 65
END

IF ~~ THEN BEGIN 23 // from:
  SAY #78563 /* ~There will be no turning us, <PRO_RACE>. Justice will be served.~ [OH78563] */
  IF ~~ THEN REPLY #78564 /* ~Your bloodlust will doubtless be served, Sixscar. Justice? I'm not seeing it.~ */ GOTO 61
END

IF ~~ THEN BEGIN 24 // from:
  SAY #78565 /* ~You want them to damn themselves!~ */
  IF ~~ THEN REPLY #78566 /* ~All right, forget the Twofold for the moment. Consider this: You know Rasaad well. Among your number, only his brother could match his skill and devotion to Selûne. Would he truly turn his back on you without good reason?~ */ GOTO 25
  IF ~~ THEN REPLY #78567 /* ~I beg you, leave now and consider the possibility that there's more to the Twofold Truth than some would have you believe.~ */ EXTERN ~RASAADJ~ 419
  IF ~  CheckStatGT(Player1,14,CHR)
~ THEN REPLY #78568 /* ~To judge Rasaad for turning to the Twofold Truth is to judge your own goddess. Are you comfortable with that?~ */ EXTERN ~OHRTREYA~ 4
  IF ~  CheckStatLT(Player1,15,CHR)
~ THEN REPLY #78568 /* ~To judge Rasaad for turning to the Twofold Truth is to judge your own goddess. Are you comfortable with that?~ */ GOTO 34
END

IF ~~ THEN BEGIN 25 // from: 24.0 27.0
  SAY #78571 /* ~I will hear no more of your lies. In Selûne's name, die!~ [OH78571] */
  IF ~~ THEN DO ~SetGlobal("OHR_TEARS_OUTCOME","global",3)
AddJournalEntry(85030,INFO)
ActionOverride("OHRSAHAN",Enemy())
Enemy()
~ EXIT
END

IF ~~ THEN BEGIN 26 // from: 27.1 27.3
  SAY #78572 /* ~Do not believe this heretic's lies. Kill them, in Selûne's name!~ [OH78572] */
  IF ~~ THEN DO ~SetGlobal("OHR_TEARS_OUTCOME","global",4)
AddJournalEntry(85029,INFO)
Enemy()
ActionOverride("OHRSAHAN",Enemy())
ActionOverride("OHRTREYA",Enemy())
ActionOverride("OHRGHELL",Enemy())
~ EXIT
END

IF ~~ THEN BEGIN 27 // from:
  SAY #78574 /* ~Have you taken leave of your senses, Treya? You cannot be swayed by this <PRO_RACE>'s calumnies! ~ [OH78574] */
  IF ~  CheckStatGT(Player1,13,CHR)
~ THEN REPLY #78575 /* ~I merely point out what is already well known.~ */ GOTO 25
  IF ~  CheckStatLT(Player1,14,CHR)
~ THEN REPLY #78575 /* ~I merely point out what is already well known.~ */ GOTO 26
  IF ~  CheckStatGT(Player1,13,CHR)
~ THEN REPLY #78576 /* ~You see, Treya? You see how she shrieks and howls? Is this the behavior of someone who knows the truth, or someone desperate to keep you from it?~ */ EXTERN ~OHRTREYA~ 5
  IF ~  CheckStatLT(Player1,14,CHR)
~ THEN REPLY #78576 /* ~You see, Treya? You see how she shrieks and howls? Is this the behavior of someone who knows the truth, or someone desperate to keep you from it?~ */ GOTO 26
END

IF ~~ THEN BEGIN 28 // from:
  SAY #78579 /* ~You and the worms can discuss it in length!~ [OH78579] */
  IF ~~ THEN EXTERN ~OHRSAHAN~ 5
END

IF ~~ THEN BEGIN 29 // from:
  SAY #78581 /* ~Treya's heresy marks them as an enemy of the order.~ [OH78581] */
  IF ~~ THEN REPLY #78582 /* ~How easy it is for you to find enemies, Sixscar. Who will you turn on next? Him? Her? Your own reflection?~ */ GOTO 32
  IF ~~ THEN REPLY #78583 /* ~I sometimes think any indication of independent thought is sufficient to mark one an enemy of the order.~ */ EXTERN ~RASAADJ~ 420
  IF ~~ THEN REPLY #78584 /* ~And now you turn on your own men. You are a jackal. Sixscar.~ */ EXTERN ~RASAADJ~ 421
END

IF ~~ THEN BEGIN 30 // from:
  SAY #78589 /* ~I cannot believe what I am seeing! We have come all this way and now you let this traitor simply walk away? No. No, I'll not have it!~ [OH78589] */
  IF ~~ THEN EXTERN ~OHRTREYA~ 6
END

IF ~~ THEN BEGIN 31 // from:
  SAY #78591 /* ~To the Abyss with all of you! In Selûne's name, I strike!~ [OH78591] */
  IF ~~ THEN DO ~SetGlobal("OHR_TEARS_OUTCOME","global",3)
AddJournalEntry(85030,INFO)
Enemy()
ActionOverride("OHRSAHAN",Enemy())
ChangeEnemyAlly("OHRTREYA",GOODBUTBLUE)
ChangeEnemyAlly("OHRGHELL",GOODBUTBLUE)
~ EXIT
END

IF ~~ THEN BEGIN 32 // from: 29.0
  SAY #78592 /* ~Who are you to stand shoulder to shoulder with the butcher Rasaad and call me mad?~ [OH78592] */
  IF ~~ THEN REPLY #78593 /* ~I never called you mad, Sixscar. But if the boot fits...~ */ EXTERN ~RASAADJ~ 422
  IF ~~ THEN REPLY #78594 /* ~Hey, you're the one who turned on her friends the moment they questioned the righteousness of your actions.~ */ EXTERN ~RASAADJ~ 420
  IF ~~ THEN REPLY #78595 /* ~You act like a madwoman. What else would I call you?~ */ EXTERN ~RASAADJ~ 422
END

IF ~~ THEN BEGIN 33 // from:
  SAY #78597 /* ~How dare you? How dare you stand there with the blood of our friends on your hands and tell us you know our grief?~ [OH78597] */
  IF ~~ THEN REPLY #78598 /* ~It's over, Sixscar.~ */ EXTERN ~OHRGHELL~ 6
END

IF ~~ THEN BEGIN 34 // from: 24.3
  SAY #78599 /* ~I am perfectly comfortable with killing a few of the heretics. Tears! Take them.~ [OH78599] */
  IF ~~ THEN DO ~SetGlobal("OHR_TEARS_OUTCOME","global",4)
AddJournalEntry(85029,INFO)
Enemy()
ActionOverride("OHRSAHAN",Enemy())
ActionOverride("OHRTREYA",Enemy())
ActionOverride("OHRGHELL",Enemy())
~ EXIT
END

IF ~~ THEN BEGIN 35 // from: 20.0
  SAY #78600 /* ~Enough! I'll not be insulted by one who stands with an oathbreaker and murderer.~ [OH78600] */
  IF ~~ THEN GOTO 15
END

IF ~~ THEN BEGIN 36 // from: 21.0
  SAY #78601 /* ~Another lie. Even before this latest atrocity, he refused to appear at the Sun Soul temple. He even went so far as to fight those sent to collect him.~ [OH78601] */
  IF ~~ THEN REPLY #78602 /* ~He fought them, yes. But he didn't kill them.~ */ EXTERN ~OHRSAHAN~ 15
  IF ~~ THEN REPLY #78603 /* ~A necessary deception.~ */ GOTO 20
  IF ~~ THEN REPLY #78604 /* ~Fought them, yes, but he did not kill them. Which is more than can be said for you.~ */ GOTO 65
END

IF ~~ THEN BEGIN 37 // from: 20.1
  SAY #78605 /* ~My mind is made clear by the Moonmaiden's truth!~ [OH78605] */
  IF ~  CheckStatGT(Player1,13,CHR)
~ THEN REPLY #78606 /* ~The Moonmaiden's truth is that Selûne has not avenged Gamaz's death—so Rasaad will.~ */ EXTERN ~OHRSAHAN~ 14
  IF ~  CheckStatLT(Player1,14,CHR)
~ THEN REPLY #78606 /* ~The Moonmaiden's truth is that Selûne has not avenged Gamaz's death—so Rasaad will.~ */ GOTO 65
  IF ~~ THEN REPLY #78607 /* ~I've got a feeling it was pretty clear even before Selûne got her hooks into you.~ */ GOTO 14
  IF ~~ THEN REPLY #78608 /* ~A zealot's words. But words will not justify your crimes against this man.~ */ GOTO 38
END

IF ~~ THEN BEGIN 38 // from: 37.3
  SAY #78609 /* ~Selûne will judge us both in time. Rasaad's time is now!~ [OH78609] */
  IF ~~ THEN DO ~SetGlobal("OHR_TEARS_OUTCOME","global",4)
AddJournalEntry(85029,INFO)
Enemy()
ActionOverride("OHRSAHAN",Enemy())
ActionOverride("OHRTREYA",Enemy())
ActionOverride("OHRGHELL",Enemy())
~ EXIT
END

IF ~~ THEN BEGIN 39 // from: 61.0
  SAY #78610 /* ~It matters not. He has embraced the Dark Moon heresy. He must be put down as an example to those who would turn against the Sun Soul.~ [OH78610] */
  IF ~~ THEN REPLY #78611 /* ~I tell you he has embraced no heresy.~ */ EXTERN ~OHRSAHAN~ 6
  IF ~  IfValidForPartyDialogue("KORGAN")
~ THEN REPLY #78612 /* ~Slaughtering anyone who disagrees with you is hardly a winning argument.~ */ EXTERN ~KORGANJ~ 227
  IF ~  !IfValidForPartyDialogue("KORGAN")
~ THEN REPLY #78612 /* ~Slaughtering anyone who disagrees with you is hardly a winning argument.~ */ GOTO 40
  IF ~~ THEN REPLY #78613 /* ~I'm afraid you're the one who must be put down, as an example to those who would raise their hand against me.~ */ GOTO 65
END

IF ~~ THEN BEGIN 40 // from: 39.2
  SAY #78615 /* ~I have not come to argue with Rasaad. I have come to kill him.~ [OH78615] */
  IF ~~ THEN GOTO 15
END

IF ~~ THEN BEGIN 41 // from:
  SAY #78623 /* ~Deception is anathema to those who are true to the Sun Soul philosophy.~ [OH78623] */
  IF ~~ THEN EXTERN ~RASAADJ~ 423
END

IF ~~ THEN BEGIN 42 // from:
  SAY #78642 /* ~They are lying, Treya. You can't trust a word that comes out of their mouth.~ [OH78642] */
  IF ~~ THEN EXTERN ~OHRSAHAN~ 12
END

IF ~~ THEN BEGIN 43 // from:
  SAY #78644 /* ~Enough, all of you! Rasaad has betrayed the order, and for that he must pay. Strike now, for Selûne!~ [OH78644] */
  IF ~  CheckStatGT(Player1,17,CHR)
~ THEN DO ~SetGlobal("OHR_TEARS_OUTCOME","global",2)
AddJournalEntry(85030,INFO)
Enemy()
~ EXIT
  IF ~  CheckStatGT(Player1,14,CHR)
CheckStatLT(Player1,18,CHR)
~ THEN DO ~SetGlobal("OHR_TEARS_OUTCOME","global",3)
AddJournalEntry(85030,INFO)
ActionOverride("OHRSAHAN",Enemy())
Enemy()
~ EXIT
  IF ~  CheckStatLT(Player1,15,CHR)
~ THEN DO ~SetGlobal("OHR_TEARS_OUTCOME","global",4)
AddJournalEntry(85029,INFO)
Enemy()
ActionOverride("OHRSAHAN",Enemy())
ActionOverride("OHRTREYA",Enemy())
ActionOverride("OHRGHELL",Enemy())
~ EXIT
END

IF ~~ THEN BEGIN 44 // from:
  SAY #78645 /* ~With his dying breath, Schaal wrote his killer's name upon the wall of our temple in his own blood.~ [OH78645] */
  IF ~~ THEN REPLY #78646 /* ~You saw this happen?~ */ GOTO 45
END

IF ~~ THEN BEGIN 45 // from: 44.0
  SAY #78647 /* ~I know what happened, and there is nothing your lying tongue can concoct that will convince me otherwise.~ [OH78647] */
  IF ~~ THEN REPLY #78648 /* ~And you others? Are you all as eager to shed your brother's blood as your foaming at the mouth leader here?~ */ GOTO 46
  IF ~~ THEN REPLY #78649 /* ~Well, so long as you've got an open mind.~ */ EXTERN ~OHRTREYA~ 9
  IF ~~ THEN REPLY #78650 /* ~If I cannot talk you out of this foolishness, then I guess I'll have to kill you out of it.~ */ GOTO 65
END

IF ~~ THEN BEGIN 46 // from: 45.0
  SAY #78652 /* ~Enough! Rasaad betrayed us, and for that he will pay the price. Strike now, for Selûne!~ [OH78652] */
  IF ~  CheckStatGT(Player1,17,CHR)
~ THEN DO ~SetGlobal("OHR_TEARS_OUTCOME","global",2)
AddJournalEntry(85030,INFO)
Enemy()
~ EXIT
  IF ~  CheckStatGT(Player1,14,CHR)
CheckStatLT(Player1,18,CHR)
~ THEN DO ~SetGlobal("OHR_TEARS_OUTCOME","global",3)
AddJournalEntry(85030,INFO)
ActionOverride("OHRSAHAN",Enemy())
Enemy()
~ EXIT
  IF ~  CheckStatLT(Player1,15,CHR)
~ THEN DO ~SetGlobal("OHR_TEARS_OUTCOME","global",4)
AddJournalEntry(85029,INFO)
Enemy()
ActionOverride("OHRSAHAN",Enemy())
ActionOverride("OHRTREYA",Enemy())
ActionOverride("OHRGHELL",Enemy())
~ EXIT
END

IF ~~ THEN BEGIN 47 // from:
  SAY #78675 /* ~The traitor admits his heresy! Together, Tears! Strike him down!~ [OH78675] */
  IF ~~ THEN DO ~SetGlobal("OHR_TEARS_OUTCOME","global",4)
AddJournalEntry(85029,INFO)
Enemy()
ActionOverride("OHRSAHAN",Enemy())
ActionOverride("OHRTREYA",Enemy())
ActionOverride("OHRGHELL",Enemy())
~ EXIT
END

IF ~~ THEN BEGIN 48 // from:
  SAY #78699 /* ~They would have us turn our back on Selûne, just as Rasaad has done.~ [OH78699] */
  IF ~~ THEN REPLY #78700 /* ~Rasaad has not turned his back on Selûne. He seeks to infiltrate the ranks of the heretics.~ */ GOTO 51
  IF ~~ THEN REPLY #78701 /* ~For pity's sake, Sixscar, what will it take to make you let that go?~ */ GOTO 49
  IF ~~ THEN REPLY #78702 /* ~Oh, forget this. I'm done trying to talk with you, you wretched Selûnatic. Walk away now or you'll be dragged away later.~ */ GOTO 65
END

IF ~~ THEN BEGIN 49 // from: 48.1
  SAY #78703 /* ~His death.~ [OH78703] */
  IF ~~ THEN REPLY #78704 /* ~Ah. I'm sorry I asked.~ */ GOTO 52
END

IF ~~ THEN BEGIN 50 // from:
  SAY #78705 /* ~Enough! Rasaad is a heretic and a traitor, and every breath he takes is an affront to Selûne! Strike him and his friends down, now!~ [OH78705] */
  IF ~~ THEN DO ~SetGlobal("OHR_TEARS_OUTCOME","global",4)
AddJournalEntry(85029,INFO)
Enemy()
ActionOverride("OHRSAHAN",Enemy())
ActionOverride("OHRTREYA",Enemy())
ActionOverride("OHRGHELL",Enemy())
~ EXIT
END

IF ~~ THEN BEGIN 51 // from: 48.0
  SAY #78706 /* ~No true believer of the Sun Soul philosophy would resort to deception to achieve their ends.~ [OH78706] */
  IF ~~ THEN EXTERN ~RASAADJ~ 439
END

IF ~~ THEN BEGIN 52 // from: 49.0
  SAY #78708 /* ~I'll hear no more of your rationalizations, traitor. You have betrayed your vows, and for that, you will pay. Tears, strike him down!~ */
  IF ~  CheckStatGT(Player1,17,CHR)
~ THEN DO ~SetGlobal("OHR_TEARS_OUTCOME","global",2)
AddJournalEntry(85030,INFO)
Enemy()
~ EXIT
  IF ~  CheckStatGT(Player1,14,CHR)
CheckStatLT(Player1,18,CHR)
~ THEN DO ~SetGlobal("OHR_TEARS_OUTCOME","global",3)
AddJournalEntry(85030,INFO)
ActionOverride("OHRSAHAN",Enemy())
Enemy()
~ EXIT
  IF ~  CheckStatLT(Player1,15,CHR)
~ THEN DO ~SetGlobal("OHR_TEARS_OUTCOME","global",4)
AddJournalEntry(85029,INFO)
Enemy()
ActionOverride("OHRSAHAN",Enemy())
ActionOverride("OHRTREYA",Enemy())
ActionOverride("OHRGHELL",Enemy())
~ EXIT
END

IF ~~ THEN BEGIN 53 // from:
  SAY #78718 /* ~A poor excuse for breaking your vows.~ [OH78718] */
  IF ~~ THEN REPLY #78719 /* ~But an understandable one, surely? And if he's successful, the death of Collus Darathon will spell the end of the Twofold Heretics, which is all to the Sun Soul's good.~ */ GOTO 55
  IF ~~ THEN REPLY #78720 /* ~Is there any excuse you'd find sufficiently persuasive to justify the breaking of vows, Sixscar?~ */ GOTO 54
END

IF ~~ THEN BEGIN 54 // from: 53.1
  SAY #78721 /* ~None.~ [OH78721] */
  IF ~~ THEN REPLY #78722 /* ~Good! I'd hate to think I'd misjudged you.~ */ GOTO 55
END

IF ~~ THEN BEGIN 55 // from: 53.0 54.0
  SAY #78723 /* ~And what are we to make of the temple massacre?~ [OH78723] */
  IF ~~ THEN REPLY #78724 /* ~I'd think that's obvious. Someone wished you to believe Rasaad had truly turned against the order.~ */ GOTO 56
  IF ~~ THEN REPLY #78725 /* ~Something more than what you've made of it so far, I'd hope. Clearly, you've been manipulated into attacking an ally.~ */ GOTO 56
  IF ~  CheckStatGT(Player1,14,STR)
~ THEN REPLY #96212 /* ~Rasaad has committed no crime against you, Sixscar. Leave now and I'll do you the same courtesy.~ */ EXTERN ~RASAADJ~ 447
  IF ~  CheckStatLT(Player1,15,STR)
~ THEN REPLY #96212 /* ~Rasaad has committed no crime against you, Sixscar. Leave now and I'll do you the same courtesy.~ */ GOTO 65
  IF ~~ THEN REPLY #78726 /* ~Make of it what you will. It's no concern of ours.~ */ EXTERN ~RASAADJ~ 442
END

IF ~~ THEN BEGIN 56 // from: 55.0 55.1
  SAY #78728 /* ~He has turned against the order, <CHARNAME>. Regardless of the massacre, he no longer walks in Selûne's light. You were the finest of us all, Rasaad. How did you fall so far?~ [OH78728] */
  IF ~~ THEN REPLY #78729 /* ~He's not fallen so far as you think, Sixscar. You may find his actions reprehensible, but you cannot know what's in his heart.~ */ EXTERN ~OHRSAHAN~ 17
  IF ~~ THEN REPLY #78730 /* ~He arrived here the same way we all do, Sixscar: One step at a time.~ */ EXTERN ~OHRSAHAN~ 17
  IF ~~ THEN REPLY #78731 /* ~Mind your tongue, or you'll see how far you can fall—and how fast.~ */ EXTERN ~RASAADJ~ 443
END

IF ~~ THEN BEGIN 57 // from:
  SAY #78736 /* ~A favor you forsook.~ [OH78736] */
  IF ~~ THEN REPLY #78737 /* ~That's Selûne's judgment to make, not yours.~ */ EXTERN ~RASAADJ~ 446
  IF ~~ THEN REPLY #78738 /* ~You really can't let this go, can you, Sixscar?~ */ EXTERN ~RASAADJ~ 446
  IF ~~ THEN REPLY #78739 /* ~You had to twist the knife just one more time, didn't you, Sixscar?~ */ EXTERN ~RASAADJ~ 445
END

IF ~~ THEN BEGIN 58 // from:
  SAY #78745 /* ~The Moonmaiden watches you, Bashir. Take care not to disappoint her further.~ [OH78745] */
  IF ~~ THEN DO ~SetGlobal("OHR_TEARS_OUTCOME","GLOBAL",1)
AddJournalEntry(85031,INFO)
~ EXIT
  IF ~  IfValidForPartyDialogue("VICONIA")
~ THEN DO ~SetGlobal("OHR_TEARS_OUTCOME","GLOBAL",1)
AddJournalEntry(85031,INFO)
~ EXTERN ~VICONIJ~ 275
END

IF ~~ THEN BEGIN 59 // from:
  SAY #78746 /* ~Mistakes? Of course. But if you're implying Rasaad's crimes were somehow an innocent mistake, you seriously underestimate their number and gravity.~ */
  IF ~~ THEN REPLY #78747 /* ~Does anyone here truly believe Rasaad yn Bashir has it in him to commit mass murder? Of anyone at all, never mind those he once called brothers? ~ */ EXTERN ~OHRTREYA~ 7
  IF ~~ THEN REPLY #78748 /* ~My only implication is that you don't seem to have considered the possibility you're wrong about Rasaad.~ */ GOTO 61
  IF ~  CheckStatGT(Player1,14,STR)
~ THEN REPLY #78749 /* ~Regardless of what you think, Rasaad has committed no crime against you, Sixscar. Leave now and I'll do you the same courtesy.~ */ EXTERN ~RASAADJ~ 447
  IF ~  CheckStatLT(Player1,15,STR)
~ THEN REPLY #78749 /* ~Regardless of what you think, Rasaad has committed no crime against you, Sixscar. Leave now and I'll do you the same courtesy.~ */ GOTO 65
END

IF ~~ THEN BEGIN 60 // from:
  SAY #78751 /* ~The Tears of Selûne will have their vengeance, Rasaad.~ [OH78751] */
  IF ~~ THEN REPLY #78752 /* ~And none will be more pleased than Rasaad when you achieve it. But you cannot believe Rasaad is guilty of these crimes. Mass murder? Have you MET this man...?~ */ EXTERN ~OHRTREYA~ 7
  IF ~~ THEN REPLY #78753 /* ~All right, sure, but wouldn't it be better if the vengeance were on the right person?~ */ GOTO 61
  IF ~~ THEN REPLY #78754 /* ~The only thing the Tears of Selûne are getting at this point is a swift, merciless death.~ */ GOTO 65
END

IF ~~ THEN BEGIN 61 // from: 22.0 23.0 59.1 60.1
  SAY #78755 /* ~You claim Rasaad is innocent?~ [OH78755] */
  IF ~~ THEN REPLY #78756 /* ~I can imagine no scenario in which he could be guilty of the crimes you accuse him of.~ */ GOTO 39
  IF ~~ THEN REPLY #78757 /* ~I know it.~ */ GOTO 63
  IF ~~ THEN REPLY #78758 /* ~As if you gave a fig for what I believe.~ */ GOTO 64
END

IF ~~ THEN BEGIN 62 // from: 22.1 64.0
  SAY #78759 /* ~If you would repent of your crimes, Rasaad, now is the time.~ [OH78759] */
  IF ~~ THEN DO ~SetGlobal("OHR_TEARS_OUTCOME","GLOBAL",1)
AddJournalEntry(85031,INFO)
~ EXIT
END

IF ~~ THEN BEGIN 63 // from: 61.1
  SAY #78760 /* ~His victim wrote his killer's name on the temple wall in his own blood. I'll take that over what you "know," <PRO_RACE>.~ [OH78760] */
  IF ~~ THEN GOTO 15
END

IF ~~ THEN BEGIN 64 // from: 61.2
  SAY #78761 /* ~You are perceptive, <PRO_RACE>. I'll give you that.~ [OH78761] */
  IF ~~ THEN GOTO 62
END

IF ~~ THEN BEGIN 65 // from: 19.3 22.2 36.2 37.1 39.3 45.2 48.2 55.3 59.3 60.2
  SAY #78762 /* ~Their true colors stand revealed. Slay them!~ [OH78762] */
  IF ~~ THEN DO ~SetGlobal("OHR_TEARS_OUTCOME","global",4)
AddJournalEntry(85029,INFO)
Enemy()
ActionOverride("OHRSAHAN",Enemy())
ActionOverride("OHRTREYA",Enemy())
ActionOverride("OHRGHELL",Enemy())
~ EXIT
END
