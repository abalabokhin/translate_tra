// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : AEWERE2.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~AEWERE2~

IF ~~ THEN BEGIN 0 // from:
  SAY #41016 /* ~Perhaps so, perhaps so, but are we not amazing in combat? Even in these frail and hairless skins?~ */
  IF ~~ THEN EXTERN ~AEWERE3~ 0
END

IF ~~ THEN BEGIN 1 // from:
  SAY #41024 /* ~Are we worried about our appearance when it is no more permanent than the shifting of day or night?~ */
  IF ~~ THEN EXTERN ~AEWERE1~ 1
END

IF ~~ THEN BEGIN 2 // from:
  SAY #41029 /* ~You should be worried about the gnolls. Desperately stupid canines. No sense of self-worth outside of combat.~ */
  IF ~~ THEN EXTERN ~AEWERE3~ 2
END

IF ~~ THEN BEGIN 3 // from:
  SAY #41037 /* ~They look about our size, and we do go through so many sets of clothing each night.~ */
  IF ~~ THEN EXTERN ~AEWERE1~ 2
END

IF ~~ THEN BEGIN 4 // from:
  SAY #41041 /* ~No, I'm afraid you won't be going anywhere. I vote we stop playing with the food.~ */
  IF ~~ THEN EXTERN ~AEWERE3~ 4
END

IF ~~ THEN BEGIN 5 // from:
  SAY #41049 /* ~Well, that was rude. I'm not sure <HESHE> is to my tastes at all.~ */
  IF ~~ THEN EXTERN ~AEWERE3~ 5
END
