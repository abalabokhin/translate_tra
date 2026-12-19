// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : OHHDECOY.DLG
// source   : data/Hexxat.bif
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~OHHDECOY~

IF ~  NumTimesTalkedTo(0)
~ THEN BEGIN 0 // from:
  SAY #85637 /* ~I am Korkorran. You have entered my home without my invitation, <PRO_RACE>. I hope you have a good explanation for doing so.~ [OH85637] */
  IF ~  See("OHHPHREY")
!Dead("OHHPHREY")
~ THEN REPLY #85655 /* ~I've an explanation, but I doubt it's one you'll find particularly satisfying.~ */ DO ~SetGlobal("OHH_phreya","OH7300",14)
~ EXTERN ~OHHPHREY~ 56
  IF ~  OR(2)
!See("OHHPHREY")
Dead("OHHPHREY")
~ THEN REPLY #85655 /* ~I've an explanation, but I doubt it's one you'll find particularly satisfying.~ */ DO ~SetGlobal("OHH_phreya","OH7300",14)
~ GOTO 1
  IF ~  IfValidForPartyDialogue("HEXXAT")
~ THEN REPLY #85656 /* ~This is your place? I'm so sorry, I must have written the address down wrong.~ */ DO ~SetGlobal("OHH_phreya","OH7300",14)
~ EXTERN ~HEXXA25J~ 217
  IF ~  !IfValidForPartyDialogue("HEXXAT")
~ THEN REPLY #85656 /* ~This is your place? I'm so sorry, I must have written the address down wrong.~ */ DO ~SetGlobal("OHH_phreya","OH7300",14)
~ GOTO 1
  IF ~  IfValidForPartyDialogue("HEXXAT")
~ THEN REPLY #85657 /* ~L sends his regards.~ */ DO ~SetGlobal("OHH_phreya","OH7300",14)
~ EXTERN ~HEXXA25J~ 218
  IF ~  !IfValidForPartyDialogue("HEXXAT")
~ THEN REPLY #85657 /* ~L sends his regards.~ */ DO ~SetGlobal("OHH_phreya","OH7300",14)
~ GOTO 2
END

IF ~~ THEN BEGIN 1 // from: 0.1 0.3
  SAY #85638 /* ~You will join my legion of the dead!~ [OH85638] */
  IF ~~ THEN DO ~ActionOverride("OHHPHREY",Enemy())
Enemy()
~ EXIT
END

IF ~~ THEN BEGIN 2 // from: 0.5 4.4
  SAY #85639 /* ~I'll let you go, <PRO_RACE>, on the condition that you deliver a message to your master.~ [OH85639] */
  IF ~  IfValidForPartyDialogue("HEXXAT")
~ THEN REPLY #85658 /* ~I can do that.~ */ EXTERN ~HEXXA25J~ 219
  IF ~  !IfValidForPartyDialogue("HEXXAT")
~ THEN REPLY #85658 /* ~I can do that.~ */ GOTO 4
  IF ~~ THEN REPLY #85659 /* ~He's no master of mine.~ */ GOTO 4
  IF ~~ THEN REPLY #85660 /* ~I'll deliver him a message all right, but not the one you wish to send.~ */ GOTO 3
END

IF ~~ THEN BEGIN 3 // from: 2.3
  SAY #85640 /* ~Your deaths will speak eloquently enough!~ [OH85640] */
  IF ~~ THEN DO ~ActionOverride("OHHPHREY",Enemy())
Enemy()
~ EXIT
END

IF ~~ THEN BEGIN 4 // from: 2.1 2.2
  SAY #85641 /* ~Tell "L" that Korkorran serves him no longer. That I'd not see him destroyed, but neither will I hesitate to destroy him if he crosses me again. Can you tell him that for me?~ [OH85641] */
  IF ~~ THEN REPLY #85661 /* ~Actually, I can't. I've never had a chance to meet the man.~ */ GOTO 5
  IF ~  IfValidForPartyDialogue("HEXXAT")
~ THEN REPLY #85662 /* ~Sure. Not a problem.~ */ EXTERN ~HEXXA25J~ 221
  IF ~  !IfValidForPartyDialogue("HEXXAT")
~ THEN REPLY #85662 /* ~Sure. Not a problem.~ */ GOTO 6
  IF ~  IfValidForPartyDialogue("HEXXAT")
~ THEN REPLY #85663 /* ~I'd rather tell him I've dealt with you.~ */ EXTERN ~HEXXA25J~ 222
  IF ~  !IfValidForPartyDialogue("HEXXAT")
~ THEN REPLY #85663 /* ~I'd rather tell him I've dealt with you.~ */ GOTO 2
END

IF ~~ THEN BEGIN 5 // from: 4.0
  SAY #85642 /* ~Ah. Well, your deaths should send the message clearly enough.~ [OH85642] */
  IF ~~ THEN DO ~ActionOverride("OHHPHREY",Enemy())
Enemy()
~ EXIT
END

IF ~~ THEN BEGIN 6 // from: 4.2
  SAY #85643 /* ~Good. Then go, now, before I change my mind.~ [OH85643] */
  IF ~~ THEN DO ~SetGlobalTimer("OHHDECOYWARNED","LOCALS",1000)
~ EXTERN ~OHHPHREY~ 55
END

IF ~  !NumberOfTimesTalkedTo(0)
~ THEN BEGIN 7 // from:
  SAY #85664 /* ~I told you to leave this place, <PRO_RACE>. You should have listened.~ [OH85664] */
END
