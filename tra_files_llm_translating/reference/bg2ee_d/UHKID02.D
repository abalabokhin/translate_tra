// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : UHKID02.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~UHKID02~

IF ~~ THEN BEGIN 0 // from:
  SAY #33393 /* ~Yeah! I want t' be a ranger and protect the village!~ */
  IF ~~ THEN EXTERN ~UHKID03~ 0
END

IF ~~ THEN BEGIN 1 // from:
  SAY #33398 /* ~And some ale, Dirbert! Don't forget the ale!~ */
  IF ~~ THEN EXTERN ~UHKID03~ 2
END

IF ~~ THEN BEGIN 2 // from:
  SAY #33408 /* ~Yay! I'm so excited!~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 3 // from:
  SAY #33411 /* ~Awwww...~ */
  IF ~~ THEN EXTERN ~UHKID03~ 3
END

IF ~~ THEN BEGIN 4 // from:
  SAY #33419 /* ~But your ma'd sure be mad if ya hacked off an arm. Me, I want the ale.~ */
  IF ~~ THEN EXTERN ~UHKID03~ 5
END

IF ~~ THEN BEGIN 5 // from:
  SAY #33423 /* ~Yeah, please? Couldn't you, please, <PRO_SIRMAAM>?~ */
  IF ~~ THEN REPLY #33424 /* ~Very well. I'll buy you some swords and some ale.~ */ EXTERN ~UHKID01~ 4
  IF ~~ THEN REPLY #33426 /* ~*sigh* Fine. But you're getting swords and nothing else.~ */ EXTERN ~UHKID01~ 5
  IF ~~ THEN REPLY #33427 /* ~*sigh* Fine. But you're getting ale and nothing else.~ */ EXTERN ~UHKID01~ 6
  IF ~~ THEN REPLY #33428 /* ~I said no, and I meant it.~ */ EXTERN ~UHKID01~ 8
END

IF ~~ THEN BEGIN 6 // from:
  SAY #33434 /* ~Yeah! Pleeeeaaaassse?~ */
  IF ~~ THEN EXTERN ~UHKID03~ 7
END

IF ~~ THEN BEGIN 7 // from:
  SAY #33443 /* ~Why, <PRO_HESHE>'s gone insane!~ */
  IF ~~ THEN EXTERN ~UHKID03~ 8
END

IF ~~ THEN BEGIN 8 // from:
  SAY #33446 /* ~Yeah, a thief! This ain't fair! I saved up lots for that gold!~ */
  IF ~~ THEN EXTERN ~UHKID03~ 9
END

IF ~~ THEN BEGIN 9 // from:
  SAY #33455 /* ~But I really, really wanted to be an adventurer...~ */
  IF ~~ THEN DO ~SetGlobal("AdventureTime","AR1100",1)
~ EXIT
END

IF ~~ THEN BEGIN 10 // from:
  SAY #33482 /* ~Dibs on the ale!~ */
  IF ~~ THEN EXTERN ~UHKID03~ 11
END

IF ~~ THEN BEGIN 11 // from:
  SAY #33492 /* ~Yay! Let's go drink it now!~ */
  IF ~~ THEN EXTERN ~UHKID01~ 22
END

IF ~Global("DirbertMission","GLOBAL",0)
!GlobalGT("ParentsUpset","GLOBAL",0)
!Dead("uhkid01")
!StateCheck("uhkid01",STATE_SLEEPING)
!Dead("uhkid03")
!StateCheck("uhkid03",STATE_SLEEPING)
Global("TalkedToDerbert","GLOBAL",1)
~ THEN BEGIN 12 // from:
  SAY #33507 /* ~Aw, couldn't you just even consider buyin' us somethin'? Our parents won't let us do nothin'!~ */
  IF ~~ THEN EXTERN ~UHKID01~ 9
END

IF ~GlobalGT("DirbertMission","GLOBAL",0)
!GlobalGT("ParentsUpset","GLOBAL",0)
!Dead("uhkid01")
!StateCheck("uhkid01",STATE_SLEEPING)
!Dead("uhkid03")
!StateCheck("uhkid03",STATE_SLEEPING)

~ THEN BEGIN 13 // from:
  SAY #33514 /* ~Ooooh, I'm so excited! Ask <PRO_HIMHER>, Dirbert, ask <PRO_HIMHER>!~ */
  IF ~~ THEN EXTERN ~UHKID01~ 16
END

IF ~~ THEN BEGIN 14 // from:
  SAY #33528 /* ~I... I don't *hic* feeelll welll...~ */
  IF ~~ THEN EXTERN ~UHGIBB01~ 0
END

IF ~~ THEN BEGIN 15 // from:
  SAY #33538 /* ~L-let's get out of here!~ */
  IF ~~ THEN EXTERN ~UHKID01~ 27
END

IF ~Global("DirbertMission","GLOBAL",0)
!GlobalGT("ParentsUpset","GLOBAL",0)
!Dead("uhkid01")
!StateCheck("uhkid01",STATE_SLEEPING)
!Dead("uhkid03")
!StateCheck("uhkid03",STATE_SLEEPING)
Global("TalkedToDerbert","GLOBAL",0)
~ THEN BEGIN 16 // from:
  SAY #37382 /* ~Gosh... you're an adventurer, aren't you? Hey, Dirbert... this <PRO_MANWOMAN>'s an adventurer! Wow!~ */
  IF ~~ THEN EXIT
END
