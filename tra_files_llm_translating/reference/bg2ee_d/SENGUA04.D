// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : SENGUA04.DLG
// source   : data/25Dialog.bif
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~SENGUA04~

IF ~Global("SendaiSlaveFight","GLOBAL",0)~ THEN BEGIN 0 // from:
  SAY #67472 /* ~Forward, slaves! Destroy the intruder, or the mistress will flay our flesh until we beg for death!~ */
  IF ~~ THEN DO ~DialogueInterrupt(FALSE)
SetGlobal("SendaiSlaveFight","GLOBAL",1)
SetGlobal("SelfInit","LOCALS",1)
CreateVisualEffectObject("spdimndr",Myself)
Wait(2)
//CreateVisualEffect("spdimndr",[782.1073])
//Wait(1)
JumpToPoint([782.1073])
SetGlobalTimer("HordeTimer","AR6102",12)~ EXIT
END

IF ~Global("SendaiSlaveFight","GLOBAL",1)~ THEN BEGIN 1 // from:
  SAY #71978 /* ~Worthless slaves! Why aren't they dead yet? Keep fighting!~ */
  IF ~~ THEN DO ~DialogueInterrupt(FALSE)
SetGlobal("SendaiSlaveFight","GLOBAL",2)
SetGlobal("SelfInit","LOCALS",1)
SetGlobalTimer("HordeTimer","AR6102",6)
CreateVisualEffectObject("spdimndr",Myself)
Wait(2)
JumpToPoint([1478.877])~ EXIT
END

IF ~Global("SendaiSlaveFight","GLOBAL",2)~ THEN BEGIN 2 // from:
  SAY #71979 /* ~Why have they not fallen? The mistress shall feed you all to the Spider Queen's children!~ */
  IF ~~ THEN DO ~DialogueInterrupt(FALSE)
SetGlobal("SendaiSlaveFight","GLOBAL",3)
SetGlobal("SelfInit","LOCALS",1)
SetGlobalTimer("HordeTimer","AR6102",1)
CreateVisualEffectObject("spdimndr",Myself)
Wait(2)
JumpToPoint([2284.996])~ EXIT
END

IF ~Global("SendaiSlaveFight","GLOBAL",3)
~ THEN BEGIN 3 // from:
  SAY #71980 /* ~Incompetent slaves! I shall kill them myself!~ */
  IF ~~ THEN DO ~SetGlobal("SendaiSlaveFight","GLOBAL",4)
DestroyItem("sengua04")
Enemy()~ EXIT
END
