// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : OHDTRAGG.DLG
// source   : data/25Dialog.bif
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~OHDTRAGG~

IF ~  Global("OHD_AMBUSH","MYAREA",1)
~ THEN BEGIN 0 // from:
  SAY #75161 /* ~Dorn Il-Khan! The time has come to pay the price for your perfidy!~ [OH75161] */
  IF ~  IfValidForPartyDialogue("NEERA")
~ THEN EXTERN ~NEERAJ~ 13
  IF ~  !IfValidForPartyDialogue("NEERA")
~ THEN GOTO 1
END

IF ~~ THEN BEGIN 1 // from: 0.1
  SAY #75163 /* ~Surrender yourself now and your death will be swift and merciful!~ [OH75163] */
  IF ~~ THEN REPLY #75164 /* ~And who, exactly, are you, O merciful one?~ */ GOTO 4
  IF ~~ THEN REPLY #75165 /* ~Slow down there, chum. We're all civilized people here. What exactly are you accusing us of?~ */ GOTO 2
  IF ~~ THEN REPLY #75166 /* ~Hey, Dorn. What do you say to a swift and merciful death?~ */ EXTERN ~DORNJ~ 400
END

IF ~~ THEN BEGIN 2 // from: 1.1
  SAY #75168 /* ~This doesn't concern you. Our business is with that blackguard.~ [OH75168] */
  IF ~~ THEN REPLY #75169 /* ~I'm afraid that makes it my concern. Seriously, you guys frighten me. But Dorn's a friend, and I won't abandon him.~ */ GOTO 3
  IF ~~ THEN REPLY #75170 /* ~That makes it my business. Who are you?~ */ GOTO 4
  IF ~~ THEN REPLY #75171 /* ~Your business was with the blackguard. Now you're dealing with me.~ */ GOTO 5
END

IF ~~ THEN BEGIN 3 // from: 2.0
  SAY #75172 /* ~We only inspire fear in the hearts of those who would obstruct the justice of Tyr. You are a fool to side with this creature!~ [OH75172] */
  IF ~~ THEN REPLY #75173 /* ~And you are very observant!~ */ GOTO 7
  IF ~~ THEN REPLY #75174 /* ~I've been called worse by better. Who are you?~ */ GOTO 4
  IF ~~ THEN REPLY #75175 /* ~Words are worthless. Draw your sword and let's get this over with.~ */ GOTO 5
END

IF ~~ THEN BEGIN 4 // from: 1.0 2.1 3.1
  SAY #75176 /* ~I am Traggor, of the Hammers of Grimjaws.~ [OH75176] */
  IF ~~ THEN EXTERN ~DORNJ~ 401
END

IF ~~ THEN BEGIN 5 // from: 2.2 3.2 7.0 8.0
  SAY #75182 /* ~As you wish.~ [OH75182] */
  IF ~~ THEN GOTO 6
END

IF ~~ THEN BEGIN 6 // from: 5.0 9.1 10.0
  SAY #75183 /* ~Hammers—crush them!~ [OH75183] */
  IF ~~ THEN DO ~SetGlobal("OHD_AMBUSH","MYAREA",2)
~ EXIT
END

IF ~~ THEN BEGIN 7 // from: 3.0
  SAY #75192 /* ~Last chance. Give us the blackguard or share his fate.~ [OH75192] */
  IF ~~ THEN REPLY #75193 /* ~The only thing I'm giving you is a shallow, unmarked grave.~ */ GOTO 5
  IF ~~ THEN REPLY #75194 /* ~Dorn wouldn't share his dessert, never mind his fate. No, I'm afraid you'll have to return from wherever you came empty-handed, or not at all.~ */ GOTO 8
  IF ~~ THEN REPLY #75195 /* ~Take him. The half-orc is nothing to me.~ */ EXTERN ~DORNJ~ 408
END

IF ~~ THEN BEGIN 8 // from: 7.1
  SAY #75196 /* ~That's your final word on the matter?~ [OH75196] */
  IF ~~ THEN REPLY #75197 /* ~It is.~ */ GOTO 5
  IF ~~ THEN REPLY #75198 /* ~No, my final word is "pedantic." Or maybe "kaleidoscopic." Which would you prefer?~ */ GOTO 9
END

IF ~~ THEN BEGIN 9 // from: 8.1
  SAY #75199 /* ~Your sad attempt at wit only delays the inevitable.~ [OH75199] */
  IF ~~ THEN REPLY #75200 /* ~You can't fault me for that. The inevitable's looking pretty Grimjaws at the moment. Eh? Ehhhh?~ */ GOTO 10
  IF ~~ THEN REPLY #75201 /* ~I hope your sword's as sharp as your tongue, Traggor. You're going to need it.~ */ GOTO 6
END

IF ~~ THEN BEGIN 10 // from: 9.0
  SAY #75202 /* ~Enough talk. Surrender the blackguard!~ [OH75202] */
  IF ~~ THEN REPLY #75203 /* ~Well, I had to try. Perhaps you'll find my weapons more convincing than my words.~ */ GOTO 6
  IF ~~ THEN REPLY #75204 /* ~I'm sorry, Dorn. You've been a great help to me, but not so great I'm willing to sacrifice my life for you. A medium-level help, if you will.~ */ EXTERN ~DORNJ~ 408
  IF ~~ THEN REPLY #75205 /* ~I'll stop talking when you start talking sense. I've already told you, the half-orc's under my protection.~ */ EXTERN ~DORNJ~ 405
END

IF ~~ THEN BEGIN 11 // from:
  SAY #75214 /* ~Hammers—crush him!~ [OH75214] */
  IF ~~ THEN DO ~SetGlobal("OHD_AMBUSH","MYAREA",30)
ActionOverride("DORN",SetGlobal("KICKEDOUT","LOCALS",1))
ActionOverride("DORN",LeaveParty())
ActionOverride("DORN",SetLeavePartyDialogueFile())
ActionOverride("DORN",ChangeAIScript("",DEFAULT))
ActionOverride("DORN",Enemy())
~ EXIT
END

IF ~  Global("OHD_AMBUSH","MYAREA",10)
~ THEN BEGIN 12 // from:
  SAY #75215 /* ~The half-orc is dead. Our quarrel isn't with you, <PRO_RACE>. Walk away now and live to see another day.~ */
  IF ~~ THEN REPLY #75216 /* ~I'm not sure I'd like to see another day like this one, but I'm willing to find out.~ */ EXIT
  IF ~  CheckStatGT(Player1,13,STR)
~ THEN REPLY #75217 /* ~Tell you what: I'll stay where I am and let you walk away.~ */ GOTO 14
  IF ~  !CheckStatGT(Player1,13,STR)
~ THEN REPLY #75217 /* ~Tell you what: I'll stay where I am and let you walk away.~ */ GOTO 15
  IF ~~ THEN REPLY #75218 /* ~When I walk away from this place, it'll be over your corpses.~ */ GOTO 13
END

IF ~~ THEN BEGIN 13 // from: 12.3
  SAY #75219 /* ~So be it!~ */
  IF ~~ THEN DO ~SetGlobal("OHD_AMBUSH","MYAREA",11)
~ EXIT
END

IF ~~ THEN BEGIN 14 // from: 12.1
  SAY #75220 /* ~Pray to whatever god you worship you never cross our paths again, <PRO_RACE>.~ */
  IF ~~ THEN DO ~SetGlobal("OHD_AMBUSH","MYAREA",12)
~ EXIT
END

IF ~~ THEN BEGIN 15 // from: 12.2
  SAY #75221 /* ~Die where you stand, villain!~ */
  IF ~~ THEN DO ~SetGlobal("OHD_AMBUSH","MYAREA",11)
~ EXIT
END
