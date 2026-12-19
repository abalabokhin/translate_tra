// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : JUGCOL01.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~JUGCOL01~

IF ~~ THEN BEGIN 0 // from:
  SAY #33786 /* ~FATHER!~ */
  IF ~~ THEN EXIT
END

IF ~Dead("Juggernaut")
!Dead("Jermien")
!StateCheck("Jermien",STATE_SLEEPING)
See("Jermien")
~ THEN BEGIN 1 // from:
  SAY #33787 /* ~F-father?! You're alive! Oh, thank the gods!~ */
  IF ~~ THEN EXTERN ~JUGJER01~ 30
END

IF ~~ THEN BEGIN 2 // from:
  SAY #33790 /* ~Oh, Daar! Oh, Daar, it was terrible!~ */
  IF ~~ THEN EXTERN ~JUGJER01~ 31
END

IF ~~ THEN BEGIN 3 // from:
  SAY #33793 /* ~Oh, Father! Are you serious? Thank you!~ */
  IF ~~ THEN EXTERN ~JUGDAR01~ 11
END

IF ~Dead("Juggernaut")
Dead("Jermien")
!Dead("Daar")
!StateCheck("Daar",STATE_SLEEPING)
See("Daar")
~ THEN BEGIN 4 // from:
  SAY #33796 /* ~Father! Oh, Father, what have you done?!~ */
  IF ~~ THEN EXTERN ~JUGDAR01~ 12
END

IF ~~ THEN BEGIN 5 // from:
  SAY #33798 /* ~Daar! Daar, it was terrible! One... one of father's creations... it turned on him! And... and now he's dead!~ */
  IF ~~ THEN EXTERN ~JUGDAR01~ 14
END

IF ~~ THEN BEGIN 6 // from:
  SAY #33800 /* ~A-all right... I just... I just wish father had...~ */
  IF ~~ THEN EXTERN ~JUGDAR01~ 13
END

IF ~RandomNum(3,1)
~ THEN BEGIN 7 // from:
  SAY #33806 /* ~*sigh* Father will never let me marry Daar. That is all I wish to do... I don't know why he won't change his mind!~ */
  IF ~~ THEN EXIT
END

IF ~RandomNum(3,2)
~ THEN BEGIN 8 // from:
  SAY #33807 /* ~I don't know why Father won't let me go. I'll never be a sorceress like he wants me to!~ */
  IF ~~ THEN EXIT
END

IF ~RandomNum(3,3)
~ THEN BEGIN 9 // from:
  SAY #33808 /* ~I love Daar... but Father will have none of it! Now he's making this... thing... to watch over me when he leaves! This is just terrible!~ */
  IF ~~ THEN EXIT
END
