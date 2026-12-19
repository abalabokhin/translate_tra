// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : UDCOM01.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~UDCOM01~

IF ~RandomNum(6,1)~ THEN BEGIN 0 // from:
  SAY #52892 /* ~I am sorry, I've little time for talk... I have errands that I must perform for my House quickly, or I shall be punished severely.~ */
  IF ~~ THEN EXIT
END

IF ~RandomNum(6,2)~ THEN BEGIN 1 // from:
  SAY #52893 /* ~There doesn't seem to be as many guards about as there once was... I've heard that the matron mothers are planning to war on the devourers.~ */
  IF ~~ THEN EXIT
END

IF ~RandomNum(6,3)~ THEN BEGIN 2 // from:
  SAY #52894 /* ~My eldest son was killed by an eye tyrant more than a week ago. They say the beast has been roaming the great cavern for over a month.~ */
  IF ~~ THEN EXIT
END

IF ~RandomNum(6,4)~ THEN BEGIN 3 // from:
  SAY #52895 /* ~Soon Lolth will destroy the other false gods of the drow... and she shall rule over us completely. The Spider Queen will command her dark host with a great might!~ */
  IF ~~ THEN EXIT
END

IF ~RandomNum(6,5)~ THEN BEGIN 4 // from:
  SAY #52896 /* ~We normally don't harbor refugees from other cities... the matrons must have needed your battle skills quite badly.~ */
  IF ~~ THEN EXIT
END

IF ~RandomNum(6,6)~ THEN BEGIN 5 // from:
  SAY #52897 /* ~Where did that child get off to? I must collect him for the day end meal, and he's already gone and disappeared. His mother shall be furious!~ */
  IF ~~ THEN EXIT
END
