// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : MGKHOL01.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~MGKHOL01~

IF ~  Global("CDNoRepeat","LOCALS",0)
True()~ THEN BEGIN 0 // from:
  SAY #42249 /* ~Hello, <CHARNAME>. Ribald has told me you wish some people sent to their proper plane? Knights of some sort? Are we ready to do this?~ */
  IF ~OR(2)
Global("SolamnicPrelate","GLOBAL",0)
Global("SolamnicPrelate","GLOBAL",1)~ THEN REPLY #42250 /* ~Let us ask the Knights themselves if they are ready to go.~ */ DO ~SetGlobal("CDNoRepeat","LOCALS",1)
~ EXTERN ~OBSSOL01~ 17
  IF ~OR(5)
Global("SolamnicPrelate","GLOBAL",2)
Global("SolamnicPrelate","GLOBAL",3)
Dead("obssol01")
Dead("obssol02")
Dead("obssol03")~ THEN REPLY #42251 /* ~No, you are no longer needed. Can I get my money back now?~ */ GOTO 2
  IF ~~ THEN REPLY #42252 /* ~Wait just a moment, will you? I'll get back to you.~ */ GOTO 1
END

IF ~~ THEN BEGIN 1 // from: 0.2
  SAY #42253 /* ~Very well. But please make it quick.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 2 // from: 0.1
  SAY #42254 /* ~Let me ponder upon the answer a moment. Ah, no. A deal is a deal, and you have wasted my time here. Farewell.~ */
  IF ~~ THEN DO ~ForceSpell(Myself,DRYAD_TELEPORT)~ EXIT
END

IF ~~ THEN BEGIN 3 // from:
  SAY #42256 /* ~Yes, well, be that as it may, this might sting a bit. Farewell, then. And farewell to you, <CHARNAME>. A pleasure doing business with you.~ */
  IF ~~ THEN EXTERN ~OBSSOL01~ 18
END

IF ~~ THEN BEGIN 4 // from:
  SAY #42258 /* ~And with that, we are gone. ~ */
  IF ~~ THEN DO ~DialogInterrupt(FALSE)
AddExperienceParty(45000)
GiveItemCreate("BELT02",LastTalkedToBy,0,0,0)
CreateVisualEffectObject("ICCSWOUI",Myself)
Wait(1)
ActionOverride("obssol01",ForceSpell(Myself,DRYAD_TELEPORT))
ActionOverride("obssol02",ForceSpell(Myself,DRYAD_TELEPORT))
ActionOverride("obssol03",ForceSpell(Myself,DRYAD_TELEPORT))
EraseJournalEntry(55626)
EraseJournalEntry(55640)
EraseJournalEntry(55643)
EraseJournalEntry(55641)
EraseJournalEntry(55642)
SetGlobal("SolamnicPrelate","GLOBAL",1)
SetGlobal("Solamnicbuttplug","GLOBAL",1)
ForceSpell(Myself,DRYAD_TELEPORT)~ SOLVED_JOURNAL #55639 /* ~Mage stronghold: The Knights are free

Khollynnus Paac arrived as was foretold, and the Solamnic knights have been sent home. It is good to see them get what they wished.~ */ EXIT
END
