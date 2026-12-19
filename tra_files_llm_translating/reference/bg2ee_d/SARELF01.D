// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : SARELF01.DLG
// source   : data/25Dialog.bif
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~SARELF01~

IF ~Global("BulliesLeaveElves","GLOBAL",0)
Global("elfsanctuary","GLOBAL",0)
~ THEN BEGIN 0 // from:
  SAY #71427 /* ~Please help us. Gromnir's guards just won't leave us alone. I fear this can only end badly.~ */
  IF ~~ THEN EXIT
END

IF ~Global("BulliesLeaveElves","GLOBAL",1)
Global("elfsanctuary","GLOBAL",0)
~ THEN BEGIN 1 // from:
  SAY #73356 /* ~Thank you for saving us from those bullies. However, I am afraid we may yet run into trouble with the soldiers of this town.~ */
  IF ~~ THEN GOTO 2
END

IF ~OR(2)
Global("elfsanctuary","GLOBAL",1)
Global("elfsanctuary","GLOBAL",2)~ THEN BEGIN 2 // from: 1.0
  SAY #73357 /* ~We have nowhere to stay... we have no choice but to wander the streets. I fear we will soon run afoul of Gromnir's men once more.~ */
  IF ~~ THEN REPLY #73358 /* ~Perhaps I can find someone willing to take you in.~ */ GOTO 3
  IF ~~ THEN REPLY #73359 /* ~Things are tough all over. Suck it up.~ */ GOTO 3
  IF ~Global("elfsanctuary","GLOBAL",2)~ THEN REPLY #73362 /* ~Sister Farielle at the temple has agreed to give you refuge.~ */ GOTO 4
END

IF ~~ THEN BEGIN 3 // from: 2.0 2.1
  SAY #73360 /* ~We have no money, and the innkeeper turned us away because he feared our wives would draw unwanted attention from the soldiers. Who else would have the heart and the room to take us all in?~ */
  IF ~~ THEN DO ~SetGlobal("elfsanctuary","GLOBAL",1)~ EXIT
END

IF ~~ THEN BEGIN 4 // from: 2.2
  SAY #73363 /* ~Can this be true? The Sister's charity knows no bounds!~ */
  IF ~~ THEN GOTO 5
END

IF ~Global("elfsanctuary","GLOBAL",3)~ THEN BEGIN 5 // from: 4.0
  SAY #73364 /* ~Thank you, my <LADYLORD>... you are truly kind and gracious to go to such lengths to help us! ~ */
  IF ~~ THEN EXIT
  IF ~Global("elfsanctuary","GLOBAL",2)~ THEN GOTO 6
END

IF ~~ THEN BEGIN 6 // from: 5.1
  SAY #73367 /* ~Quickly, my friends... let us go to the temple!~ */
  IF ~~ THEN DO ~ReputationInc(1)
AddXP2DA("PLOT26A")
SetGlobal("elfsanctuary","GLOBAL",3)~ EXIT
END
