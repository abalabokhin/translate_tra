// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : OHRSHANI.DLG
// source   : data/Rasaad.bif
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~OHRSHANI~

IF ~  NumberOfTimesTalkedTo(0)
Global("OHR_SHANI_BURN","OH4210",0)
~ THEN BEGIN 0 // from:
  SAY #82780 /* ~What? Who are you? What are you doing here?~ [OH82780] */
  IF ~  IfValidForPartyDialogue("KORGAN")
~ THEN REPLY #82781 /* ~My name is <CHARNAME>. Don't be afraid.~ */ EXTERN ~KORGA25J~ 19
  IF ~  !IfValidForPartyDialogue("KORGAN")
~ THEN REPLY #82781 /* ~My name is <CHARNAME>. Don't be afraid.~ */ GOTO 1
  IF ~  CheckStatGT(Player1,14,CHR)
~ THEN REPLY #82782 /* ~The clanhold is under attack. Alorgoth sent me to gather his things.~ */ GOTO 2
  IF ~  CheckStatLT(Player1,15,CHR)
~ THEN REPLY #82782 /* ~The clanhold is under attack. Alorgoth sent me to gather his things.~ */ GOTO 3
  IF ~  IfValidForPartyDialogue("RASAAD")
~ THEN REPLY #82783 /* ~I am <CHARNAME>, and I'm slaughtering members of the Dark Moon order. I believe you are among their soon-to-be rapidly dwindling number?~ */ EXTERN ~RASAA25J~ 192
  IF ~  !IfValidForPartyDialogue("RASAAD")
IfValidForPartyDialogue("KORGAN")
~ THEN REPLY #82783 /* ~I am <CHARNAME>, and I'm slaughtering members of the Dark Moon order. I believe you are among their soon-to-be rapidly dwindling number?~ */ EXTERN ~KORGA25J~ 20
  IF ~  !IfValidForPartyDialogue("RASAAD")
!IfValidForPartyDialogue("KORGAN")
~ THEN REPLY #82783 /* ~I am <CHARNAME>, and I'm slaughtering members of the Dark Moon order. I believe you are among their soon-to-be rapidly dwindling number?~ */ GOTO 4
END

IF ~~ THEN BEGIN 1 // from: 0.1
  SAY #82785 /* ~What do you want? Where are Sephos and Jassar?~ [OH82785] */
  IF ~  CheckStatGT(Player1,15,CHR)
CheckStatGT(Player1,15,STR)
~ THEN REPLY #82786 /* ~I want Clanhold Deepstone free from the malign influence of Shar. Go now if you want to live.~ */ GOTO 6
  IF ~  OR(2)
CheckStatLT(Player1,16,CHR)
CheckStatLT(Player1,16,STR)
~ THEN REPLY #82786 /* ~I want Clanhold Deepstone free from the malign influence of Shar. Go now if you want to live.~ */ GOTO 5
  IF ~  CheckStatGT(Player1,15,CHR)
CheckStatGT(Player1,13,STR)
~ THEN REPLY #82787 /* ~They're right outside the door. I'd join them if I were you.~ */ GOTO 5
  IF ~  IfValidForPartyDialogue("RASAAD")
~ THEN REPLY #82788 /* ~Everything you've got, starting with your misbegotten life.~ */ EXTERN ~RASAA25J~ 192
  IF ~  !IfValidForPartyDialogue("RASAAD")
IfValidForPartyDialogue("KORGAN")
~ THEN REPLY #82788 /* ~Everything you've got, starting with your misbegotten life.~ */ EXTERN ~KORGA25J~ 20
  IF ~  !IfValidForPartyDialogue("RASAAD")
!IfValidForPartyDialogue("KORGAN")
~ THEN REPLY #82788 /* ~Everything you've got, starting with your misbegotten life.~ */ GOTO 4
END

IF ~~ THEN BEGIN 2 // from: 0.2 3.1
  SAY #82791 /* ~This is terrible! I'll gather his things now.~ [OH82791] */
  IF ~~ THEN DO ~SetGlobal("OHR_SHANI_SCENE","LOCALS",1)
ClearAllActions()
StartCutSceneMode()
StartCutScene("OHRCUT08")
~ EXIT
END

IF ~~ THEN BEGIN 3 // from: 0.3
  SAY #82792 /* ~Really? Where are Sephos and Jassar?~ [OH82792] */
  IF ~~ THEN REPLY #82793 /* ~You don't want to know.~ */ GOTO 7
  IF ~  CheckStatGT(Player1,16,CHR)
~ THEN REPLY #82794 /* ~Dead at the intruders' hands. Now move quickly, we don't have much time.~ */ GOTO 2
  IF ~  CheckStatLT(Player1,17,CHR)
~ THEN REPLY #82794 /* ~Dead at the intruders' hands. Now move quickly, we don't have much time.~ */ GOTO 7
  IF ~  IfValidForPartyDialogue("RASAAD")
~ THEN REPLY #82795 /* ~I'll show you.~ */ EXTERN ~RASAA25J~ 192
  IF ~  !IfValidForPartyDialogue("RASAAD")
IfValidForPartyDialogue("KORGAN")
~ THEN REPLY #82795 /* ~I'll show you.~ */ EXTERN ~KORGA25J~ 20
  IF ~  !IfValidForPartyDialogue("RASAAD")
!IfValidForPartyDialogue("KORGAN")
~ THEN REPLY #82795 /* ~I'll show you.~ */ GOTO 5
END

IF ~~ THEN BEGIN 4 // from: 0.6 1.5
  SAY #82796 /* ~I'll gladly die in service to my lord!~ [OH82796] */
  IF ~~ THEN DO ~Enemy()
~ EXIT
END

IF ~~ THEN BEGIN 5 // from: 1.1 1.2 3.5 8.5
  SAY #82797 /* ~Die for Shar, miscreant!~ [OH82797] */
  IF ~~ THEN DO ~Enemy()
~ EXIT
END

IF ~~ THEN BEGIN 6 // from: 1.0
  SAY #82798 /* ~All right...~ [OH82798] */
  IF ~~ THEN DO ~SetGlobal("OHR_SHANI_SCENE","LOCALS",9)
ClearAllActions()
StartCutSceneMode()
StartCutScene("OHRCUT07")
~ EXIT
END

IF ~~ THEN BEGIN 7 // from: 3.0 3.2
  SAY #82799 /* ~This doesn't make sense. Sephos and Jassar should be here, protecting the master's valuables.~ [OH82799] */
  IF ~~ THEN DO ~SetGlobal("OHR_SHANI_SCENE","LOCALS",9)
ClearAllActions()
StartCutSceneMode()
StartCutScene("OHRCUT07")
~ EXIT
END

IF ~  Global("OHR_SHANI_SCENE","LOCALS",1)
~ THEN BEGIN 8 // from:
  SAY #82800 /* ~That's everything. What should I do now?~ [OH82800] */
  IF ~  IfValidForPartyDialogue("KORGAN")
~ THEN REPLY #82801 /* ~Flee the clanhold. Try to avoid any dwarves, they're in rather a savage frame of mind.~ */ DO ~SetGlobal("OHR_SHANI_SCENE","LOCALS",2)
~ EXTERN ~KORGA25J~ 21
  IF ~  !IfValidForPartyDialogue("KORGAN")
~ THEN REPLY #82801 /* ~Flee the clanhold. Try to avoid any dwarves, they're in rather a savage frame of mind.~ */ DO ~SetGlobal("OHR_SHANI_SCENE","LOCALS",2)
EscapeArea()
~ GOTO 9
  IF ~~ THEN REPLY #82802 /* ~Bar the door and wait here. I'll return for you when it's safe.~ */ DO ~SetGlobal("OHR_SHANI_SCENE","LOCALS",3)
~ GOTO 9
  IF ~  IfValidForPartyDialogue("RASAAD")
~ THEN REPLY #82803 /* ~Now? Now you can die.~ */ DO ~SetGlobal("OHR_SHANI_SCENE","LOCALS",2)
~ EXTERN ~RASAA25J~ 192
  IF ~  !IfValidForPartyDialogue("RASAAD")
IfValidForPartyDialogue("KORGAN")
~ THEN REPLY #82803 /* ~Now? Now you can die.~ */ DO ~SetGlobal("OHR_SHANI_SCENE","LOCALS",2)
~ EXTERN ~KORGA25J~ 20
  IF ~  !IfValidForPartyDialogue("RASAAD")
!IfValidForPartyDialogue("KORGAN")
~ THEN REPLY #82803 /* ~Now? Now you can die.~ */ DO ~SetGlobal("OHR_SHANI_SCENE","LOCALS",2)
~ GOTO 5
END

IF ~~ THEN BEGIN 9 // from: 8.1 8.2
  SAY #82804 /* ~Shar's blessings be upon you.~ [OH82804] */
  IF ~~ THEN EXIT
END

IF ~  Global("OHR_SHANI_BURN","OH4210",1)
~ THEN BEGIN 10 // from:
  SAY #84786 /* ~You're too late, fools!~ [OH84786] */
  IF ~~ THEN DO ~SetGlobal("OHR_SHANI_BURN","OH4210",2)
~ GOTO 11
  IF ~  IfValidForPartyDialogue("RASAAD")
~ THEN DO ~SetGlobal("OHR_SHANI_BURN","OH4210",2)
~ EXTERN ~RASAA25J~ 192
END

IF ~~ THEN BEGIN 11 // from: 10.0
  SAY #84788 /* ~Death to all who oppose Shar!~ [OH84788] */
  IF ~~ THEN DO ~Enemy()
~ EXIT
END

IF ~  Global("OHR_SHANI_SCENE","LOCALS",3)
~ THEN BEGIN 12 // from:
  SAY #95124 /* ~What will happen next, my <PRO_LADYLORD>?~ */
  IF ~~ THEN REPLY #95125 /* ~Stay here, and stay quiet.~ */ EXIT
  IF ~~ THEN REPLY #95126 /* ~Now you die!~ */ DO ~Enemy()
~ EXIT
END
