// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : OHRDWS01.DLG
// source   : data/Rasaad.bif
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~OHRDWS01~

IF ~~ THEN BEGIN 0 // from:
  SAY #83030 /* ~Ah! Mercy, please! We're going as fast as we can!~ */
  IF ~~ THEN EXTERN ~OHRAKUDA~ 1
END

IF ~  Global("OHR_FINALE","GLOBAL",5)
~ THEN BEGIN 1 // from:
  SAY #83041 /* ~Crush the Sharrans! For Deepstone, they die!~ */
  IF ~~ THEN REPLY #99923 /* ~I respect the sentiment, but you're in no condition to fight.~ */ GOTO 2
  IF ~~ THEN REPLY #99924 /* ~Hold, dwarf. You need to approach this strategically if you're to survive the <DAYNIGHTALL>.~ */ GOTO 5
  IF ~~ THEN REPLY #99925 /* ~For Deepstone, YOU'LL die if you aren't careful.~ */ GOTO 2
END

IF ~~ THEN BEGIN 2 // from: 1.0 1.2
  SAY #99926 /* ~What would ye have us do, then? Cringe like mice an' wait for the Sharrans t' kill us all?~ */
  IF ~~ THEN REPLY #99927 /* ~Follow my lead. If we work together, the Sharrans will fall as surely as the snow in winter.~ */ GOTO 4
  IF ~~ THEN REPLY #99928 /* ~Head back into the mines and seek out your kinsmen. Strike together as a clenched fist rather than a collection of loose fingers, easily broken.~ */ GOTO 3
  IF ~~ THEN REPLY #99929 /* ~Go find your friends and family. I'll take care of the Sharrans.~ */ GOTO 5
END

IF ~~ THEN BEGIN 3 // from: 2.1
  SAY #99930 /* ~Aye, that makes some sense. But what'll ye do in the meantime?~ */
  IF ~~ THEN REPLY #99931 /* ~Finish this.~ */ GOTO 9
  IF ~~ THEN REPLY #99932 /* ~I've some unfinished business with Alorgoth. But it's not going to be unfinished long.~ */ GOTO 9
  IF ~~ THEN REPLY #99933 /* ~That's no concern of yours. Go.~ */ GOTO 10
END

IF ~~ THEN BEGIN 4 // from: 2.0 7.0 7.1
  SAY #99934 /* ~All right then. Lead the way!~ */
  IF ~~ THEN DO ~SetGlobal("OHR_FINALE","GLOBAL",6)
ActionOverride("OHRDWS04",DestroyItem("MINHP1"))
~ EXIT
  IF ~  IfValidForPartyDialogue("Rasaad")
~ THEN DO ~ActionOverride("OHRDWS04",DestroyItem("MINHP1"))
~ EXTERN ~RASAA25J~ 115
END

IF ~~ THEN BEGIN 5 // from: 1.1 2.2
  SAY #99935 /* ~Pshaw! What do ye take us for, gnomes?~ */
  IF ~~ THEN GOTO 6
  IF ~  IfValidForPartyDialogue("Jan")
~ THEN EXTERN ~JAN25J~ 21
END

IF ~~ THEN BEGIN 6 // from: 5.0
  SAY #99937 /* ~These Sharrans have trespassed in our home. They must pay the price!~ */
  IF ~~ THEN REPLY #99938 /* ~They will. I'll see to it.~ */ EXTERN ~OHRDWS02~ 0
  IF ~~ THEN REPLY #99939 /* ~You try and fight them now and you're the ones who'll pay for it. Haven't you lost enough already?~ */ EXTERN ~OHRDWS02~ 0
  IF ~  Race(Player1,DWARF)
~ THEN REPLY #99940 /* ~They'll pay the price at my hand, dwarf. Not yours.~ */ GOTO 7
  IF ~  !Race(Player1,DWARF)
~ THEN REPLY #99941 /* ~They'll pay the price all right. But at my hand, not yours.~ */ GOTO 7
END

IF ~~ THEN BEGIN 7 // from: 6.2 6.3
  SAY #99943 /* ~I don't want to hear none o' that! This is our home, an' I'll tour each o' the Nine Hells personally before I let another fight fer it!~ */
  IF ~~ THEN REPLY #99944 /* ~Fight with me, then. We can beat the Sharrans together.~ */ GOTO 4
  IF ~~ THEN REPLY #99945 /* ~You're as stubborn as an incredibly stubborn mule. Very well, then. We'll take the Sharrans together. Follow me.~ */ GOTO 4
  IF ~~ THEN REPLY #99946 /* ~I'll send you to the Nine Hells if you get in my way.~ */ GOTO 8
END

IF ~~ THEN BEGIN 8 // from: 7.2
  SAY #99947 /* ~Let's see you try it, then!~ */
  IF ~~ THEN DO ~DestroyItem("MINHP1")
Enemy()
~ EXIT
END

IF ~~ THEN BEGIN 9 // from: 3.0 3.1
  SAY #99953 /* ~Well, Brightaxe be wi' ye, then. Farewell.~ */
  IF ~~ THEN DO ~SetGlobal("OHR_DWEXIT","OH4220",1)
MoveToPointNoInterrupt([1110.1774])
DestroySelf()
~ EXIT
END

IF ~~ THEN BEGIN 10 // from: 3.2
  SAY #99954 /* ~Well, whatever it is, may Brightaxe be wi' ye. Farewell.~ */
  IF ~~ THEN DO ~SetGlobal("OHR_DWEXIT","OH4220",1)
MoveToPointNoInterrupt([1110.1774])
DestroySelf()
~ EXIT
END

IF ~  Global("OHR_FINALE","GLOBAL",24)
~ THEN BEGIN 11 // from:
  SAY #83253 /* ~Clan Deepstone is in your debt. And that's not something dwarves with gold are accustomed to.~ */
  IF ~~ THEN REPLY #83254 /* ~You owe me nothing.~ */ GOTO 13
  IF ~~ THEN REPLY #83255 /* ~Let's see what you can do to repay the debt, then. I'd hate for you to feel uncomfortable.~ */ GOTO 12
  IF ~~ THEN REPLY #83256 /* ~You'll have substantially less gold shortly.~ */ GOTO 14
END

IF ~~ THEN BEGIN 12 // from: 11.1
  SAY #83257 /* ~Fear not. By the time this night is over, I plan to be so drunk I can feel nothing at all.~ */
  IF ~~ THEN DO ~SetGlobal("OHR_FINALE","GLOBAL",25)
GiveGoldForce(7500)
SetDialogue("OHRDWRF2")
DestroyItem("MINHP1")
~ EXIT
END

IF ~~ THEN BEGIN 13 // from: 11.0
  SAY #83258 /* ~I disagree. Don't fight me on this, I beg you. I've had my fill of bloodshed for the day.~ */
  IF ~~ THEN DO ~SetGlobal("OHR_FINALE","GLOBAL",25)
GiveGoldForce(7500)
SetDialogue("OHRDWRF2")
DestroyItem("MINHP1")
~ EXIT
END

IF ~~ THEN BEGIN 14 // from: 11.2
  SAY #83259 /* ~That idea upsets me considerably less this <DAYNIGHTALL> than it once would have.~ */
  IF ~~ THEN DO ~SetGlobal("OHR_FINALE","GLOBAL",25)
GiveGoldForce(7500)
SetDialogue("OHRDWRF2")
DestroyItem("MINHP1")
~ EXIT
END

IF ~  GlobalLT("OHR_FINALE","GLOBAL",24)
~ THEN BEGIN 15 // from:
  SAY #84593 /* ~You must rid Deepstone of the Dark Moon.~ */
  IF ~~ THEN EXIT
END

IF ~  GlobalGT("OHR_FINALE","GLOBAL",23)
~ THEN BEGIN 16 // from:
  SAY #84603 /* ~Well done, <CHARNAME>. Deepstone is forever in your debt.~ */
  IF ~~ THEN EXIT
END
