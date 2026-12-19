// creator  : /tmp/.mount_NearInhFdnjM/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Icewind Dale Enhanced Edition
// resource : DPOQUELI.DLG
// source   : data/DLGFILE.bif
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~DPOQUELI~

IF ~  True()
~ THEN BEGIN 0 // from:
  SAY #7956 /* ~Greetings, child of Ilmater. How are you today?~ [POQU_01] */
  IF ~~ THEN REPLY #15484 /* ~Uh... I'm doing okay, I guess.~ */ GOTO 1
  IF ~~ THEN REPLY #15485 /* ~I'm not doing too well.~ */ GOTO 3
  IF ~~ THEN REPLY #15486 /* ~Drop the act, Poquelin. I'm sick of all these charades. I've been hacking through enemies for days, weeks, just to get out of these damned mountains. I'm not about to let a crazed man in a bloody Ilmatari high priest's robe stand in my way.~ */ GOTO 8
END

IF ~~ THEN BEGIN 1 // from: 0.0
  SAY #15487 /* ~I am pleased to hear it. So many young people today suffer needlessly.~ [POQU_02] */
  IF ~~ THEN GOTO 2
END

IF ~~ THEN BEGIN 2 // from: 1.0
  SAY #15488 /* ~They live through a dull pain, sublimely drifting under the waves, never understanding the ecstasy that awaits them if they open their hearts to Ilmater.~ [POQU_03] */
  IF ~~ THEN REPLY #15489 /* ~You're not fooling me, Poquelin. I just came from the "temple of Ilmater" below—I don't think that Ilmater would be pleased with how you've chosen to worship him.~ */ GOTO 5
  IF ~~ THEN REPLY #15490 /* ~Corrupter of faith, twister of minds, your perversion of the Ilmatari faith has come to an end. I will see that you are brought to justice.~ */ GOTO 7
END

IF ~~ THEN BEGIN 3 // from: 0.1
  SAY #15491 /* ~It saddens my heart to hear such news. You seek solace, yes? You seek the loving embrace of Ilmater?~ [POQU_04] */
  IF ~~ THEN GOTO 4
END

IF ~~ THEN BEGIN 4 // from: 3.0
  SAY #15492 /* ~All you seek, all you have ever sought, can be found through me and the glorious suffering of my god.~ [POQU_05] */
  IF ~~ THEN REPLY #15489 /* ~You're not fooling me, Poquelin. I just came from the "temple of Ilmater" below—I don't think that Ilmater would be pleased with how you've chosen to worship him.~ */ GOTO 5
  IF ~~ THEN REPLY #15490 /* ~Corrupter of faith, twister of minds, your perversion of the Ilmatari faith has come to an end. I will see that you are brought to justice.~ */ GOTO 7
END

IF ~~ THEN BEGIN 5 // from: 2.0 4.0
  SAY #15494 /* ~Hmmm... I suppose you're right. The whole "mockery of suffering" thing only amuses one for so long.~ [POQU_06] */
  IF ~~ THEN GOTO 6
END

IF ~~ THEN BEGIN 6 // from: 5.0
  SAY #15495 /* ~It seems that my campaign here has run its course. It was time to move on, in any event.~ [POQU_07] */
  IF ~~ THEN REPLY #15496 /* ~Cut to the point, Poquelin.~ */ GOTO 9
  IF ~~ THEN REPLY #15497 /* ~Quit speaking in riddles, villain.~ */ GOTO 9
  IF ~~ THEN REPLY #15498 /* ~As interesting as I find your musing on various topics ranging from the nature of justice to the history of the world, I'd really appreciate it if you'd quit rambling. Thanks.~ */ GOTO 9
END

IF ~~ THEN BEGIN 7 // from: 2.1 4.1
  SAY #15499 /* ~Ah... justice. But what *is* justice? No. Don't answer. That was a rhetorical question. There are more important things you must answer for—such as your attack on my domain.~ [POQU_08] */
  IF ~~ THEN REPLY #15496 /* ~Cut to the point, Poquelin.~ */ GOTO 9
  IF ~~ THEN REPLY #15497 /* ~Quit speaking in riddles, villain.~ */ GOTO 9
  IF ~~ THEN REPLY #15498 /* ~As interesting as I find your musing on various topics ranging from the nature of justice to the history of the world, I'd really appreciate it if you'd quit rambling. Thanks.~ */ GOTO 9
END

IF ~~ THEN BEGIN 8 // from: 0.2
  SAY #15502 /* ~I'm sorry, but war and charades are the only two games I know how to play. If they are not to your liking, I'm afraid you'll be ill-equipped to play the game that's about to begin.~ [POQU_09] */
  IF ~~ THEN REPLY #15496 /* ~Cut to the point, Poquelin.~ */ GOTO 9
  IF ~~ THEN REPLY #15497 /* ~Quit speaking in riddles, villain.~ */ GOTO 9
  IF ~~ THEN REPLY #15498 /* ~As interesting as I find your musing on various topics ranging from the nature of justice to the history of the world, I'd really appreciate it if you'd quit rambling. Thanks.~ */ GOTO 9
END

IF ~~ THEN BEGIN 9 // from: 6.0 6.1 6.2 7.0 7.1 7.2 8.0 8.1 8.2
  SAY #15506 /* ~After centuries of Yxunomei's laboriously worded speeches and delusions of grandeur, it is a welcome change to hear such... succinct threats from an enemy.~ [POQU_10] */
  IF ~~ THEN GOTO 10
END

IF ~~ THEN BEGIN 10 // from: 9.0
  SAY #15507 /* ~Thank you for disposing of her, by the way—her speeches were quite tiresome... and she suffered her defeats so poorly.~ [POQU_11] */
  IF ~~ THEN REPLY #15508 /* ~What are you up to, Poquelin? Why the Spine of the World?~ */ GOTO 11
  IF ~~ THEN REPLY #15509 /* ~I think you'll know exactly how she feels in a minute, Poquelin. Prepare yourself.~ */ GOTO 33
END

IF ~~ THEN BEGIN 11 // from: 10.0
  SAY #15510 /* ~The only thing really standing in the way of my conquering this territory was Yxunomei. When you killed her, you removed the largest obstacle in my campaign.~ [POQU_12] */
  IF ~~ THEN GOTO 12
END

IF ~~ THEN BEGIN 12 // from: 11.0
  SAY #15511 /* ~As you probably already know, my arrival in this world was a result of conflict with my ancient adversary.~ [POQU_13] */
  IF ~~ THEN GOTO 13
END

IF ~~ THEN BEGIN 13 // from: 12.0
  SAY #15512 /* ~I was exiled from my home plane when my vendetta with Yxunomei got... as my "superiors" said... "out of control."~ [POQU_14] */
  IF ~~ THEN GOTO 14
END

IF ~~ THEN BEGIN 14 // from: 13.0
  SAY #15513 /* ~As soon as I arrived in this world, I knew that Yxunomei would follow. After all, what's a few thousand years and a billion miles between old friends?~ [POQU_15] */
  IF ~~ THEN GOTO 15
END

IF ~~ THEN BEGIN 15 // from: 14.0
  SAY #15514 /* ~I sought out a base of operations from which I could start a military force. In the process of doing so, I heard something calling to me from a distant glacier.~ [POQU_16] */
  IF ~~ THEN GOTO 16
END

IF ~~ THEN BEGIN 16 // from: 15.0
  SAY #15515 /* ~It was this... Crenshinibon. It's an artifact so old that it makes me seem young, a crystal shard with magical powers of such magnitude that Kuldahar's Heartstone Gem looks like a child's toy.~ [POQU_17] */
  IF ~~ THEN GOTO 17
END

IF ~~ THEN BEGIN 17 // from: 16.0
  SAY #15516 /* ~Just having it in my possession caused the monstrous creatures of this land to leave their ancient homes and seek me out. Its other powers are too numerous to mention.~ [POQU_18] */
  IF ~~ THEN GOTO 18
END

IF ~~ THEN BEGIN 18 // from: 17.0
  SAY #15519 /* ~Despite the fact that the shard has a somewhat... overbearing... personality, our plans seem to coincide.~ [POQU_19] */
  IF ~~ THEN GOTO 19
END

IF ~~ THEN BEGIN 19 // from: 18.0
  SAY #15520 /* ~As for my lieutenants, they were easy enough to find. All of them were eager to join my cause, except for poor, naive Brother Perdiem.~ [POQU_20] */
  IF ~~ THEN GOTO 20
END

IF ~~ THEN BEGIN 20 // from: 19.0
  SAY #15521 /* ~The guise of an Ilmatari Revered Brother was perfect for traveling and gathering information in Icewind Dale. The form was easy enough to assume.~ [POQU_21] */
  IF ~~ THEN GOTO 21
END

IF ~~ THEN BEGIN 21 // from: 20.0
  SAY #15522 /* ~The information inside of Perdiem's head allowed me to... flesh out the role.~ [POQU_22] */
  IF ~~ THEN GOTO 22
END

IF ~~ THEN BEGIN 22 // from: 21.0
  SAY #15523 /* ~Everything was going well until that annoying Arundel and your good friend, the late Hrothgar, decided to investigate Yxunomei's poorly veiled activities in Dragon's Eye.~ [POQU_23] */
  IF ~~ THEN GOTO 23
END

IF ~~ THEN BEGIN 23 // from: 22.0
  SAY #15524 /* ~If that idiot had been a little more clandestine in her business, no one would have suspected.~ [POQU_24] */
  IF ~~ THEN GOTO 24
END

IF ~~ THEN BEGIN 24 // from: 23.0
  SAY #15525 /* ~To stall Yxunomei and seal off Icewind Dale, I used Crenshinibon to freeze the passes... but not quickly enough to prevent Hrothgar's band from starting their expedition.~ [POQU_25] */
  IF ~~ THEN GOTO 25
END

IF ~~ THEN BEGIN 25 // from: 24.0
  SAY #15526 /* ~I had Kreg Frostbeard and his giants cause the avalanche that crushed Hrothgar, Accalia, and those other fools.~ [POQU_26] */
  IF ~~ THEN GOTO 26
END

IF ~~ THEN BEGIN 26 // from: 25.0
  SAY #15528 /* ~After that, I didn't really care what you were doing... until you seized the Heartstone Gem from Yxunomei.~ [POQU_27] */
  IF ~~ THEN GOTO 27
END

IF ~~ THEN BEGIN 27 // from: 26.0
  SAY #15532 /* ~I thought that Arundel would be the only person capable of using it. When I killed him, I thought the threat was ended.~ [POQU_28] */
  IF ~~ THEN GOTO 28
END

IF ~~ THEN BEGIN 28 // from: 27.0
  SAY #15538 /* ~I certainly didn't expect you to take the gem to Larrel in the Severed Hand. Very clever. Unfortunately, your actions since that event have been... inconsequential.~ [POQU_29] */
  IF ~~ THEN GOTO 29
END

IF ~~ THEN BEGIN 29 // from: 28.0
  SAY #15539 /* ~During your extended bloody trek through Upper Dorn's, Wyrm's Tooth, and Lower Dorn's, I was building up forces elsewhere... outside of Easthaven, to be specific.~ [POQU_30] */
  IF ~~ THEN GOTO 30
END

IF ~~ THEN BEGIN 30 // from: 29.0
  SAY #15540 /* ~So, you see, the destruction of my forces here simply prevents me from having reserve troops during my conquest of the Dale.~ [POQU_31] */
  IF ~~ THEN GOTO 31
END

IF ~~ THEN BEGIN 31 // from: 30.0
  SAY #15541 /* ~It's a good thing you can't see Easthaven now. It would probably break you to see how easy it is to crush houses and cause temples to explode. Everything you've done is pointless.~ [POQU_32] */
  IF ~~ THEN GOTO 32
END

IF ~~ THEN BEGIN 32 // from: 31.0
  SAY #15542 /* ~I am the beginning and the end of this story. I, and *only* I, will determine how it plays out. Goodbye.~ [POQU_33] */
  IF ~~ THEN DO ~Enemy()
~ EXIT
END

IF ~~ THEN BEGIN 33 // from: 10.1
  SAY #15543 /* ~If you seek resolution, I shall give it to you. Farewell.~ [POQU_34] */
  IF ~~ THEN DO ~Enemy()
~ EXIT
END
