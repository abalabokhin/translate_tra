// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : ACOLYTE1.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~ACOLYTE1~

IF ~True()
~ THEN BEGIN 0 // from:
  SAY #27546 /* ~Come, my children! Fear the power of Talos! Join us in reverent worship to avoid the disasters that are sure to strike us down in the days to come!~ */
  IF ~OR(2)
Alignment(LastTalkedToBy,MASK_GOOD)
Alignment(LastTalkedToBy,MASK_GENEUTRAL)
~ THEN REPLY #27547 /* ~I thought Talos was an evil god... how is it that he is openly worshipped here?~ */ GOTO 1
  IF ~Alignment(LastTalkedToBy,MASK_EVIL)
~ THEN REPLY #27548 /* ~I have heard a bit of Talos... tell me more.~ */ GOTO 2
  IF ~Global("BeholderPlot","GLOBAL",1)
~ THEN REPLY #27820 /* ~What can you tell me of these missing priests?~ */ GOTO 6
  IF ~~ THEN REPLY #27549 /* ~I am interested in worshipping no one, priest.~ */ GOTO 3
  IF ~~ THEN REPLY #27550 /* ~Excuse me, I'll be on my way.~ */ GOTO 4
END

IF ~~ THEN BEGIN 1 // from: 0.0
  SAY #27551 /* ~Evil? Is a hurricane evil as it thunders across the coasts with its wind? The power of destruction lies in all men's hands. We must respect its potency.~ */
  IF ~!IsValidForPartyDialog("Keldorn")
!IsValidForPartyDialog("Jaheira")~ THEN GOTO 2
  IF ~IsValidForPartyDialog("Keldorn")~ THEN EXTERN ~KELDORJ~ 161
  IF ~!IsValidForPartyDialog("Keldorn")
IsValidForPartyDialog("Jaheira")~ THEN EXTERN ~JAHEIRAJ~ 414
END

IF ~~ THEN BEGIN 2 // from: 0.1 1.0
  SAY #27553 /* ~Talos is only as vindictive as nature itself. He heralds destruction! Kneel to him so that you will not be murdered by his judgment!~ */
  IF ~~ THEN REPLY #27554 /* ~I am not interested in worshipping any deities at the moment, thank you.~ */ GOTO 3
  IF ~~ THEN REPLY #27555 /* ~I may enter the church at any time, yes?~ */ GOTO 5
  IF ~~ THEN REPLY #27556 /* ~Excuse me, I'll be on my way.~ */ GOTO 4
END

IF ~~ THEN BEGIN 3 // from: 0.3 2.0
  SAY #27557 /* ~If that is your wish, heretic, then I cannot promise your protection. O bend your knees and pray, fool, that Talos will spare you on the day of judgment!~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 4 // from: 0.4 2.2
  SAY #27558 /* ~Fool! You must fear Talos! You must obey him! Or surely shall you be destroyed by the power of his wrath!~ */
  IF ~!IsValidForPartyDialog("Jan")~ THEN EXIT
  IF ~IsValidForPartyDialog("Jan")~ THEN EXTERN ~JANJ~ 123
END

IF ~~ THEN BEGIN 5 // from: 2.1
  SAY #27559 /* ~The church of Talos is open to all believers, as well as those who seek protection from the wrath of the Destroyer. Enter with your eyes downcast, supplicant.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 6 // from: 0.2
  SAY #27821 /* ~Bah! It is the end come upon us! Many of our priests have disappeared... but some have returned to preach for this devil god! Talos will take revenge!~ */
  IF ~~ THEN EXIT
END
