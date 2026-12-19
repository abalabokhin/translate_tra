// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : OHDTREAD.DLG
// source   : data/25Dialog.bif
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~OHDTREAD~

IF ~~ THEN BEGIN 0 // from:
  SAY #75743 /* ~Get back, mistress! I'll make short work of these intruders!~ [OH75743] */
  IF ~  !IfValidForPartyDialogue("DORN")
~ THEN REPLY #75744 /* ~Listen to your mistress—Treadsoft, was it? I've no wish to harm you further.~ */ EXTERN ~OHDYARR~ 1
  IF ~  IfValidForPartyDialogue("DORN")
~ THEN REPLY #75744 /* ~Listen to your mistress—Treadsoft, was it? I've no wish to harm you further.~ */ EXTERN ~DORNJ~ 504
  IF ~~ THEN REPLY #75745 /* ~Are you mad? You're all but dead as it is!~ */ GOTO 1
  IF ~  !IfValidForPartyDialogue("DORN")
~ THEN REPLY #75746 /* ~Valiant words, halfling. But hollow ones.~ */ GOTO 2
  IF ~  IfValidForPartyDialogue("DORN")
~ THEN REPLY #75746 /* ~Valiant words, halfling. But hollow ones.~ */ EXTERN ~DORNJ~ 505
END

IF ~~ THEN BEGIN 1 // from: 0.2
  SAY #75747 /* ~It'll take more than a couple scratches to stop me.~ [OH75747] */
  IF ~~ THEN REPLY #75748 /* ~There's more than a couple and they're more than scratches.~ */ GOTO 2
  IF ~~ THEN REPLY #75749 /* ~Didn't that lady tell you to back off a second ago? Why are we arguing about this?~ */ EXTERN ~OHDYARR~ 18
  IF ~  !IfValidForPartyDialogue("DORN")
~ THEN REPLY #75750 /* ~We'll see what it takes to stop you.~ */ GOTO 2
  IF ~  IfValidForPartyDialogue("DORN")
~ THEN REPLY #75750 /* ~We'll see what it takes to stop you.~ */ EXTERN ~DORNJ~ 505
END

IF ~~ THEN BEGIN 2 // from: 0.3 1.0 1.2
  SAY #75757 /* ~It'll take more than the likes of you wretches to give me pause!~ [OH75757] */
  IF ~~ THEN EXTERN ~OHDYARR~ 1
END

IF ~~ THEN BEGIN 3 // from:
  SAY #75759 /* ~Yes, mistress.~ [OH75759] */
  IF ~~ THEN REPLY #75760 /* ~All right. Now that we've got that out of the way: I'm <CHARNAME>. I didn't catch your name.~ */ EXTERN ~OHDYARR~ 2
  IF ~  IfValidForPartyDialogue("DORN")
~ THEN REPLY #75761 /* ~Hey, Dorn, see anything familiar here? "Yes, mistress, whatever you say, master"... ringing any bells for you?~ */ EXTERN ~DORNJ~ 508
  IF ~  !IfValidForPartyDialogue("DORN")
~ THEN REPLY #75762 /* ~You should have listened to your mistress when you had the chance, halfling.~ */ GOTO 4
  IF ~  IfValidForPartyDialogue("DORN")
~ THEN REPLY #75762 /* ~You should have listened to your mistress when you had the chance, halfling.~ */ EXTERN ~DORNJ~ 507
END

IF ~~ THEN BEGIN 4 // from: 3.2
  SAY #75783 /* ~Die, <PRO_RACE>!~ [OH75783] */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 5 // from:
  SAY #75851 /* ~Stay back! The tree must— Oh, you again.~ [OH75851] */
  IF ~~ THEN EXTERN ~OHDYARR~ 29
END

IF ~~ THEN BEGIN 6 // from:
  SAY #75861 /* ~Stand back, mistress! I'll deal with this lot!~ [OH75861] */
  IF ~~ THEN EXTERN ~OHDYARR~ 31
END

IF ~~ THEN BEGIN 7 // from:
  SAY #75865 /* ~You stink of blood and horror, half-orc. I'll not stand in your way—in fact, I'll help you into the gorge. I'm sure you'll find it most accommodating.~ [OH75865] */
  IF ~~ THEN EXTERN ~OHDYARR~ 28
END

IF ~~ THEN BEGIN 8 // from:
  SAY #75877 /* ~Mistress, beware! They mean you harm!~ [OH75877] */
  IF ~~ THEN EXTERN ~OHDYARR~ 35
END

IF ~~ THEN BEGIN 9 // from:
  SAY #75969 /* ~You dare threaten my mistress? I'll not stand for this!~ [OH75969] */
  IF ~~ THEN EXTERN ~OHDYARR~ 57
END

IF ~~ THEN BEGIN 10 // from:
  SAY #76065 /* ~You'll find it difficult to threaten folks with your skull bashed in!~ [OH76065] */
  IF ~~ THEN DO ~Enemy()
ActionOverride("ohdyarr",Enemy())
~ EXIT
END

IF ~~ THEN BEGIN 11 // from:
  SAY #76121 /* ~My mistress offers you passage into the gorge, and you repay her with insults! I beg you, mistress, reconsider. No good can come from allowing this scum to enter the gorge.~ [OH76121] */
  IF ~~ THEN REPLY #76122 /* ~Your mistress has already made her decision, Treadsoft. Yarrow, if you'd be so kind as to help us into the gorge?~ */ EXTERN ~OHDYARR~ 81
  IF ~~ THEN REPLY #76123 /* ~You missed your calling, Treadsoft. You would have made a great jester.~ */ GOTO 12
  IF ~  CheckStatGT(Player1,13,STR)
CheckStatGT(Player1,12,CHR)
~ THEN REPLY #76124 /* ~You may be right in that, Treadsoft, but I guarantee no good will come of trying to bar our way.~ */ GOTO 16
  IF ~  OR(2)
!CheckStatGT(Player1,13,STR)
!CheckStatGT(Player1,12,CHR)
~ THEN REPLY #76124 /* ~You may be right in that, Treadsoft, but I guarantee no good will come of trying to bar our way.~ */ GOTO 15
END

IF ~~ THEN BEGIN 12 // from: 11.1
  SAY #76125 /* ~What's that supposed to mean?~ [OH76125] */
  IF ~~ THEN REPLY #76126 /* ~Your mistress and her tree are on the verge of death, and with it the tanar'ri shall have its freedom. Yet you say no good can come from allowing us entry to the gorge—a place already filled with darkness and death. In all sincerity, I ask you: How can we possibly make things worse?~ */ GOTO 13
END

IF ~~ THEN BEGIN 13 // from: 12.0
  SAY #76127 /* ~I know not, but listening to your words and seeing your actions, I am certain you could find a way. And I don't trust you not to try.~ [OH76127] */
  IF ~  !CheckStatGT(Player1,13,CHR)
~ THEN REPLY #76128 /* ~Fortunately for us, the decision isn't yours to make. Yarrow, your servant has had his say. Will you listen to him and accept your near-certain death, or take your chances with us?~ */ EXTERN ~OHDYARR~ 84
  IF ~  CheckStatGT(Player1,13,CHR)
~ THEN REPLY #76128 /* ~Fortunately for us, the decision isn't yours to make. Yarrow, your servant has had his say. Will you listen to him and accept your near-certain death, or take your chances with us?~ */ EXTERN ~OHDYARR~ 85
END

IF ~~ THEN BEGIN 14 // from:
  SAY #76132 /* ~I will do as you command, mistress. But I don't have to like it.~ [OH76132] */
  IF ~~ THEN EXTERN ~OHDYARR~ 86
END

IF ~~ THEN BEGIN 15 // from: 11.3
  SAY #76138 /* ~More threats! I'll have your heart out for that, you wretch!~ [OH76138] */
  IF ~~ THEN DO ~Enemy()
ActionOverride("ohdyarr",Enemy())
~ EXIT
END

IF ~~ THEN BEGIN 16 // from: 11.2
  SAY #76139 /* ~More threats? The gorge take you then, vile <PRO_RACE>! When I hear of your inevitable demise, I'll dance a jig, and that's a promise.~ [OH76139] */
  IF ~~ THEN REPLY #76140 /* ~Yarrow. If you'd be so kind as to help us on our way?~ */ EXTERN ~OHDYARR~ 81
END
