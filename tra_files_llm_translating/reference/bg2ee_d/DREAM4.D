// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : DREAM4.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~DREAM4~

IF ~  NumTimesTalkedTo(0)
!Global("dream","AR0014",11)
~ THEN BEGIN 0 // from:
  SAY #54076 /* ~You are to be given a gift. It is a valuable prize, one that you had better appreciate.~ [DREAM406] */
  IF ~  !NumInPartyGT(1)
~ THEN GOTO 2
  IF ~  NumInPartyGT(1)
~ THEN GOTO 1
END

IF ~~ THEN BEGIN 1 // from: 0.1
  SAY #54078 /* ~You worry for your comrades, perhaps? Leave them, abandon them, and become what you must.~ [DREAM407] */
  IF ~~ THEN GOTO 3
END

IF ~~ THEN BEGIN 2 // from: 0.0
  SAY #54080 /* ~You are alone. You have no one else. You should accept what you are... resistance makes you weak.~ [DREAM408] */
  IF ~~ THEN GOTO 3
END

IF ~~ THEN BEGIN 3 // from: 1.0 2.0
  SAY #54089 /* ~There is great power in your heritage. Use it... and you will become closer to who you are... what you could be.~ [DREAM409] */
  IF ~~ THEN DO ~StartCutSceneMode()
CreateVisualEffectObject("SPFLESHS",Player1)
ActionOverride(Player1,ApplySpell(Myself,SLAYER_CHANGE_CUT_SCENE))
SetGlobal("dream","AR0014",2)
Wait(2)
StartDialogNoSet(Player1)
~ EXIT
END

IF ~  Global("dream","AR0014",2)
~ THEN BEGIN 4 // from:
  SAY #54090 /* ~Feel what is in the void. Use the tools that you are given. Become part of something greater. I am in you, and I know what is best.~ [DREAM410] */
  IF ~~ THEN GOTO 5
END

IF ~~ THEN BEGIN 5 // from: 4.0
  SAY #54091 /* ~Each time you use it, each time you accept it, you move a little closer to the evil within.~ [DREAM411] */
  IF ~~ THEN GOTO 6
END

IF ~~ THEN BEGIN 6 // from: 5.0
  SAY #54282 /* ~Perhaps you lose yourself in the end, but you will go to greater reward than you can know.~ [DREAM412] */
  IF ~~ THEN GOTO 7
END

IF ~~ THEN BEGIN 7 // from: 6.0
  SAY #54283 /* ~After all, what does an eternity of nothingness matter... when you can destroy all that would oppose your development as easy as "one"...~ [DREAM413] */
  IF ~~ THEN DO ~StartCutSceneMode()
SetGlobal("dream","AR0014",3)
ActionOverride(Player1,Attack("drsar"))
Wait(4)
Kill("drsar")
SetGlobal("dream","AR0014",4)
Wait(2)
StartDialogNoSet(Player1)
~ EXIT
END

IF ~  Global("dream","AR0014",4)
~ THEN BEGIN 8 // from:
  SAY #54284 /* ~"Two."~ [DREAM414] */
  IF ~~ THEN DO ~StartCutSceneMode()
SetGlobal("dream","AR0014",5)
ActionOverride(Player1,Attack("drbod"))
Wait(4)
Kill("drbod")
SetGlobal("dream","AR0014",6)
Wait(1)
StartDialogNoSet(Player1)
~ EXIT
END

IF ~  Global("dream","AR0014",6)
~ THEN BEGIN 9 // from:
  SAY #54285 /* ~"Three."~ [DREAM415] */
  IF ~~ THEN DO ~StartCutSceneMode()
SetGlobal("dream","AR0014",7)
ActionOverride(Player1,Attack("driren"))
Wait(4)
Kill("driren")
SetGlobal("dream","AR0014",8)
Wait(1)
StartDialogNoSet(Player1)
~ EXIT
END

IF ~  Global("dream","AR0014",8)
~ THEN BEGIN 10 // from:
  SAY #54286 /* ~"Four."~ [DREAM416] */
  IF ~~ THEN DO ~StartCutSceneMode()
SetGlobal("dream","AR0014",9)
GiveItemCreate("minhp1",Myself,1,0,0)
FillSlot(SLOT_AMULET)
ActionOverride(Player1,Attack("Drim02"))
Wait(3)
ClearAllActions()
SmallWait(5)
Kill(Myself)
EndCutSceneMode()
~ EXIT
END

IF ~  Global("dream","AR0014",11)
~ THEN BEGIN 11 // from:
  SAY #54287 /* ~"Five!"~ [DREAM417] */
  IF ~~ THEN DO ~FadeToColor([30.0],0)
StartCutSceneMode()
StartCutSceneEx("Cut49e",FALSE)
~ EXIT
END
