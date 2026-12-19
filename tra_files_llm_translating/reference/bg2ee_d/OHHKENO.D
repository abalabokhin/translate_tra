// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : OHHKENO.DLG
// source   : data/Hexxat.bif
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~OHHKENO~

IF ~  Global("OHH_shoustart","OH7100",3)
~ THEN BEGIN 0 // from:
  SAY #82380 /* ~Hold your positions! These aren't like the other invaders.~ [OH82380] */
  IF ~~ THEN REPLY #82381 /* ~Other invaders?~ */ DO ~SetGlobal("OHH_shoustart","OH7100",4)
~ GOTO 1
  IF ~  IfValidForPartyDialogue("hexxat")
~ THEN REPLY #82383 /* ~True. The other invaders apparently failed to destroy you. We will not.~ */ DO ~SetGlobal("OHH_shoustart","OH7100",4)
~ EXTERN ~HEXXATJ~ 372
  IF ~  !IfValidForPartyDialogue("hexxat")
~ THEN REPLY #82383 /* ~True. The other invaders apparently failed to destroy you. We will not.~ */ DO ~SetGlobal("OHH_shoustart","OH7100",4)
~ GOTO 10
END

IF ~~ THEN BEGIN 1 // from: 0.0
  SAY #82384 /* ~Hideous creatures from the Underdark have penetrated the Crypt of Scholars.~ [OH82384] */
  IF ~~ THEN EXTERN ~OHHGM02~ 1
END

IF ~~ THEN BEGIN 2 // from:
  SAY #82393 /* ~I said hold!~ [OH82393] */
  IF ~~ THEN DO ~Shout(65)
~ GOTO 3
END

IF ~~ THEN BEGIN 3 // from: 2.0
  SAY #82396 /* ~What is it you come here seeking?~ [OH82396] */
  IF ~~ THEN REPLY #82399 /* ~The scepter of Nan Kung Chi.~ */ GOTO 4
  IF ~~ THEN REPLY #82401 /* ~Currently, I'm mostly looking for a way out.~ */ EXTERN ~OHHGM01~ 4
  IF ~~ THEN REPLY #82403 /* ~Your destruction will do for a start.~ */ GOTO 10
END

IF ~~ THEN BEGIN 4 // from: 3.0
  SAY #82406 /* ~The Claw of the Black Leopard.~ [OH82406] */
  IF ~~ THEN EXTERN ~OHHGM01~ 3
END

IF ~~ THEN BEGIN 5 // from:
  SAY #82413 /* ~Be silent. Normally, we'd kill you where you stand, <PRO_RACE>. But these are desperate times.~ [OH82413] */
  IF ~~ THEN REPLY #82415 /* ~Perhaps we can help each other. I am <CHARNAME>.~ */ GOTO 6
  IF ~~ THEN REPLY #82417 /* ~Desperate times? For ghosts? I don't like the sound of that.~ */ EXTERN ~OHHGM01~ 5
  IF ~~ THEN REPLY #82419 /* ~They're about to get more desperate for you, wraith.~ */ GOTO 10
END

IF ~~ THEN BEGIN 6 // from: 5.0
  SAY #82480 /* ~I am Keno, commander of the spirit guard. Do you have any experience with creatures from the Underdark?~ [OH82480] */
  IF ~~ THEN REPLY #82482 /* ~Not good ones.~ */ GOTO 7
  IF ~~ THEN REPLY #82485 /* ~Other than my mother-in-law? No.~ */ GOTO 8
  IF ~~ THEN REPLY #82487 /* ~Only with killing them.~ */ GOTO 8
END

IF ~~ THEN BEGIN 7 // from: 6.0
  SAY #82490 /* ~Few people do.~ [OH82490] */
  IF ~~ THEN GOTO 8
END

IF ~~ THEN BEGIN 8 // from: 6.1 6.2 7.0
  SAY #82493 /* ~Help us kill them and we shall not prevent you from exploring the rest of the crypt.~ [OH82493] */
  IF ~~ THEN EXTERN ~OHHGM01~ 6
END

IF ~~ THEN BEGIN 9 // from:
  SAY #82498 /* ~Do we have an agreement?~ [OH82498] */
  IF ~~ THEN REPLY #82501 /* ~It's a deal.~ */ GOTO 11
  IF ~~ THEN REPLY #82504 /* ~Nope. No way. Uh-uh.~ */ EXTERN ~HEXXATJ~ 373
  IF ~~ THEN REPLY #82506 /* ~First we get the Leopard's Claw, then we kill the other intruders.~ */ EXTERN ~OHHGM01~ 7
END

IF ~~ THEN BEGIN 10 // from: 0.2 3.2 5.2
  SAY #82512 /* ~Spirit guard, attack!~ [OH82512] */
  IF ~~ THEN DO ~AddJournalEntry(84970,INFO)
Enemy()
Shout(66)
~ EXIT
END

IF ~~ THEN BEGIN 11 // from: 9.0
  SAY #82528 /* ~The Crypt of Scholars is to the south of here. Good fortune be with you.~ [OH82528] */
  IF ~~ THEN DO ~EraseJournalEntry(84967)
AddJournalEntry(84971,QUEST)
ClearAllActions()
ActionOverride("OHHGM02",SetDialogue("OHHGM01"))
ActionOverride("OHHGM03",SetDialogue("OHHGM01"))
StartCutSceneMode()
StartCutScene("ohhcut05")
~ EXIT
END

IF ~~ THEN BEGIN 12 // from:
  SAY #83264 /* ~The monsters are dead. Thank the ancients!~ [OH83264] */
  IF ~  !IfValidForPartyDialogue("hexxat")
~ THEN REPLY #83270 /* ~A grim bit of business, that. I'm glad we were able to help you, Keno.~ */ GOTO 14
  IF ~  IfValidForPartyDialogue("hexxat")
~ THEN REPLY #83270 /* ~A grim bit of business, that. I'm glad we were able to help you, Keno.~ */ EXTERN ~HEXXATJ~ 377
  IF ~  !IfValidForPartyDialogue("hexxat")
~ THEN REPLY #83272 /* ~Yay! We saved some brains!~ */ GOTO 14
  IF ~  IfValidForPartyDialogue("hexxat")
~ THEN REPLY #83272 /* ~Yay! We saved some brains!~ */ EXTERN ~HEXXATJ~ 376
  IF ~  !IfValidForPartyDialogue("hexxat")
~ THEN REPLY #83275 /* ~Thank us, monk. Now where is the Claw of the Black Leopard?~ */ GOTO 14
  IF ~  IfValidForPartyDialogue("hexxat")
~ THEN REPLY #83275 /* ~Thank us, monk. Now where is the Claw of the Black Leopard?~ */ EXTERN ~HEXXATJ~ 376
END

IF ~~ THEN BEGIN 13 // from:
  SAY #83294 /* ~They honored their end of the bargain, Muhan. We shall do the same.~ [OH83294] */
  IF ~~ THEN DO ~AddJournalEntry(84969,INFO)
~ GOTO 14
END

IF ~~ THEN BEGIN 14 // from: 12.0 12.2 12.4 13.0
  SAY #83299 /* ~The Black Leopard's Claw can be found in the Crypt of Nan Kung Chi, through there.~ [OH83299] */
  IF ~~ THEN REPLY #83302 /* ~My thanks, Keno.~ */ DO ~GiveItem("ohhonkey",LastTalkedToBy)
~ EXIT
  IF ~~ THEN REPLY #83305 /* ~Pleasure doing business with you.~ */ DO ~GiveItem("ohhonkey",LastTalkedToBy)
~ EXIT
  IF ~~ THEN REPLY #83308 /* ~Stay out of my way.~ */ DO ~GiveItem("ohhonkey",LastTalkedToBy)
~ EXIT
END

IF ~  !PartyHasItem("ohhonkey")
Global("ohh_ondialog","LOCALS",0)
Global("OHH_postscholarfight","OH7100",2)
~ THEN BEGIN 15 // from:
  SAY #83299 /* ~The Black Leopard's Claw can be found in the Crypt of Nan Kung Chi, through there.~ [OH83299] */
  IF ~~ THEN REPLY #83302 /* ~My thanks, Keno.~ */ DO ~GiveItem("ohhonkey",LastTalkedToBy)
SetGlobal("ohh_ondialog","LOCALS",1)
~ EXIT
  IF ~~ THEN REPLY #83305 /* ~Pleasure doing business with you.~ */ DO ~GiveItem("ohhonkey",LastTalkedToBy)
SetGlobal("ohh_ondialog","LOCALS",1)
~ EXIT
  IF ~~ THEN REPLY #83308 /* ~Stay out of my way.~ */ DO ~GiveItem("ohhonkey",LastTalkedToBy)
SetGlobal("ohh_ondialog","LOCALS",1)
~ EXIT
END
