// creator  : /tmp/.mount_NearInhFdnjM/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Icewind Dale Enhanced Edition
// resource : CDVEX.DLG
// source   : data/DLGFILE.bif
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~CDVEX~

IF ~  True()
~ THEN BEGIN 0 // from:
  SAY #24280 /* ~What?! RAAAGH! Fine, you despicable creature. Wear me now, and when your time comes, I will wear your soul like a prized gem around my neck.~ */
  IF ~~ THEN DO ~TakePartyItemAll("vexed")
TakePartyItemAll("vexed2")
GiveItemCreate("Vexed3",LastTalkedToBy,1,1,1)
DestroySelf()
~ JOURNAL #23545 /* ~We demanded Vexing Thoughts submit to our will, and he agreed.~ */ EXIT
END
