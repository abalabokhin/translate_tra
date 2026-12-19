// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : ELELEV01.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~ELELEV01~
//////////////////////////////////////////////////
// WARNING: this file contains non-trivial WEIGHTs
//////////////////////////////////////////////////

IF WEIGHT #1 /* Triggers after states #: 11 even though they appear after this state */
~Global("SecretTwo","GLOBAL",0)
~ THEN BEGIN 0 // from: 11.0
  SAY #47762 /* ~The machine has six levers arrayed on a console. They are ruby, jade, mithral, onyx, emerald, and sandalwood. The machine can only be activated by pulling all six levers in the proper ranking.~ */
  IF ~~ THEN GOTO 1
END

IF ~~ THEN BEGIN 1 // from: 0.0
  SAY #47763 /* ~Which lever would you like to pull first?~ */
  IF ~~ THEN REPLY #47764 /* ~Pull the ruby lever.~ */ GOTO 3
  IF ~~ THEN REPLY #47765 /* ~Pull the jade lever.~ */ GOTO 3
  IF ~~ THEN REPLY #47766 /* ~Pull the mithral lever.~ */ GOTO 2
  IF ~~ THEN REPLY #47768 /* ~Pull the onyx lever.~ */ GOTO 3
  IF ~~ THEN REPLY #47769 /* ~Pull the emerald lever.~ */ GOTO 3
  IF ~~ THEN REPLY #47770 /* ~Pull the sandalwood lever.~ */ GOTO 3
  IF ~~ THEN REPLY #47795 /* ~Stop using the machine and read the book for clues.~ */ GOTO 4
END

IF ~~ THEN BEGIN 2 // from: 1.2
  SAY #47767 /* ~You pull the mithral lever, and the machine begins to hum. Which lever will you pull next?~ */
  IF ~~ THEN REPLY #47807 /* ~Pull the ruby lever.~ */ GOTO 5
  IF ~~ THEN REPLY #47808 /* ~Pull the jade lever.~ */ GOTO 3
  IF ~~ THEN REPLY #47809 /* ~Pull the onyx lever.~ */ GOTO 3
  IF ~~ THEN REPLY #47810 /* ~Pull the emerald lever.~ */ GOTO 3
  IF ~~ THEN REPLY #47811 /* ~Pull the sandalwood lever.~ */ GOTO 3
  IF ~~ THEN REPLY #47812 /* ~Stop using the machine.~ */ GOTO 4
END

IF ~~ THEN BEGIN 3 // from: 1.0 1.1 1.3 1.4 1.5 2.1 2.2 2.3 2.4 5.0 5.1 5.3 6.0 6.1 7.1
  SAY #47780 /* ~Energy shoots from the machine, and you jump back. It appears as if you have the levers ranked incorrectly. All of the levers return to their original positions. You shall have to begin again.~ */
  IF ~~ THEN DO ~ReallyForceSpell(LastTalkedToBy,WIZARD_LIGHTNING_BOLT)

~ EXIT
END

IF ~~ THEN BEGIN 4 // from: 1.6 2.5 5.4 6.3 7.2 8.1
  SAY #47796 /* ~You step back from the machine, and all of the levers return to their original position. You shall have to restart the process on your next attempt.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 5 // from: 2.0
  SAY #47813 /* ~You pull the ruby lever, and the machine lights up. Which lever will your pull third?~ */
  IF ~~ THEN REPLY #47816 /* ~Pull the jade lever.~ */ GOTO 3
  IF ~~ THEN REPLY #47817 /* ~Pull the onyx lever.~ */ GOTO 3
  IF ~~ THEN REPLY #47818 /* ~Pull the emerald lever.~ */ GOTO 6
  IF ~~ THEN REPLY #47819 /* ~Pull the sandalwood lever.~ */ GOTO 3
  IF ~~ THEN REPLY #47820 /* ~Stop using the machine.~ */ GOTO 4
END

IF ~~ THEN BEGIN 6 // from: 5.2
  SAY #47821 /* ~You pull the emerald lever, and you can hear gears grinding within the machine. Which lever shall you pull fourth?~ */
  IF ~~ THEN REPLY #47822 /* ~Pull the jade lever.~ */ GOTO 3
  IF ~~ THEN REPLY #47823 /* ~Pull the onyx lever.~ */ GOTO 3
  IF ~~ THEN REPLY #47824 /* ~Pull the sandalwood lever.~ */ GOTO 7
  IF ~~ THEN REPLY #47825 /* ~Stop using the machine.~ */ GOTO 4
END

IF ~~ THEN BEGIN 7 // from: 6.2
  SAY #47826 /* ~You pull the sandalwood lever, and the machine grows louder and begins to release steam. Which lever will you pull fifth?~ */
  IF ~~ THEN REPLY #47827 /* ~Pull the jade lever.~ */ GOTO 8
  IF ~~ THEN REPLY #47828 /* ~Pull the onyx lever.~ */ GOTO 3
  IF ~~ THEN REPLY #47829 /* ~Stop using the machine.~ */ GOTO 4
END

IF ~~ THEN BEGIN 8 // from: 7.0
  SAY #47830 /* ~You pull the jade lever, and the machine begins to shake and groan. A chute pops open, and the sound of whirring can be heard within.~ */
  IF ~~ THEN REPLY #47832 /* ~Pull the onyx lever.~ */ GOTO 9
  IF ~~ THEN REPLY #47977 /* ~Stop using the machine.~ */ GOTO 4
END

IF ~~ THEN BEGIN 9 // from: 8.0
  SAY #47978 /* ~You pull the onyx lever, and a pair of bracers drop down the chute. A small explosion rocks the machine, and the entire device grinds to a halt. It lets out one last chug of smoke and is silent.~ */
  IF ~~ THEN DO ~GiveItemCreate("BRAC13",LastTalkedToBy,0,0,0)
SetGlobal("SecretTwo","GLOBAL",1)
AddexperienceParty(10000)
CreateVisualEffectObject("SPFIREPI","LIUMMAC")
PlaySound("EFF_M20")~ EXIT
END

IF WEIGHT #2 /* Triggers after states #: 11 even though they appear after this state */
~Global("SecretTwo","GLOBAL",1)
~ THEN BEGIN 10 // from:
  SAY #47979 /* ~This machine has given its last magic item. There is nothing else that you can do with it.~ */
  IF ~~ THEN DO ~
~ EXIT
END

IF WEIGHT #0 ~NumTimesTalkedTo(0)~ THEN BEGIN 11 // from:
  SAY #48045 /* ~You find an opened book beside a body on the floor.~ */
  IF ~~ THEN DO ~GiveItemCreate("MISC9C",LastTalkedToBy,0,0,0)
~ GOTO 0
END
