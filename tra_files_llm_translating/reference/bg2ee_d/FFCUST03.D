// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : FFCUST03.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~FFCUST03~
//////////////////////////////////////////////////
// WARNING: this file contains non-trivial WEIGHTs
//////////////////////////////////////////////////

IF WEIGHT #6 /* Triggers after states #: 8 7 6 5 4 3 even though they appear after this state */
~RandomNum(3,1)
~ THEN BEGIN 0 // from:
  SAY #25592 /* ~Did ye hear? There was a man fell off the bridge last week. I says he bloody jumped.~ */
  IF ~~ THEN EXIT
END

IF WEIGHT #7 /* Triggers after states #: 8 7 6 5 4 3 even though they appear after this state */
~RandomNum(3,2)
~ THEN BEGIN 1 // from:
  SAY #25593 /* ~Me husband spends half 'is time fishin' and the other half drinkin' like a fish, he does.~ */
  IF ~~ THEN EXIT
END

IF WEIGHT #8 /* Triggers after states #: 8 7 6 5 4 3 even though they appear after this state */
~RandomNum(3,3)
~ THEN BEGIN 2 // from:
  SAY #25594 /* ~All day spent cookin' and cleanin'... I expect to come here t' relax, I does.~ */
  IF ~~ THEN EXIT
END

IF WEIGHT #0 ~Global("MurdersSolved","GLOBAL",0)
RandomNum(3,1)
~ THEN BEGIN 3 // from:
  SAY #25595 /* ~I be scared to go out into th' streets at night... me husband says there be ghouls on the loose to eat yer flesh.~ */
  IF ~~ THEN EXIT
END

IF WEIGHT #1 ~Global("MurdersSolved","GLOBAL",1)
RandomNum(3,1)
~ THEN BEGIN 4 // from:
  SAY #25596 /* ~Are ye the ones who solved that murder? Did he really have a knife big as yer arm?~ */
  IF ~~ THEN EXIT
END

IF WEIGHT #2 ~Global("IKFFCustomer3Keldorn","GLOBAL",0)
InParty("Keldorn")
!StateCheck("Keldorn",STATE_SLEEPING)
RandomNum(2,1)
~ THEN BEGIN 5 // from:
  SAY #25597 /* ~Ach, I have ne'er seen a knight before. Ye keeps it bright and shiny, ye does.~ */
  IF ~~ THEN DO ~SetGlobal("IKFFCustomer3Keldorn","GLOBAL",1)
~ EXTERN ~KELDORJ~ 63
END

IF WEIGHT #3 ~Global("IKFFCustomer3Jaheira","GLOBAL",0)
IsValidForPartyDialog("Jaheira")
RandomNum(2,1)~ THEN BEGIN 6 // from:
  SAY #25599 /* ~A pox on me husband! I canno' believe he is not here!~ */
  IF ~~ THEN DO ~SetGlobal("IKFFCustomer3Jaheira","GLOBAL",1)~ EXTERN ~JAHEIRAJ~ 241
END

IF WEIGHT #4 ~Global("IKFFCustomer3Aerie","GLOBAL",0)
IsValidForPartyDialog("Aerie")
RandomNum(2,1)~ THEN BEGIN 7 // from:
  SAY #48819 /* ~What are ye doin' all got up like a backpack salesman, girl? Yes, you there with th' ears, missy. Ye should be findin' a man and settling down to raise babes!~ */
  IF ~~ THEN DO ~SetGlobal("IKFFCustomer3Aerie","GLOBAL",1)~ EXTERN ~AERIEJ~ 67
END

IF WEIGHT #5 ~Global("IKFFCustomer3Jan","GLOBAL",0)
IsValidForPartyDialog("Jan")
RandomNum(2,1)~ THEN BEGIN 8 // from:
  SAY #48820 /* ~Ach, I see ye've given up the sale of turnips, gnome. A sad thing. I always cared for yer turnips... fresh as anythin', 'ey were.~ */
  IF ~~ THEN DO ~SetGlobal("IKFFCustomer3Jan","GLOBAL",1)~ EXTERN ~JANJ~ 109
END
