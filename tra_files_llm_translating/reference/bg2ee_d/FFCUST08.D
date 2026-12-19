// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : FFCUST08.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~FFCUST08~

IF ~RandomNum(4,1)
~ THEN BEGIN 0 // from:
  SAY #25681 /* ~I know what you're thinking... halflings aren't anything but thieves, right? Well, bully on you!~ */
  IF ~~ THEN EXIT
END

IF ~RandomNum(4,2)
~ THEN BEGIN 1 // from:
  SAY #25682 /* ~Hey! I'm walking here! I'm walking here! Just 'cause I'm short doesn't mean you can push me around!~ */
  IF ~~ THEN EXIT
END

IF ~RandomNum(4,3)
~ THEN BEGIN 2 // from:
  SAY #25683 /* ~You think I can't fight monsters, do ya? Just 'cause I'm short? Well, I can run through an orc's legs better than anybody!~ */
  IF ~~ THEN EXIT
END

IF ~RandomNum(4,4)
~ THEN BEGIN 3 // from:
  SAY #25684 /* ~You stop your glaring! I saw you glare! I'll bite yer kneecaps off, I will!~ */
  IF ~~ THEN EXIT
END

IF ~Global("IKFFCustomer8Minsc","GLOBAL",0)
InParty("Minsc")
!StateCheck("Minsc",STATE_SLEEPING)
RandomNum(2,1)
~ THEN BEGIN 4 // from:
  SAY #25685 /* ~You think you're so big an' tough, big bald man? I could take ya, I could! I could take ya!~ */
  IF ~~ THEN DO ~SetGlobal("IKFFCustomer8Minsc","GLOBAL",1)
~ EXTERN ~MINSCJ~ 51
END

IF ~Global("IKFFCustomer8Nalia","GLOBAL",0)
InParty("Nalia")
!StateCheck("Nalia",STATE_SLEEPING)
RandomNum(2,1)
~ THEN BEGIN 5 // from:
  SAY #25687 /* ~You just watch who ye're looking at, human lady! I could poke yer belly faster than you could yell!~ */
  IF ~~ THEN DO ~SetGlobal("IKFFCustomer8Nalia","GLOBAL",1)
~ EXTERN ~NALIAJ~ 124
END

IF ~Global("IKFFCustomer8Mazzy","GLOBAL",0)
IsValidForPartyDialog("Mazzy")
RandomNum(2,1)~ THEN BEGIN 6 // from:
  SAY #48837 /* ~Wow! Mazzy Fentan! I remember you!~ */
  IF ~~ THEN DO ~SetGlobal("IKFFCustomer8Mazzy","GLOBAL",1)~ EXTERN ~MAZZYJ~ 139
END

IF ~~ THEN BEGIN 7 // from:
  SAY #48838 /* ~Yup. You just wait... I'll be renowned as the greatest halfling sorcerer around Faerûn in years to come! Just you wait!~ */
  IF ~~ THEN EXIT
END

IF ~Global("IKFFCustomer8Aerie","GLOBAL",0)
IsValidForPartyDialog("Aerie")
RandomNum(2,1)~ THEN BEGIN 8 // from:
  SAY #48839 /* ~Hey! You there! Tall lady! Did you look down at me! Huh? Didja?! That isn't very nice, ya know!~ */
  IF ~~ THEN DO ~SetGlobal("IKFFCustomer8Aerie","GLOBAL",1)
~ EXTERN ~AERIEJ~ 69
END
