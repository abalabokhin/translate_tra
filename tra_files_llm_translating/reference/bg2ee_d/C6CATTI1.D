// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : C6CATTI1.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~C6CATTI1~

IF ~~ THEN BEGIN 0 // from:
  SAY #53297 /* ~Careful, Drizzt... <PRO_HESHE> looks more powerful than ye remember, perhaps. Ye wouldn't want to be startin' something ye cannot finish.~ */
  IF ~~ THEN EXTERN ~C6DRIZZ1~ 3
END

IF ~~ THEN BEGIN 1 // from:
  SAY #53360 /* ~Then I be thinking we have little choice, Drizzt. Such a <PRO_MANWOMAN> we cannot be allowin' to run free... who knows what horrid acts <PRO_HESHE> has committed on others?~ */
  IF ~~ THEN EXTERN ~C6DRIZZ1~ 18
END

IF ~~ THEN BEGIN 2 // from:
  SAY #53385 /* ~That be not good enough. Ye assaulted a hero of the realms with nary a reason and stole what was rightfully his. Ye're lucky he did not strike ye down as soon as we spotted ye.~ */
  IF ~~ THEN EXTERN ~C6DRIZZ1~ 27
END

IF ~~ THEN BEGIN 3 // from:
  SAY #53426 /* ~Well, of course we be trying to help ye find it, but all Drizzt was wondering was—~ */
  IF ~~ THEN EXTERN ~C6BRUEN1~ 7
END
