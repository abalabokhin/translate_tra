// creator  : /tmp/.mount_NearInhFdnjM/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Icewind Dale Enhanced Edition
// resource : DBELHIFE.DLG
// source   : data/DLGFILE.bif
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~DBELHIFE~

IF ~  NumberOfTimesTalkedTo(0)
~ THEN BEGIN 0 // from:
  SAY #15582 /* ~*You* again. I admire your persistence, but come now... I think it is time you accepted the fact that it is not within *your* power to stop me.~ [BELH_01] */
  IF ~~ THEN REPLY #15583 /* ~Why don't you step away from that stone, and I'll show you just what I am capable of?~ */ GOTO 19
  IF ~~ THEN REPLY #15584 /* ~Enough talk, Poquelin—or whoever you are. This time there will be no escape for you.~ */ GOTO 1
  IF ~~ THEN REPLY #15592 /* ~Silence! Your lies sicken me.~ */ GOTO 13
END

IF ~~ THEN BEGIN 1 // from: 0.1
  SAY #15593 /* ~Escape? I assure you... I have no intention of fleeing. I would have finished you back at Dorn's Deep were it not for the fact that Crenshinibon willed it otherwise.~ [BELH_02] */
  IF ~~ THEN REPLY #15595 /* ~Sounds to me like you are nothing but a pawn to Crenshinibon, a mindless puppet that dances at its whim.~ */ GOTO 2
  IF ~~ THEN REPLY #15726 /* ~The Shard will not save you this time. Now you shall pay for your villainy.~ */ GOTO 19
END

IF ~~ THEN BEGIN 2 // from: 1.0
  SAY #15749 /* ~I am not interested in your feeble-minded perceptions. The Shard is nothing but a tool to me.~ [BELH_03] */
  IF ~~ THEN GOTO 3
END

IF ~~ THEN BEGIN 3 // from: 2.0
  SAY #15750 /* ~I have used its power to further my plans and gain advantage where none existed before. I am *its* master.~ [BELH_04] */
  IF ~~ THEN REPLY #15753 /* ~Nevertheless, your conquest is at an end. This land will not fall to you or to the influences of the Shard.~ */ GOTO 6
  IF ~~ THEN REPLY #15754 /* ~Now who's being feeble-minded? It is you who has been used by Crenshinibon. And now that you have failed to serve its purposes, the Shard has betrayed you.~ */ GOTO 4
  IF ~~ THEN REPLY #15755 /* ~Believe what you wish. Now you must die.~ */ GOTO 19
END

IF ~~ THEN BEGIN 4 // from: 3.1
  SAY #15756 /* ~Please. Do not insult me with such transparent lies. Deception is a delicate art form and should not be practiced by one as clumsy and inexperienced as yourself.~ [BELH_05] */
  IF ~~ THEN REPLY #15763 /* ~Unfortunately for you, I am not so clumsy and inexperienced in the ways of battle.~ */ GOTO 19
  IF ~~ THEN REPLY #15764 /* ~It is no lie. How do you think we got here? The Shard led us to you. It *wants* us to destroy you.~ */ GOTO 5
END

IF ~~ THEN BEGIN 5 // from: 4.1
  SAY #15765 /* ~Impossible! Crenshinibon serves me. It has obeyed my commands all along, aiding my cause and—~ [BELH_06] */
  IF ~~ THEN REPLY #15766 /* ~It served you only to serve itself. Its evil is fueled by the desire for conquest. But reopening this portal is not conquest... it's madness. What will be left to rule once the minions of Hell are set free in this world?~ */ GOTO 6
END

IF ~~ THEN BEGIN 6 // from: 3.0 5.0 15.2 18.0
  SAY #15767 /* ~I care nothing for ruling *this* miserable land. The scope of my desire is far beyond your mortal comprehension.~ [BELH_07] */
  IF ~~ THEN GOTO 7
END

IF ~~ THEN BEGIN 7 // from: 6.0
  SAY #15768 /* ~I exist solely for the purpose of corrupting the corruptible. To me, this world is nothing but a fertile field, a vast crop of temptable souls.~ [BELH_08] */
  IF ~~ THEN GOTO 8
END

IF ~~ THEN BEGIN 8 // from: 7.0
  SAY #15769 /* ~And now... it is harvest time! Consider yourselves fortunate! You alone shall witness this historical moment!~ [BELH_09] */
  IF ~~ THEN DO ~StartCutSceneMode()
StartCutScene("eePoqct1")
~ EXIT
END

IF ~  Global("End_Portal","GLOBAL",1)
~ THEN BEGIN 9 // from:
  SAY #15770 /* ~Behold! The circle is complete! What was undone so long ago has been done once more. The doors to the Lower Planes have been thrown wide!~ [BELH_10] */
  IF ~~ THEN GOTO 10
END

IF ~~ THEN BEGIN 10 // from: 9.0
  SAY #15771 /* ~And now my brethren are free to plunder this world for its immortal spoils. Soon, the ranks of the Blood War army will swell with thousands of fresh souls!~ [BELH_11] */
  IF ~  Global("SPRITE_IS_DEADEverard","GLOBAL",0)
~ THEN EXTERN ~DEVERARD~ 35
  IF ~  Global("SPRITE_IS_DEADEverard","GLOBAL",1)
~ THEN REPLY #15773 /* ~Too bad you won't be around to see it. Your time in this world is over.~ */ GOTO 20
END

IF ~  Global("End_Portal","GLOBAL",2)
~ THEN BEGIN 11 // from:
  SAY #15774 /* ~Fools! Do you think you can defeat me so easily?! The priest has done nothing but delay the inevitable!~ [BELH_12] */
  IF ~~ THEN GOTO 12
END

IF ~~ THEN BEGIN 12 // from: 11.0
  SAY #15778 /* ~I still possess the secrets of unlocking the portal! It is only a matter of time before I open the gate once more.~ [BELH_13] */
  IF ~~ THEN REPLY #15781 /* ~You won't get the chance. Your time is over.~ */ GOTO 20
END

IF ~~ THEN BEGIN 13 // from: 0.2
  SAY #15782 /* ~Perhaps you are nauseated by the realization that my actions, however appalling they might seem, serve a greater good.~ [BELH_14] */
  IF ~~ THEN REPLY #15796 /* ~Greater good? You're a fiend... what could an evil creature such as yourself possibly know about goodness?~ */ GOTO 14
  IF ~~ THEN REPLY #15798 /* ~I don't think so. I think I am sickened by the fact that I am looking at you standing there, still breathing.~ */ GOTO 19
END

IF ~~ THEN BEGIN 14 // from: 13.0
  SAY #15799 /* ~That's the problem with you mortals... you have always had such trouble coming to terms with abstract concepts such as good and evil.~ [BELH_15] */
  IF ~~ THEN GOTO 15
END

IF ~~ THEN BEGIN 15 // from: 14.0
  SAY #15802 /* ~When will you ever learn that there *is* no black and white? You call me evil... what is it that I have done that affronts your moral sensibilities so?~ [BELH_16] */
  IF ~~ THEN REPLY #15804 /* ~You are a corruptor of men and a sacker of peaceful towns and villages.~ */ GOTO 16
  IF ~~ THEN REPLY #15806 /* ~The fact that you exist is an affront to me. Prepare to die!~ */ GOTO 19
  IF ~~ THEN REPLY #15807 /* ~I call you evil because you *are* evil, plain and simple, black and white. Your plans to conquer this land clearly demonstrate your true nature.~ */ GOTO 6
END

IF ~~ THEN BEGIN 16 // from: 15.0
  SAY #15808 /* ~True, I've destroyed a couple of towns here and there, but since the beginning of time, men have done that and more. You call it war, and suddenly it is no longer morally depraved?~ [BELH_17] */
  IF ~~ THEN GOTO 17
END

IF ~~ THEN BEGIN 17 // from: 16.0
  SAY #15854 /* ~As for a corruptor of men... those that have allied with me did so of their own free will. I just present the path, the choosing is always left up to the mortals. It is they who must decide whether they will or will not be tempted.~ [BELH_18] */
  IF ~~ THEN REPLY #15857 /* ~What about Arundel? Was it his choice to be murdered by your hand?~ */ GOTO 18
END

IF ~~ THEN BEGIN 18 // from: 17.0
  SAY #15858 /* ~Well... you cannot make wine without crushing a few grapes. The elimination of the old druid was a necessary means to an end.~ [BELH_19] */
  IF ~~ THEN REPLY #15861 /* ~How many more people will it be *necessary* for you to crush in order to complete your conquest?~ */ GOTO 6
END

IF ~~ THEN BEGIN 19 // from: 0.0 1.1 3.2 4.0 13.1 15.1
  SAY #15862 /* ~There is no need for such empty threats. The only reason you are still alive is because I want you to witness this historical moment.~ [BELH_20] */
  IF ~~ THEN DO ~StartCutSceneMode()
StartCutScene("eePoqct1")
~ EXIT
END

IF ~~ THEN BEGIN 20 // from: 10.1 12.0
  SAY #15863 /* ~Over? Over?! On the contrary, my time has only just begun!~ [BELH_21] */
  IF ~~ THEN DO ~Enemy()
StartCutSceneMode()
StartCutScene("eePoqCng")
~ EXIT
END
