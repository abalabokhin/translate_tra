// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : OHHKUNG.DLG
// source   : data/Hexxat.bif
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~OHHKUNG~

IF ~  Global("OHH_kung","OH7100",0)
~ THEN BEGIN 0 // from:
  SAY #83564 /* ~Who dares defile the resting place of Nan Kung Chi?~ [OH83564] */
  IF ~  !IfValidForPartyDialogue("hexxat")
~ THEN REPLY #83565 /* ~I am <CHARNAME>, O wise and noble one. I come seeking the Claw of the Black Leopard.~ */ DO ~SetGlobal("OHH_kung","OH7100",1)
~ GOTO 1
  IF ~  IfValidForPartyDialogue("hexxat")
~ THEN REPLY #83565 /* ~I am <CHARNAME>, O wise and noble one. I come seeking the Claw of the Black Leopard.~ */ DO ~SetGlobal("OHH_kung","OH7100",1)
~ EXTERN ~HEXXATJ~ 416
  IF ~~ THEN REPLY #83566 /* ~Mummies. It HAD to be mummies.~ */ DO ~SetGlobal("OHH_kung","OH7100",1)
~ GOTO 2
  IF ~~ THEN REPLY #83567 /* ~If you think I'm defiling it now, you're really going to hate what comes next.~ */ DO ~SetGlobal("OHH_kung","OH7100",1)
~ GOTO 4
END

IF ~~ THEN BEGIN 1 // from: 0.0
  SAY #83569 /* ~You sought the Black Leopard's Claw, <PRO_RACE>, but have found only death.~ [OH83569] */
  IF ~~ THEN DO ~Enemy()
~ EXIT
END

IF ~~ THEN BEGIN 2 // from: 0.2
  SAY #83570 /* ~What happened to Keno and my spirit guard? Answer me!~ [OH83570] */
  IF ~  Dead("ohhkeno")
Dead("ohhgm01")
Dead("ohhgm02")
Dead("ohhgm03")
~ THEN REPLY #83571 /* ~I'm sorry to have to tell you they've been destroyed.~ */ GOTO 5
  IF ~  OR(4)
!Dead("ohhkeno")
!Dead("ohhgm01")
!Dead("ohhgm02")
!Dead("ohhgm03")
!IfValidForPartyDialogue("hexxat")
~ THEN REPLY #83573 /* ~They had a little mind flayer problem. We helped them out, and they said we could have the Claw of the Black Leopard.~ */ GOTO 3
  IF ~  OR(4)
!Dead("ohhkeno")
!Dead("ohhgm01")
!Dead("ohhgm02")
!Dead("ohhgm03")
IfValidForPartyDialogue("hexxat")
~ THEN REPLY #83573 /* ~They had a little mind flayer problem. We helped them out, and they said we could have the Claw of the Black Leopard.~ */ EXTERN ~HEXXATJ~ 417
  IF ~~ THEN REPLY #83574 /* ~I'll do better than that, you moldering heap of rags. I'll show you.~ */ GOTO 7
END

IF ~~ THEN BEGIN 3 // from: 2.1
  SAY #83577 /* ~There is but one reward for those who seek the Black Leopard's Claw.~ [OH83577] */
  IF ~~ THEN REPLY #83578 /* ~Is it gold? I hope it's gold.~ */ GOTO 4
  IF ~~ THEN REPLY #83582 /* ~If it's death, I'd like to revoke my previous statement regarding my seeking of the Claw of the Black Leopard.~ */ GOTO 4
  IF ~~ THEN REPLY #83944 /* ~Your next death will be your last, Nan Kung Chi.~ */ GOTO 4
END

IF ~~ THEN BEGIN 4 // from: 0.3 3.0 3.1 3.2 6.0 7.0
  SAY #83587 /* ~Die!~ [OH83587] */
  IF ~~ THEN DO ~Enemy()
~ EXIT
END

IF ~~ THEN BEGIN 5 // from: 2.0
  SAY #83588 /* ~Who would dare? Who is responsible for this insult?~ [OH83588] */
  IF ~~ THEN REPLY #83590 /* ~Creatures of the Underdark, O Nan Kung Chi. They died with honor.~ */ GOTO 8
  IF ~~ THEN REPLY #83592 /* ~It was a guy named Alorgoth. We killed him. You should reward us with something. I've heard good things about this "Black Leopard's Claw". How about you give us that?~ */ GOTO 6
  IF ~~ THEN REPLY #83596 /* ~The same <PRO_MANWOMAN> responsible for ending your wretched half-life.~ */ GOTO 7
END

IF ~~ THEN BEGIN 6 // from: 5.1
  SAY #83598 /* ~You would steal my Claw?~ [OH83598] */
  IF ~~ THEN GOTO 4
END

IF ~~ THEN BEGIN 7 // from: 2.3 5.2
  SAY #83599 /* ~You would destroy me, little thing?~ [OH83599] */
  IF ~~ THEN GOTO 4
END

IF ~~ THEN BEGIN 8 // from: 5.0
  SAY #83601 /* ~And what will you die with, <PRO_RACE>? Let us see, shall we?~ [OH83601] */
  IF ~~ THEN DO ~Enemy()
~ EXIT
END
