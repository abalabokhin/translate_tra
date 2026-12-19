// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : COPCUST2.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~COPCUST2~

IF ~~ THEN BEGIN 0 // from:
  SAY #23686 /* ~MmmMMMmmMmm. Just wonderfully, my love.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 1 // from:
  SAY #23691 /* ~Mmmm. Like I'm ready to float off into the clouds, my love...~ */
  IF ~~ THEN EXIT
END

IF ~RandomNum(6,1)
!Dead("copcust1")~ THEN BEGIN 2 // from:
  SAY #23699 /* ~I'm feeeeeeling very sleepy. Please don't talk to me.~ */
  IF ~~ THEN EXIT
END

IF ~RandomNum(6,2)
~ THEN BEGIN 3 // from:
  SAY #23700 /* ~...hahaHAhahaHAHA... *giggle*~ */
  IF ~~ THEN EXIT
END

IF ~RandomNum(6,3)
~ THEN BEGIN 4 // from:
  SAY #23701 /* ~...I think Lehtinan is the most DARLING man to make this place for us...~ */
  IF ~~ THEN EXIT
END

IF ~RandomNum(6,4)
~ THEN BEGIN 5 // from:
  SAY #23702 /* ~...MMMmmm... all I can think of is those slaves in the pit... what was that gorgeous one's name? Hendak? MMmmm...~ */
  IF ~~ THEN EXIT
END

IF ~RandomNum(6,5)
~ THEN BEGIN 6 // from:
  SAY #23703 /* ~...I've won twice today betting on Hendak, that fighting slave... wonderful man, that...~ */
  IF ~~ THEN EXIT
END

IF ~RandomNum(6,6)
~ THEN BEGIN 7 // from:
  SAY #23704 /* ~I wonder if they're going to start another fight soon? Hmmm... maybe I'll just take a quick nap instead...~ */
  IF ~~ THEN EXIT
END
