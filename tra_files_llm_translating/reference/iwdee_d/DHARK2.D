// creator  : /tmp/.mount_NearInhFdnjM/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Icewind Dale Enhanced Edition
// resource : DHARK2.DLG
// source   : data/DLGFILE.bif
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~DHARK2~

IF ~  RandomNum(3,1)
!Global("SPRITE_IS_DEADIDOL","GLOBAL",1)
~ THEN BEGIN 0 // from:
  SAY #18838 /* ~All god forgiven has find soul lost wading pit find child keep close...~ */
  IF ~~ THEN EXIT
END

IF ~  RandomNum(3,2)
!Global("SPRITE_IS_DEADIDOL","GLOBAL",1)
~ THEN BEGIN 1 // from:
  SAY #18840 /* ~Tremble baby keep home in the vast fall of peace wind crushing days of oil and murder...~ */
  IF ~~ THEN EXIT
END

IF ~  RandomNum(3,3)
!Global("SPRITE_IS_DEADIDOL","GLOBAL",1)
~ THEN BEGIN 2 // from:
  SAY #18841 /* ~Forgotten forever forgotten. Forever forgotten forever. He's gone...~ */
  IF ~~ THEN EXIT
END

IF ~  Global("SPRITE_IS_DEADIDOL","GLOBAL",1)
~ THEN BEGIN 3 // from:
  SAY #18842 /* ~...forgive me for what I have done, oh Father of Suffering. Though I do not deserve your clemency, I ask for your mercy at any cost to myself...~ */
  IF ~~ THEN EXIT
END
