// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : BINKY.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~BINKY~

IF ~True()
~ THEN BEGIN 0 // from:
  SAY #18674 /* ~Indeed it is. I have had years of pain and anguish to consider my sins. I can offer to you nothing other than my sorrow, Valygar, if I have brought you pain.~ */
  IF ~~ THEN REPLY #18699 /* ~I will travel with you for as long as I can, <CHARNAME>. Without you, I would still be hiding in the forest. You have my thanks and my company for as long as you wish it.~ */ GOTO 1
  IF ~~ THEN REPLY #18700 /* ~I shall return to my home here in the city, then. If you change your mind, I shall be there for a short while before I leave for good. I wish you well on your journey, my friend.~ */ GOTO 2
END

IF ~~ THEN BEGIN 1 // from: 0.0
  SAY #18681 /* ~I would ask one thing of you, Valygar Corthala, although I know you have no reason to grant it to me.~ */
  IF ~~ THEN REPLY #18683 /* ~I would wish to see the sky of my homeworld one final time. To be at peace, knowing that I have died in the place I was born so long ago.~ */ GOTO 3
  IF ~~ THEN REPLY #18684 /* ~This... this is not a trick?~ */ GOTO 4
END

IF ~~ THEN BEGIN 2 // from: 0.1 5.1
  SAY #18682 /* ~I... I don't... what would you ask of me?~ */
  IF ~~ THEN REPLY #18685 /* ~It is no trick, my descendant. I have no strength left for tricks, nor any desire. I humbly beg it of you.~ */ GOTO 3
  IF ~~ THEN REPLY #18686 /* ~You are not the man I expected, Lavok. I... I shall do as you ask.~ */ GOTO 4
END

IF ~~ THEN BEGIN 3 // from: 1.0 2.0
  SAY #18687 /* ~My family's vow has been fulfilled, and I am now safe... and yet I feel little satisfaction. I had no idea it would be like this.~ [VALYGA76] */
  IF ~~ THEN REPLY #18689 /* ~If you had asked me such a question even a day ago, I would have answered that such redemption was impossible. Now I am not so sure.~ [VALYGA77] */ GOTO 5
  IF ~~ THEN REPLY #18690 /* ~I think, perhaps, that I do not know all that I think I do... I have not seen as much of the world as I thought I did. A disturbing realization.~ [VALYGA78] */ GOTO 6
END

IF ~~ THEN BEGIN 4 // from: 1.1 2.1
  SAY #18688 /* ~Could he actually have been redeemed? After all that time? Did he actually fight that demon to prevent it from escaping the sphere?~ [VALYGA99] */
  IF ~~ THEN DO ~EscapeArea()
~ EXIT
END

IF ~~ THEN BEGIN 5 // from: 3.0
  SAY #18691 /* ~I would continue to travel with you if you would allow me. If there is so much I am not aware of, I must discover it. Will you have me?~ [VALYGA79] */
  IF ~~ THEN REPLY #18696 /* ~I do not think it would be wise, Valygar. I suggest you find your own way.~ */ GOTO 6
  IF ~~ THEN REPLY #18697 /* ~I've no desire to travel with a useless lout like yourself. You haven't seen nearly half the world as I have, and I'll not be the one to teach it to a mewling brat like yourself.~ */ GOTO 2
END

IF ~~ THEN BEGIN 6 // from: 3.1 5.0
  SAY #18693 /* ~He is dead. Lavok the necromancer is finally dead... I can scarce believe it.~ [VALYGA75] */
  IF ~~ THEN DO ~EscapeArea()
~ EXIT
END
