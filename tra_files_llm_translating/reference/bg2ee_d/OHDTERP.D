// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : OHDTERP.DLG
// source   : data/25Dialog.bif
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~OHDTERP~

IF ~  Global("OHD_enter_terpfen","oh5300",2)
~ THEN BEGIN 0 // from:
  SAY #75067 /* ~I'm Terpfen. What's your business here?~ [OH75067] */
  IF ~~ THEN DO ~SetGlobal("OHD_enter_terpfen","oh5300",3)
~ EXTERN ~OHDHOKK~ 0
END

IF ~~ THEN BEGIN 1 // from:
  SAY #75078 /* ~I've another point for you at the end of my sword if you're still here in the next fifteen seconds.~ [OH75078] */
  IF ~~ THEN EXTERN ~OHDHOKK~ 3
END

IF ~~ THEN BEGIN 2 // from:
  SAY #75080 /* ~Justice is Tyr's dominion, Hokkney. The followers of Helm stand on guard, not in judgment. Well, blackguard, what's it to be?~ [OH75080] */
  IF ~~ THEN EXTERN ~DORNJ~ 368
END

IF ~~ THEN BEGIN 3 // from:
  SAY #75081 /* ~My orders are to protect you, Hokkney. I'm not your servant, nor am I an assassin. You lot, begone before I lose my patience.~ [OH75081] */
  IF ~~ THEN EXTERN ~OHDHOKK~ 3
END
