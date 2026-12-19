// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : IRETHF03.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~IRETHF03~

IF ~~ THEN BEGIN 0 // from:
  SAY #52381 /* ~Where is your master, fiend? We seek Irenicus. Give us the upstart, and you shall survive!~ */
  IF ~~ THEN EXTERN ~VAMPIRE1~ 7
END

IF ~~ THEN BEGIN 1 // from:
  SAY #52389 /* ~Enough! Kill this creature and raze the guild. Irenicus shall learn what it is to betray the Shadow Thieves!~ */
  IF ~~ THEN DO ~ActionOverride("ulvaryl",Enemy())
ActionOverride("ulvaryl",MoveToObject("ishthf03"))
ActionOverride("ishthf03",DialogueInterrupt(FALSE))
ActionOverride("ishthf02",DialogueInterrupt(FALSE))
DialogueInterrupt(FALSE)
Attack("ulvaryl")
~ EXIT
END
