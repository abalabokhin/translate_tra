// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : UDDROW29.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~UDDROW29~

IF ~!Class(LastTalkedToBy,MAGE_ALL)~ THEN BEGIN 0 // from:
  SAY #52866 /* ~I am a graduate of Sorcere, and I have little to say to one such as you, <MALEFEMALE>. Master the Art as I have, and perhaps we might have cause to speak.~ */
  IF ~~ THEN EXIT
END

IF ~Class(LastTalkedToBy,MAGE_ALL)
Gender(LastTalkedToBy,MALE)
RandomNum(3,1)~ THEN BEGIN 1 // from:
  SAY #52871 /* ~You are a manner of mage, are you not, male? You should come to the Tower and join us rather than follow the beckonings of House Despana.~ */
  IF ~~ THEN EXIT
END

IF ~Class(LastTalkedToBy,MAGE_ALL)
Gender(LastTalkedToBy,MALE)
RandomNum(3,2)~ THEN BEGIN 2 // from:
  SAY #52872 /* ~Ah. I sense that you have some amount of mastery of the Art, male. Strange, truly, that you were not sent our way... even if you hailed from Ched Nasad.~ */
  IF ~~ THEN EXIT
END

IF ~Class(LastTalkedToBy,MAGE_ALL)
Gender(LastTalkedToBy,MALE)
RandomNum(3,3)~ THEN BEGIN 3 // from:
  SAY #52874 /* ~You have not been sent to replace me, have you? Is your Art superior to mine? I will not have it! I am most favored by my House... I will not be replaced by you!~ */
  IF ~~ THEN DO ~RunAwayFrom(LastTalkedToBy,60)~ EXIT
END

IF ~Class(LastTalkedToBy,MAGE_ALL)
Gender(LastTalkedToBy,FEMALE)~ THEN BEGIN 4 // from:
  SAY #52876 /* ~You... seem to have some glimmer of the Art in you... but you are female. I have never heard of a drow female mage. Obviously, I am mistaken... excuse me.~ */
  IF ~~ THEN EXIT
END
