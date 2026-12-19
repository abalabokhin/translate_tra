// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : PIRCOR06.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~PIRCOR06~

IF ~~ THEN BEGIN 0 // from:
  SAY #54297 /* ~Oh, leave the poor <PRO_MANWOMAN> alone, Ellie, <PRO_HESHE> is probably one of the new ones that the Lady has brought in.~ */
  IF ~~ THEN EXTERN ~PIRCOR05~ 1
END

IF ~~ THEN BEGIN 1 // from:
  SAY #54305 /* ~EEK! Help us!~ */
  IF ~~ THEN DO ~SetGlobal("GalvenaHostile","GLOBAL",1)
ActionOverride("pircor05",EscapeArea())
EscapeArea()~ EXIT
END

IF ~~ THEN BEGIN 2 // from:
  SAY #54314 /* ~Ooooh! Intrigue!~ */
  IF ~~ THEN EXTERN ~PIRCOR05~ 3
END

IF ~~ THEN BEGIN 3 // from:
  SAY #54317 /* ~Yes, Ellie.~ */
  IF ~~ THEN DO ~SetGlobal("MovedCook","GLOBAL",1)
MoveToPoint([478.310])
Wait(2)
ActionOverride("pircor05",StartDialogueNoSet([PC]))~ EXIT
END

IF ~~ THEN BEGIN 4 // from:
  SAY #54334 /* ~An assassin! Ellie, what do we do?~ */
  IF ~~ THEN EXTERN ~PIRCOR05~ 3
END

IF ~~ THEN BEGIN 5 // from:
  SAY #54481 /* ~I could take it to the guards, Ellie!~ */
  IF ~~ THEN EXTERN ~PIRCOR05~ 15
END

IF ~~ THEN BEGIN 6 // from:
  SAY #54484 /* ~I've been torn from my family and forced into servitude by Galvena! I don't know how much longer I can take it! Already, this <PRO_MANWOMAN> has gotten this far. If I do this, I may be freed. I MUST try!~ */
  IF ~~ THEN EXTERN ~PIRCOR05~ 16
END

IF ~Global("SleepingPotionPlot","GLOBAL",1)~ THEN BEGIN 7 // from:
  SAY #54497 /* ~Follow me, <PRO_SIRMAAM>, but stay back.~ */
  IF ~~ THEN DO ~SetGlobal("SleepingPotionPlot","GLOBAL",2)
EscapeAreaMove("ar1608",257,248,10)
~ EXIT
END

IF ~Global("SleepingPotionPlot","GLOBAL",0)~ THEN BEGIN 8 // from:
  SAY #54503 /* ~I could get in trouble for talking to you. Please see Ellie if you need something.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 9 // from:
  SAY #54600 /* ~It is tempting. I've brought you a bit of ale. Standing guard can be such thirsty work.~ */
  IF ~~ THEN EXTERN ~PIRMUR04~ 13
END

IF ~Global("SleepingPotionPlot","GLOBAL",5)~ THEN BEGIN 10 // from:
  SAY #54605 /* ~It worked, m'<PRO_LADYLORD>. Captain Rerdes is in Lady Galvena's room. Follow me. The key to the cells can be found within.~ */
  IF ~~ THEN DO ~MoveToPointNoInterrupt([331.260])
OpenDoor("Door01")
MoveBetweenAreas("ar1613",[594.475],7)
AddexperienceParty(4000)~ EXIT
END

IF ~~ THEN BEGIN 11 // from:
  SAY #54608 /* ~The Lady asked me to bring this to you. She said that you deserved a break.~ */
  IF ~~ THEN EXTERN ~PIRMUR05~ 1
END

IF ~~ THEN BEGIN 12 // from:
  SAY #54609 /* ~Here, Captain. Enjoy.~ */
  IF ~~ THEN EXTERN ~PIRMUR05~ 2
END

IF ~~ THEN BEGIN 13 // from:
  SAY #54610 /* ~Uh... clients, Captain. I'll take them out of the room with haste. Please, drink up.~ */
  IF ~~ THEN EXTERN ~PIRMUR05~ 3
END

IF ~Global("SleepingPotionPlot","GLOBAL",6)~ THEN BEGIN 14 // from:
  SAY #54616 /* ~It is finished, <PRO_SIRMAAM>. Please, find the key and free poor Claire. I have done all that I can do. Good luck and thank you for what you are about to do for us!~ */
  IF ~~ THEN DO ~EscapeArea()
AddexperienceParty(4000)~ EXIT
END
