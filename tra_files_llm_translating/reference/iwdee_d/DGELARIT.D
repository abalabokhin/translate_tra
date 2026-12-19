// creator  : /tmp/.mount_NearInhFdnjM/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Icewind Dale Enhanced Edition
// resource : DGELARIT.DLG
// source   : data/DLGFILE.bif
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~DGELARIT~

IF ~  NumberOfTimesTalkedTo(0)
GlobalLT("Astrolab","GLOBAL",4)
~ THEN BEGIN 0 // from:
  SAY #18793 /* ~Blasted machine! I'll never get her fixed!~ */
  IF ~~ THEN REPLY #18794 /* ~Might I ask what's wrong with *her*?~ */ GOTO 1
  IF ~~ THEN REPLY #1428 /* ~Who are you?~ */ GOTO 3
  IF ~  PartyHasItem("PIECE1")
~ THEN REPLY #18796 /* ~Kaylessa bestowed me with this piece of machinery. Perhaps this is what you seek?~ */ DO ~TakePartyItem("PIECE1")
SetGlobal("ASTRO1","GLOBAL",1)
IncrementGlobal("ASTROLAB","GLOBAL",1)
AddXP2DA("Level_7_Average")
DisplayStringNoNameDlg(Myself,19611)
~ GOTO 10
  IF ~  PartyHasItem("PIECE2")
~ THEN REPLY #18797 /* ~This piece of machinery was retrieved from Solonor Tower. Could you use this to fix the machine?~ */ DO ~TakePartyItem("PIECE2")
SetGlobal("ASTRO2","GLOBAL",1)
IncrementGlobal("ASTROLAB","GLOBAL",1)
AddXP2DA("Level_7_Average")
DisplayStringNoNameDlg(Myself,19611)
~ GOTO 10
  IF ~  PartyHasItem("PIECE3")
~ THEN REPLY #18798 /* ~I found this piece in one of the war rooms. It might be able to help you.~ */ DO ~TakePartyItem("PIECE3")
SetGlobal("ASTRO3","GLOBAL",1)
IncrementGlobal("ASTROLAB","GLOBAL",1)
AddXP2DA("Level_8_Average")
DisplayStringNoNameDlg(Myself,19611)
~ GOTO 10
  IF ~  PartyHasItem("PIECE4")
~ THEN REPLY #18799 /* ~I removed this piece from an undead shadow within the Hand. It looks like it's part of that machine.~ */ DO ~TakePartyItem("PIECE4")
SetGlobal("ASTRO4","GLOBAL",1)
IncrementGlobal("ASTROLAB","GLOBAL",1)
AddXP2DA("Level_8_Average")
DisplayStringNoNameDlg(Myself,19611)
~ GOTO 10
  IF ~~ THEN REPLY #18800 /* ~I have intruded, forgive me. I'll come back later.~ */ EXIT
END

IF ~~ THEN BEGIN 1 // from: 0.0 8.4
  SAY #18801 /* ~Can't you see she's broken? I can't power her up until her missing pieces are replaced.~ */
  IF ~~ THEN REPLY #18802 /* ~What missing pieces?~ */ GOTO 2
  IF ~~ THEN REPLY #18803 /* ~Can you tell me about yourself?~ */ GOTO 3
  IF ~~ THEN REPLY #18804 /* ~Perhaps you will have made more progress when I return. Farewell.~ */ EXIT
END

IF ~~ THEN BEGIN 2 // from: 1.0
  SAY #18805 /* ~I have no time to talk to those mechanically ignorant! Find me a piece that fits or stay out of my way!~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 3 // from: 0.1 1.1 8.5
  SAY #18806 /* ~GAHHH! You waste my time with pointless chatter. My name is Gelarith. During the days when I was alive, I built and maintained this hunk of junk that used to be an astrolabe.~ */
  IF ~~ THEN REPLY #18807 /* ~How did you end up here when the Hand fell?~ */ GOTO 5
  IF ~~ THEN REPLY #18808 /* ~You built the astrolabe?~ */ GOTO 4
  IF ~~ THEN REPLY #18809 /* ~I'm sorry I have wasted your time. Farewell.~ */ EXIT
END

IF ~~ THEN BEGIN 4 // from: 3.1 5.1 6.1
  SAY #18810 /* ~That I did. Larrel charged me with designing and building this machine. A device was needed by the wizards to help research the stars and the moons. Now it's only good for collecting dust.~ */
  IF ~~ THEN REPLY #18811 /* ~How did you end up here when the Hand fell?~ */ GOTO 5
  IF ~~ THEN REPLY #18812 /* ~Perhaps Larrel has some insight?~ */ GOTO 6
  IF ~~ THEN REPLY #376 /* ~I must take my leave. Farewell.~ */ EXIT
END

IF ~~ THEN BEGIN 5 // from: 3.0 4.0 6.0
  SAY #18814 /* ~The last thing I remembered while defending the Hand was an arrow piercing my back. When I awoke, I found myself in this ghastly form. Now I spend my days trying to figure a way to fix this blasted machine.~ */
  IF ~~ THEN REPLY #18812 /* ~Perhaps Larrel has some insight?~ */ GOTO 6
  IF ~~ THEN REPLY #18815 /* ~You mentioned you built the astrolabe?~ */ GOTO 4
  IF ~~ THEN REPLY #18817 /* ~Maybe I can help you later. Farewell.~ */ EXIT
END

IF ~~ THEN BEGIN 6 // from: 4.1 5.0
  SAY #18818 /* ~Have you spoken to him? All he does is rant about worthless dribble. I can't make any sense out of him. Quite different from the noble elven wizard he once was.~ */
  IF ~~ THEN REPLY #18819 /* ~How did you end up here when the Hand fell?~ */ GOTO 5
  IF ~~ THEN REPLY #18820 /* ~You said you built the astrolabe?~ */ GOTO 4
  IF ~~ THEN REPLY #18821 /* ~Maybe I can make some sense out of him. Farewell.~ */ EXIT
END

IF ~~ THEN BEGIN 7 // from: 10.0
  SAY #18822 /* ~Well, send me to the Abyss. You might be right. If you find any more pieces, let me know. Otherwise, check back with me after I've put the part in.~ */
  IF ~  PartyHasItem("PIECE1")
~ THEN REPLY #18796 /* ~Kaylessa bestowed me with this piece of machinery. Perhaps this is what you seek?~ */ DO ~TakePartyItem("PIECE1")
SetGlobal("ASTRO1","GLOBAL",1)
IncrementGlobal("ASTROLAB","GLOBAL",1)
AddXP2DA("Level_7_Average")
DisplayStringNoNameDlg(Myself,19611)
~ GOTO 10
  IF ~  PartyHasItem("PIECE2")
~ THEN REPLY #18797 /* ~This piece of machinery was retrieved from Solonor Tower. Could you use this to fix the machine?~ */ DO ~TakePartyItem("PIECE2")
SetGlobal("ASTRO2","GLOBAL",1)
IncrementGlobal("ASTROLAB","GLOBAL",1)
AddXP2DA("Level_7_Average")
DisplayStringNoNameDlg(Myself,19611)
~ GOTO 10
  IF ~  PartyHasItem("PIECE3")
~ THEN REPLY #18798 /* ~I found this piece in one of the war rooms. It might be able to help you.~ */ DO ~TakePartyItem("PIECE3")
SetGlobal("ASTRO3","GLOBAL",1)
IncrementGlobal("ASTROLAB","GLOBAL",1)
AddXP2DA("Level_8_Average")
DisplayStringNoNameDlg(Myself,19611)
~ GOTO 10
  IF ~  PartyHasItem("PIECE4")
~ THEN REPLY #18799 /* ~I removed this piece from an undead shadow within the Hand. It looks like it's part of that machine.~ */ DO ~TakePartyItem("PIECE4")
SetGlobal("ASTRO4","GLOBAL",1)
IncrementGlobal("ASTROLAB","GLOBAL",1)
AddXP2DA("Level_8_Average")
DisplayStringNoNameDlg(Myself,19611)
~ GOTO 10
  IF ~~ THEN REPLY #19529 /* ~I'll check back with you after you've put it together. Farewell.~ */ EXIT
END

IF ~  NumTimesTalkedToGT(0)
GlobalLT("Astrolab","GLOBAL",4)
~ THEN BEGIN 8 // from:
  SAY #18828 /* ~Gah! This infernal machine will never be fixed!~ */
  IF ~  PartyHasItem("PIECE1")
~ THEN REPLY #18796 /* ~Kaylessa bestowed me with this piece of machinery. Perhaps this is what you seek?~ */ DO ~TakePartyItem("PIECE1")
SetGlobal("ASTRO1","GLOBAL",1)
IncrementGlobal("ASTROLAB","GLOBAL",1)
AddXP2DA("Level_7_Average")
DisplayStringNoNameDlg(Myself,19611)
~ GOTO 10
  IF ~  PartyHasItem("PIECE2")
~ THEN REPLY #18797 /* ~This piece of machinery was retrieved from Solonor Tower. Could you use this to fix the machine?~ */ DO ~TakePartyItem("PIECE2")
SetGlobal("ASTRO2","GLOBAL",1)
IncrementGlobal("ASTROLAB","GLOBAL",1)
AddXP2DA("Level_7_Average")
DisplayStringNoNameDlg(Myself,19611)
~ GOTO 10
  IF ~  PartyHasItem("PIECE3")
~ THEN REPLY #18798 /* ~I found this piece in one of the war rooms. It might be able to help you.~ */ DO ~TakePartyItem("PIECE3")
SetGlobal("ASTRO3","GLOBAL",1)
IncrementGlobal("ASTROLAB","GLOBAL",1)
AddXP2DA("Level_8_Average")
DisplayStringNoNameDlg(Myself,19611)
~ GOTO 10
  IF ~  PartyHasItem("PIECE4")
~ THEN REPLY #18799 /* ~I removed this piece from an undead shadow within the Hand. It looks like it's part of that machine.~ */ DO ~TakePartyItem("PIECE4")
SetGlobal("ASTRO4","GLOBAL",1)
IncrementGlobal("ASTROLAB","GLOBAL",1)
AddXP2DA("Level_8_Average")
DisplayStringNoNameDlg(Myself,19611)
~ GOTO 10
  IF ~~ THEN REPLY #18794 /* ~Might I ask what's wrong with *her*?~ */ GOTO 1
  IF ~~ THEN REPLY #1428 /* ~Who are you?~ */ GOTO 3
  IF ~~ THEN REPLY #18800 /* ~I have intruded, forgive me. I'll come back later.~ */ EXIT
END

IF ~  Global("Astrolab","GLOBAL",4)
~ THEN BEGIN 9 // from:
  SAY #18836 /* ~Look at her! Isn't she beautiful? You have my eternal gratitude for helping me fix her. May Corellon guide you.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 10 // from: 0.2 0.3 0.4 0.5 7.0 7.1 7.2 7.3 8.0 8.1 8.2 8.3
  SAY #19256 /* ~Let me see...~ */
  IF ~~ THEN DO ~SetGlobal("Astro_No_Talk","GLOBAL",1)
~ GOTO 7
END
