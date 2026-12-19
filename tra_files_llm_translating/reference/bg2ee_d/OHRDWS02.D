// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : OHRDWS02.DLG
// source   : data/Rasaad.bif
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~OHRDWS02~

IF ~~ THEN BEGIN 0 // from:
  SAY #99942 /* ~Maybe <PRO_HESHE>'s right, Bentaxe. We're in no shape for a fight.~ */
  IF ~~ THEN EXTERN ~OHRDWS01~ 7
END

IF ~  GlobalTimerExpired("OHR_TIMER_LEAVE","OH4220")
~ THEN BEGIN 1 // from:
  SAY #99948 /* ~I grieve for my kinsman Bentaxe's death, but the thought of vengeance drove him to madness. Ye had no choice in doin' what ye did.~ */
  IF ~~ THEN GOTO 2
END

IF ~~ THEN BEGIN 2 // from: 1.0
  SAY #99949 /* ~What would ye have us do now?~ */
  IF ~~ THEN REPLY #99950 /* ~When I attack the Sharrans, join me. Together, we shall crush them.~ */ GOTO 3
  IF ~~ THEN REPLY #99951 /* ~Go now. You're in no condition to fight. Be with your families. We'll finish the Sharrans.~ */ GOTO 4
  IF ~~ THEN REPLY #99952 /* ~Do as you will, but don't get in my way.~ */ GOTO 5
END

IF ~~ THEN BEGIN 3 // from: 2.0
  SAY #99934 /* ~All right then. Lead the way!~ */
  IF ~~ THEN DO ~SetGlobal("OHR_DWARF2","OH4220",1)
SetGlobal("OHR_FINALE","GLOBAL",6)
~ EXIT
  IF ~  IfValidForPartyDialogue("Rasaad")
~ THEN DO ~SetGlobal("OHR_DWARF2","OH4220",1)
~ EXTERN ~RASAA25J~ 115
END

IF ~~ THEN BEGIN 4 // from: 2.1
  SAY #99953 /* ~Well, Brightaxe be wi' ye, then. Farewell.~ */
  IF ~~ THEN DO ~SetGlobal("OHR_DWARF2","OH4220",1)
SetGlobal("OHR_DWEXIT","OH4220",1)
MoveToPointNoInterrupt([1110.1774])
DestroySelf()
~ EXIT
END

IF ~~ THEN BEGIN 5 // from: 2.2
  SAY #80581 /* ~As you wish.~ */
  IF ~~ THEN DO ~SetGlobal("OHR_DWARF2","OH4220",1)
SetGlobal("OHR_FINALE","GLOBAL",6)
~ EXIT
END

IF ~  Global("OHR_FINALE","GLOBAL",24)
~ THEN BEGIN 6 // from:
  SAY #83253 /* ~Clan Deepstone is in your debt. And that's not something dwarves with gold are accustomed to.~ */
  IF ~~ THEN REPLY #83254 /* ~You owe me nothing.~ */ GOTO 8
  IF ~~ THEN REPLY #83255 /* ~Let's see what you can do to repay the debt, then. I'd hate for you to feel uncomfortable.~ */ GOTO 7
  IF ~~ THEN REPLY #83256 /* ~You'll have substantially less gold shortly.~ */ GOTO 9
END

IF ~~ THEN BEGIN 7 // from: 6.1
  SAY #83257 /* ~Fear not. By the time this night is over, I plan to be so drunk I can feel nothing at all.~ */
  IF ~~ THEN DO ~SetGlobal("OHR_FINALE","GLOBAL",25)
GiveGoldForce(7500)
SetDialogue("OHRDWRF2")
DestroyItem("MINHP1")
~ EXIT
END

IF ~~ THEN BEGIN 8 // from: 6.0
  SAY #83258 /* ~I disagree. Don't fight me on this, I beg you. I've had my fill of bloodshed for the day.~ */
  IF ~~ THEN DO ~SetGlobal("OHR_FINALE","GLOBAL",25)
GiveGoldForce(7500)
SetDialogue("OHRDWRF2")
DestroyItem("MINHP1")
~ EXIT
END

IF ~~ THEN BEGIN 9 // from: 6.2
  SAY #83259 /* ~That idea upsets me considerably less this <DAYNIGHTALL> than it once would have.~ */
  IF ~~ THEN DO ~SetGlobal("OHR_FINALE","GLOBAL",25)
GiveGoldForce(7500)
SetDialogue("OHRDWRF2")
DestroyItem("MINHP1")
~ EXIT
END

IF ~  GlobalLT("OHR_FINALE","GLOBAL",24)
~ THEN BEGIN 10 // from:
  SAY #84593 /* ~You must rid Deepstone of the Dark Moon.~ */
  IF ~~ THEN EXIT
END

IF ~  GlobalGT("OHR_FINALE","GLOBAL",23)
~ THEN BEGIN 11 // from:
  SAY #84603 /* ~Well done, <CHARNAME>. Deepstone is forever in your debt.~ */
  IF ~~ THEN EXIT
END
