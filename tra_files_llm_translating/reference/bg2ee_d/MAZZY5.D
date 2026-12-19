// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : MAZZY5.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~MAZZY5~

IF ~~ THEN BEGIN 0 // from:
  SAY #24216 /* ~Slow down, Danno. What's happened? How is Pala hurt?~ */
  IF ~~ THEN EXTERN ~DANNO1~ 1
END

IF ~~ THEN BEGIN 1 // from:
  SAY #24217 /* ~Danno, you fool, you need no potion! She's always loved you. We must go to her. Where is she?~ */
  IF ~~ THEN EXTERN ~DANNO1~ 2
END

IF ~~ THEN BEGIN 2 // from:
  SAY #24218 /* ~Please, <CHARNAME>, we must go to my mother's home.~ */
  IF ~~ THEN REPLY #24219 /* ~I've no time to be sidetracked by your petty personal problems.~ */ GOTO 3
  IF ~~ THEN REPLY #24220 /* ~Why should we? Who are these halflings, Pala and Danno?~ */ GOTO 4
END

IF ~~ THEN BEGIN 3 // from: 2.0
  SAY #24221 /* ~Cruel lout! You dishonor our friendship.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 4 // from: 2.1
  SAY #24222 /* ~Pala is my sister, and Danno is her betrothed. She may be dying; we must go to her.~ */
  IF ~~ THEN REPLY #24223 /* ~We shall accompany you. Lead on.~ */ EXIT
  IF ~~ THEN REPLY #24224 /* ~I haven't enough time. We have other concerns.~ */ EXIT
END

IF ~False()~ THEN BEGIN 5 // from:
  SAY #24306 /* ~Mother, what happened?~ */
  IF ~~ THEN EXTERN ~VARA1~ 0
END

IF ~~ THEN BEGIN 6 // from:
  SAY #24307 /* ~Wallace? Why would he do such a thing?~ */
  IF ~~ THEN EXTERN ~VARA1~ 1
END

IF ~~ THEN BEGIN 7 // from:
  SAY #24308 /* ~I will save you, sister. I swear it!~ */
  IF ~~ THEN GOTO 8
END

IF ~~ THEN BEGIN 8 // from: 7.0
  SAY #24309 /* ~<CHARNAME>, this is something we must do, and quickly. This gnomish peddler, Wallace, will most likely be found near the market square. Let us seek him out there.~ */
  IF ~~ THEN REPLY #24310 /* ~We will search the town until we find the fiend!~ */ GOTO 9
  IF ~~ THEN REPLY #24311 /* ~It is no concern of mine.~ */ GOTO 10
END

IF ~~ THEN BEGIN 9 // from: 8.0 10.1
  SAY #24312 /* ~I thank you. Let us depart forthwith.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 10 // from: 8.1
  SAY #24313 /* ~If you wish to call me friend, it is. Honorable folk would not leave a dying woman to her fate if it could be prevented.~ */
  IF ~~ THEN REPLY #24314 /* ~You are no friend of mine, halfling. Good riddance, I say.~ */ GOTO 11
  IF ~~ THEN REPLY #24315 /* ~I will help you in this quest. Let us make for Trademeet's marketplace and find this gnome, Wallace.~ */ GOTO 9
END

IF ~~ THEN BEGIN 11 // from: 10.0
  SAY #24316 /* ~So be it. Begone! I am no longer one of your companions.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 12 // from:
  SAY #24317 /* ~This is too much. I must find Wallace and unravel this mystery.~ */
  IF ~~ THEN EXTERN ~VARA1~ 2
END

IF ~~ THEN BEGIN 13 // from:
  SAY #24321 /* ~Hold, gnome! I would have words with you.~ */
  IF ~~ THEN EXTERN ~WALL1~ 0
END

IF ~~ THEN BEGIN 14 // from:
  SAY #24322 /* ~It has, though not such a long time for Danno and Pala.~ */
  IF ~~ THEN EXTERN ~WALL1~ 1
END

IF ~~ THEN BEGIN 15 // from:
  SAY #24323 /* ~How so if you've murdered my sister?~ */
  IF ~~ THEN EXTERN ~WALL1~ 2
END

IF ~~ THEN BEGIN 16 // from:
  SAY #24324 /* ~The potion that you've sold Danno is poison. Nothing can cure her. She's been in a coma since she had a sip of it.~ */
  IF ~~ THEN EXTERN ~WALL1~ 3
END

IF ~~ THEN BEGIN 17 // from:
  SAY #24325 /* ~Then who would?~ */
  IF ~~ THEN EXTERN ~WALL1~ 4
END

IF ~~ THEN BEGIN 18 // from:
  SAY #24326 /* ~What is his name, and where is he to be found?~ */
  IF ~~ THEN EXTERN ~WALL1~ 5
END

IF ~~ THEN BEGIN 19 // from:
  SAY #24327 /* ~I believe you, though I'd suggest that your discretion is lacking. Any responsible businessman would be sure that his products were safe. Your products certainly fell well short.~ */
  IF ~~ THEN EXTERN ~WALL1~ 6
END

IF ~~ THEN BEGIN 20 // from:
  SAY #24328 /* ~Very well, Wallace. You didn't know. It seems surreal, <CHARNAME>. It truly does. That my sister's life is truly at risk.~ */
  IF ~~ THEN REPLY #24329 /* ~To the temple then, Mazzy?~ */ GOTO 21
  IF ~~ THEN REPLY #24330 /* ~Enough of this fox chase. We've important matters to attend to.~ */ GOTO 22
END

IF ~~ THEN BEGIN 21 // from: 20.0 22.0
  SAY #24331 /* ~Yes, my friend. I thank you again for your support. I suggest that we seek out the temple superior, Overgold Renwellyn. We've no proof of Barl's guilt other than Wallace's word and my suspicions.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 22 // from: 20.1
  SAY #24332 /* ~Then you go without me. I cannot be so cavalier about the life of my sister.~ */
  IF ~~ THEN REPLY #24333 /* ~Forgive me, Mazzy. I spoke in frustration. We shall go to the temple of Waukeen to find the cleric.~ */ GOTO 21
  IF ~~ THEN REPLY #24334 /* ~Good riddance.~ */ GOTO 23
  IF ~~ THEN REPLY #24335 /* ~Honestly, good halfling, we have more important matters to attend to.~ */ GOTO 24
END

IF ~~ THEN BEGIN 23 // from: 22.1
  SAY #24336 /* ~Begone! I hope to never lay eyes on your cursed and lying form again.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 24 // from: 22.2
  SAY #24337 /* ~No issue holds more importance to me than that of my sister's well-being. Go now, I am no longer one of you.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 25 // from:
  SAY #24393 /* ~Barl, false cleric! You stand accused of attempted murder.~ */
  IF ~~ THEN EXTERN ~BARL~ 0
END

IF ~~ THEN BEGIN 26 // from:
  SAY #24394 /* ~I am Mazzy Fentan. Wallace the peddler bought "potions of love" from you... poisons, in reality. You can no longer claim innocence as the Overgold has found your tools of evil.~ */
  IF ~~ THEN EXTERN ~BARL~ 1
END

IF ~~ THEN BEGIN 27 // from:
  SAY #24395 /* ~You've all but admitted your guilt, Barl. I no longer need to take you alive.~ */
  IF ~~ THEN EXTERN ~BARL~ 2
END

IF ~~ THEN BEGIN 28 // from:
  SAY #24396 /* ~You have committed the ultimate crime, Barl. You have turned your back on goodness and embraced evil. Talona cares not for her bumbling slaves, as you will soon discover.~ */
  IF ~~ THEN EXTERN ~BARL~ 3
END

IF ~False()~ THEN BEGIN 29 // from:
  SAY #24397 /* ~Justice is served. Perhaps Barl has a cure for this disease on his person. We must obtain it and return to Pala.~ [MAZZY79] */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 30 // from:
  SAY #24418 /* ~Of whom do you speak, oaf?~ */
  IF ~~ THEN EXTERN ~GORF1~ 1
END

IF ~False()~ THEN BEGIN 31 // from:
  SAY #24419 /* ~I can stand by and take your insults to myself, but now you have struck an innocent merely to dishonor me. I demand satisfaction, brutish fool!~ */
  IF ~~ THEN EXTERN ~GORF1~ 2
END

IF ~~ THEN BEGIN 32 // from:
  SAY #24420 /* ~A duel, you idiot. You have gone too far. My honor demands satisfaction.~ */
  IF ~~ THEN EXTERN ~GORF1~ 3
END

IF ~~ THEN BEGIN 33 // from:
  SAY #24421 /* ~That is what I said, stupid. Choose a battlefield.~ */
  IF ~~ THEN EXTERN ~GORF1~ 4
END

IF ~~ THEN BEGIN 34 // from:
  SAY #24422 /* ~I shall be there, oaf!~ */
  IF ~~ THEN EXIT
END

IF ~False()~ THEN BEGIN 35 // from:
  SAY #24423 /* ~How dishonorable! The boorishness of the large people never ceases to amaze me.~ [MAZZY84] */
  IF ~~ THEN REPLY #24424 /* ~Do you really want to fight that Gorf idiot? I do not think it wise.~ */ GOTO 36
  IF ~~ THEN REPLY #24425 /* ~You told him, Mazzy! ~ */ GOTO 37
END

IF ~~ THEN BEGIN 36 // from: 35.0
  SAY #24426 /* ~Honor demands risks, my friend. I must defeat the ogre. Let us go within the tavern so I may do so.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 37 // from: 35.1
  SAY #24427 /* ~As honor demands. Let us go within the Copper Coronet.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 38 // from:
  SAY #24433 /* ~Ho, pit manager! I come to duel with the ogre, Gorf. Where is he?~ */
  IF ~~ THEN EXTERN ~SURLY~ 0
END

IF ~~ THEN BEGIN 39 // from:
  SAY #24434 /* ~Will you stand here all day and insult me, or will you tell me where he is?~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 40 // from:
  SAY #24442 /* ~You had best begin the search for a new ogre. Gorf shall not win this fight.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 41 // from:
  SAY #24457 /* ~You shall rue your acts of dishonor.~ */
  IF ~~ THEN EXTERN ~GORF1~ 6
END

IF ~~ THEN BEGIN 42 // from:
  SAY #24459 /* ~It means that I am ready to fight. <CHARNAME>... please watch my belongings. I shall leave them here when I enter the pit.~ */
  IF ~~ THEN EXTERN ~GORF1~ 7
END

IF ~~ THEN BEGIN 43 // from:
  SAY #24467 /* ~We've found a potion that could cure Pala.~ */
  IF ~~ THEN EXTERN ~VARA1~ 4
END

IF ~~ THEN BEGIN 44 // from:
  SAY #24469 /* ~No, Mother, but we have no other choice. Pala is at death's door.~ */
  IF ~~ THEN EXTERN ~VARA1~ 5
END

IF ~False()~ THEN BEGIN 45 // from:
  SAY #24470 /* ~She breathes easier, and color returns to her features. It may be working.~ [MAZZY80] */
  IF ~~ THEN EXTERN ~VARA1~ 6
END

IF ~~ THEN BEGIN 46 // from:
  SAY #24472 /* ~Shush, Pala. You're home now. Everything will be fine.~ */
  IF ~~ THEN EXTERN ~PALA~ 1
END

IF ~~ THEN BEGIN 47 // from:
  SAY #24477 /* ~Gently, Danno. She needs rest. We can speak of this when she is stronger.~ */
  IF ~~ THEN EXTERN ~PALA~ 2
END

IF ~~ THEN BEGIN 48 // from:
  SAY #24478 /* ~She is resting now, and I am most relieved. If all goes well, I shall be ready to leave when Pala awakens again. I shall understand, however, if you cannot wait.~ */
  IF ~~ THEN REPLY #24481 /* ~We can wait. Take care of your sister. We will return.~ */ GOTO 49
  IF ~~ THEN REPLY #24482 /* ~We've been away too long already. We must return to our quest.~ */ GOTO 50
END

IF ~~ THEN BEGIN 49 // from: 48.0
  SAY #24479 /* ~Thank you. Tomorrow...~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 50 // from: 48.1
  SAY #24480 /* ~Go well, <CHARNAME>, I shall remain here if you need me at another time.~ */
  IF ~~ THEN EXIT
END

IF ~False()~ THEN BEGIN 51 // from:
  SAY #24484 /* ~This is the second half of the Rift Device Rod. The completed Rod may be used for the destruction of the Unseeing Eye.~ */
  IF ~~ THEN REPLY #24485 /* ~The mysterious Rift Device
This rod is said to be so destructive that it was cursed by the gods and buried deep within the earth. The ancient god Amaunator and his worshippers were charged with the task of guarding it. Amaunator's fading avatar has allowed you to use it with the expressed purpose of destroying the Unseeing Eye. The avatar asked that you return it when your task is done, as it would be exceptionally dangerous to bring this device above ground.

STATISTICS:

Weight: 1~ */ GOTO 52
  IF ~~ THEN REPLY #24488 /* ~From what the spectral harpists have said, you gather that this bird was once poor Montaron. This would be what Xzar is looking for.

STATISTICS:

Weight: 1~ */ GOTO 53
END

IF ~~ THEN BEGIN 52 // from: 51.0
  SAY #24486 /* ~The store behind this door is small and sells only sundries, trinkets, foodstuffs, or other goods of no real interest or value.~ */
  IF ~~ THEN REPLY #24490 /* ~Renfeld asked that you take him or his remains to a man named Rylock in the Docks District.

STATISTICS:

Weight: 50~ */ EXIT
END

IF ~~ THEN BEGIN 53 // from: 51.1
  SAY #24489 /* ~All of the Harpers that you have met in this area were wearing one of these amulets. Perhaps it somehow identifies one as being a Harper. Could there be a section of this building that can only be accessed by Harpers?

STATISTICS:

Weight: 1~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 54 // from:
  SAY #24495 /* ~It does not befit an aspiring knight to speak in such a manner.~ [MAZZY45] */
  IF ~~ THEN EXTERN ~ANOMENJ~ 1
END

IF ~~ THEN BEGIN 55 // from:
  SAY #24496 /* ~Listen you must, Anomen, if you hope to learn. You are only a youth, so I shall let your insults melt away. I say only what a paladin would say in my place.~ */
  IF ~~ THEN EXTERN ~ANOMENJ~ 2
END

IF ~~ THEN BEGIN 56 // from:
  SAY #24497 /* ~No knight would speak such things.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 57 // from:
  SAY #24531 /* ~Twisted fiend! Only death will stop me from avenging those noble souls that you have stolen!~ [MAZZY86] */
  IF ~~ THEN EXTERN ~SHADEL~ 1
END

IF ~~ THEN BEGIN 58 // from:
  SAY #24532 /* ~I would never join with you! Every fiber in my being would resist.~ [MAZZY87] */
  IF ~~ THEN EXTERN ~SHADEL~ 2
END

IF ~~ THEN BEGIN 59 // from:
  SAY #24533 /* ~You will be fully dead when I am through with you.~ [MAZZY88] */
  IF ~~ THEN EXTERN ~SHADEL~ 3
END

IF ~~ THEN BEGIN 60 // from:
  SAY #24583 /* ~You are angry, my friend. This I understand implicitly. Injustice and indifference have always been the banes of our society. I often suspect that these sins pose more of a danger to us than any dragon ever could.~ [MAZZY67] */
  IF ~~ THEN GOTO 61
END

IF ~~ THEN BEGIN 61 // from: 60.0
  SAY #24584 /* ~~ */
  IF ~~ THEN EXTERN ~NALIAJ~ 18
END

IF ~~ THEN BEGIN 62 // from:
  SAY #24585 /* ~The trappings of one's family and past are not easy to throw away. It takes more than a glimpse of poverty to bring an epiphany to someone.~ */
  IF ~~ THEN EXTERN ~NALIAJ~ 19
END

IF ~~ THEN BEGIN 63 // from:
  SAY #24586 /* ~That may be true, but by casting the rich down, are we not merely creating a new impoverished class?~ */
  IF ~~ THEN EXTERN ~NALIAJ~ 20
END

IF ~~ THEN BEGIN 64 // from:
  SAY #24587 /* ~~ */
  IF ~~ THEN GOTO 65
END

IF ~~ THEN BEGIN 65 // from: 64.0
  SAY #24588 /* ~Allow me to tell you a tale. In a distant barony, there was a village, lorded over by a cruel baron given to excesses of body and spirit.~ */
  IF ~~ THEN GOTO 66
END

IF ~~ THEN BEGIN 66 // from: 65.0
  SAY #24589 /* ~Now, it came to pass that a man named Kalos fell in love with a woman named Dana. A marriage was set for after harvest. Kalos and Dana were filled with joy.~ */
  IF ~~ THEN GOTO 67
END

IF ~~ THEN BEGIN 67 // from: 66.0
  SAY #24590 /* ~Soon after, the baron came to the village collecting taxes. He saw the beautiful Dana, and he had his guards take her so that he could possess her.~ */
  IF ~~ THEN GOTO 68
END

IF ~~ THEN BEGIN 68 // from: 67.0
  SAY #24591 /* ~When Kalos heard Dana was gone, he and his friends took up what arms they could. They stormed the baron's manor unthinking, like men gone berserk. ~ */
  IF ~~ THEN GOTO 69
END

IF ~~ THEN BEGIN 69 // from: 68.0
  SAY #24592 /* ~~ */
  IF ~~ THEN GOTO 70
END

IF ~~ THEN BEGIN 70 // from: 69.0
  SAY #24593 /* ~~ */
  IF ~~ THEN GOTO 71
END

IF ~~ THEN BEGIN 71 // from: 70.0
  SAY #24594 /* ~Anyone can be weak, Nalia. We like to hope that the oppressed never become the oppressor, that we would behave better than those above. Alas, it is not always so.~ */
  IF ~~ THEN EXTERN ~NALIAJ~ 22
END

IF ~~ THEN BEGIN 72 // from:
  SAY #24597 /* ~That is all I can ask, Nalia. In the meantime, as I have heard it said: We be adventurers; let us adventure.~ */
  IF ~~ THEN EXIT
END

IF ~False()~ THEN BEGIN 73 // from:
  SAY #24724 /* ~Goodman Valygar! I tire. Would you please prepare my bedroll and fetch extra wood for the fire? There seems to be a chill in the air.~ [MAZZY50] */
  IF ~~ THEN EXTERN ~VALYGARJ~ 0
END

IF ~~ THEN BEGIN 74 // from:
  SAY #24725 /* ~My equipment needs a measure of cleaning as well. If you are through with your own preparations, would you see to this?~ */
  IF ~~ THEN EXTERN ~VALYGARJ~ 1
END

IF ~~ THEN BEGIN 75 // from:
  SAY #24726 /* ~~ */
  IF ~~ THEN EXTERN ~VALYGARJ~ 2
END

IF ~~ THEN BEGIN 76 // from:
  SAY #24727 /* ~I did not intend to burden. Indeed, I thought the role would flatter. Every knight needs a squire; I had hoped you would be honored.~ */
  IF ~~ THEN EXTERN ~VALYGARJ~ 3
END

IF ~~ THEN BEGIN 77 // from:
  SAY #24728 /* ~Perhaps I should have made a formal request, but... I am new to this as well... There is none other more fit to be my squire. You are a gentleman... a friend. ~ */
  IF ~~ THEN EXTERN ~VALYGARJ~ 4
END

IF ~~ THEN BEGIN 78 // from:
  SAY #24729 /* ~Have I erred? Just what?~ */
  IF ~~ THEN EXTERN ~VALYGARJ~ 5
END
