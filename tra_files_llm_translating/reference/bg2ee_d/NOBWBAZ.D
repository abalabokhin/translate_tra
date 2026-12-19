// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : NOBWBAZ.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~NOBWBAZ~

IF ~RandomNum(5,1)
~ THEN BEGIN 0 // from:
  SAY #9783 /* ~I think the answer to that question is playing itself out as we speak.~ */
  IF ~~ THEN REPLY #9784 /* ~You think so? I cannot wait for the final act of this play, then... I am sure it will be worth waiting for.~ */ GOTO 1
  IF ~~ THEN REPLY #9785 /* ~Oh, it will not disappoint, I'm sure. I've rehearsed the scene in my mind time and time again.~ */ GOTO 2
  IF ~~ THEN REPLY #9786 /* ~When the heart beats true, its song is a delight to hear.~ */ GOTO 3
END

IF ~~ THEN BEGIN 1 // from: 0.0
  SAY #9787 /* ~Your heart is heavy with lust and burning desire, and beats proudly and strongly... but shall it be mine, or is it another's?~ */
  IF ~~ THEN JOURNAL #10106 /* ~Getting inside the asylum

With the vampires defeated and Saemon fled, Sime said that Bodhi was probably behind the pirate's treachery. I must work quickly to gain access to the asylum. Sime said to go to the local tavern and speak to a man named Sanik. She, meanwhile, would scout around and meet me at the pass leading to the asylum itself.~ */ EXIT
END

IF ~~ THEN BEGIN 2 // from: 0.1
  SAY #9788 /* ~It is yours certainly, Viconia. But do be gentle with it.~ */
  IF ~~ THEN JOURNAL #10106 /* ~Getting inside the asylum

With the vampires defeated and Saemon fled, Sime said that Bodhi was probably behind the pirate's treachery. I must work quickly to gain access to the asylum. Sime said to go to the local tavern and speak to a man named Sanik. She, meanwhile, would scout around and meet me at the pass leading to the asylum itself.~ */ EXIT
END

IF ~~ THEN BEGIN 3 // from: 0.2
  SAY #9789 /* ~*chuckle* All right, my heart is not your plaything just yet, so let's move on, shall we?~ */
  IF ~~ THEN JOURNAL #10106 /* ~Getting inside the asylum

With the vampires defeated and Saemon fled, Sime said that Bodhi was probably behind the pirate's treachery. I must work quickly to gain access to the asylum. Sime said to go to the local tavern and speak to a man named Sanik. She, meanwhile, would scout around and meet me at the pass leading to the asylum itself.~ */ EXIT
END

IF ~RandomNum(5,2)
~ THEN BEGIN 4 // from:
  SAY #9828 /* ~Hmm... I am wondering this: Do you ever entertain the notion of marriage?~ [VICONI78] */
  IF ~~ THEN JOURNAL #10107 /* ~Getting inside the asylum

The barkeep at the Vulgar Monkey told me that the assassin who killed Sanik was sent by Lady Galvena, the mistress of the local Courtesan's Guild and a woman of power and wealth in Brynnlaw.~ */ EXIT
END

IF ~RandomNum(5,3)
~ THEN BEGIN 5 // from:
  SAY #9829 /* ~Of course I have. Who doesn't? ~ */
  IF ~~ THEN JOURNAL #10108 /* ~Helping Tiris in Trademeet

I returned to Tiris to tell him the good news... that Rejiek Hidesman and the other skin dancer, Darsidian, were finally dead and Raissa was restored... but he had already received it. Raissa and he had left to be married, and his parents were overjoyed. Sometimes things work out, it seems.~ */ EXIT
END

IF ~RandomNum(5,4)
~ THEN BEGIN 6 // from:
  SAY #9830 /* ~Not really, no. I've got other things to think about.~ */
  IF ~~ THEN JOURNAL #10109 /* ~The prophecy of Sekolah

The high priestess wants me to go to the rebel, Prince Villynaty, and ally with him instead because the king is mad and destroying her people. I refused her offer, although she told me to come back if I changed my mind.~ */ EXIT
END

IF ~RandomNum(5,5)
~ THEN BEGIN 7 // from:
  SAY #9831 /* ~What am I to do with you? You show no remorse, yet at the same time, you are so devoid of malice. What am I to do at all?~ */
  IF ~~ THEN REPLY #10110 /* ~No, you actually haven't.~ */ GOTO 8
  IF ~~ THEN REPLY #10111 /* ~I pray you have not forgotten my intention to reconcile with my Lady Maria. 'Tis not a duty I care to postpone for long.~ [KELDOR94] */ GOTO 9
  IF ~~ THEN REPLY #10112 /* ~No... nor am I particularly interested in hearing the tale.~ */ GOTO 10
END

IF ~~ THEN BEGIN 8 // from: 7.0
  SAY #10113 /* ~I had worshipped the Spider Queen for an age and a half, longer than you have been alive, but there came a time when my faith in Lolth was no more.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 9 // from: 7.1
  SAY #10114 /* ~I lapsed when a child... a baby... was to die: It would not have made Lolth stronger or more influential or made her a greater deity. I lost my will that day.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 10 // from: 7.2
  SAY #10115 /* ~One of the lesser priestesses noticed my hesitation, and she took the babe's life herself, eager to usurp my place in Lolth's favor.~ */
  IF ~~ THEN JOURNAL #10116 /* ~The prophecy of Sekolah

High Priestess Senityili informed me that the only way to get through the doors to the rebel encampment was to find the key... Sekolah's Tooth, which was stolen by a drow and hidden long ago in an area directly to the south.~ */ EXIT
END
