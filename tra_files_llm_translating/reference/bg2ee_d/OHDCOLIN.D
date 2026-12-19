// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : OHDCOLIN.DLG
// source   : data/25Dialog.bif
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~OHDCOLIN~

IF ~~ THEN BEGIN 0 // from:
  SAY #74770 /* ~It's not true—that doesn't even make sense!~ [OH74770] */
  IF ~~ THEN EXTERN ~OHDBFATH~ 0
END

IF ~~ THEN BEGIN 1 // from:
  SAY #74774 /* ~But I didn't do anything!~ [OH74774] */
  IF ~~ THEN REPLY #74775 /* ~Sorry, Colin. We both knew it could only end badly.~ */ DO ~SetGlobal("OHD_ATTACK_COLIN","OH5000",1)
~ EXIT
END

IF ~~ THEN BEGIN 2 // from:
  SAY #74780 /* ~I swear to Torm, I've never seen this man in my life!~ [OH74780] */
  IF ~~ THEN REPLY #74781 /* ~Oh, you treacherous deceiver. How could I have given my heart to you?~ */ DO ~SetGlobal("OHD_ATTACK_COLIN","OH5000",1)
~ EXIT
  IF ~~ THEN REPLY #74782 /* ~Wait, you're not Colin—not my Colin. I'm sorry, I've made a terrible mistake.~ */ EXTERN ~DORNJ~ 302
  IF ~  IfValidForPartyDialogue("DORN")
~ THEN REPLY #74783 /* ~This joke ceases to amuse. Let's kill some people.~ */ EXTERN ~DORNJ~ 302
  IF ~  !IfValidForPartyDialogue("DORN")
~ THEN REPLY #74783 /* ~This joke ceases to amuse. Let's kill some people.~ */ EXTERN ~OHDFIREJ~ 1
END

IF ~~ THEN BEGIN 3 // from:
  SAY #74758 /* ~I knew it! ~ [OH74758] */
  IF ~~ THEN EXTERN ~OHDBRIDE~ 3
END

IF ~~ THEN BEGIN 4 // from:
  SAY #74760 /* ~Our nonexistent, imaginary child.~ [OH74760] */
  IF ~~ THEN EXTERN ~OHDBFATH~ 4
END

IF ~~ THEN BEGIN 5 // from:
  SAY #74762 /* ~Please, take all the time you want to talk to your insane and in no way pregnant daughter. For myself, I'll just be going now.~ [OH74762] */
  IF ~~ THEN EXTERN ~OHDBRIDE~ 4
END

IF ~~ THEN BEGIN 6 // from:
  SAY #74772 /* ~You are, my darling. How could you think otherwise?~ [OH74772] */
  IF ~~ THEN EXTERN ~OHDBFATH~ 5
END
