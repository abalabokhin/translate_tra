// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : THIEF4.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~THIEF4~

IF ~RandomNum(6,1)
~ THEN BEGIN 0 // from:
  SAY #21667 /* ~Don't push me. I don't recognize you, and that means I don't like you.~ */
  IF ~~ THEN EXIT
END

IF ~RandomNum(6,2)
~ THEN BEGIN 1 // from:
  SAY #21668 /* ~I don't care if Renal wants business with you. You smell rotten to me.~ */
  IF ~~ THEN EXIT
END

IF ~RandomNum(6,3)
!Global("TalkedToRenal","GLOBAL",1)
~ THEN BEGIN 2 // from:
  SAY #21669 /* ~Get and talk to Renal... he's the only one around here who wants anything to do with you.~ */
  IF ~~ THEN EXIT
END

IF ~RandomNum(6,4)
~ THEN BEGIN 3 // from:
  SAY #21670 /* ~Nothing can withstand the wrath of the Shadow Thieves... just mind that.~ */
  IF ~~ THEN EXIT
END

IF ~RandomNum(6,5)
~ THEN BEGIN 4 // from:
  SAY #21671 /* ~Normally those who know where we are die quickly.~ */
  IF ~~ THEN EXIT
END

IF ~RandomNum(6,6)
~ THEN BEGIN 5 // from:
  SAY #21672 /* ~Step away, <BROTHERSISTER>, I don't want to have to get lethal here...~ */
  IF ~~ THEN EXIT
END
