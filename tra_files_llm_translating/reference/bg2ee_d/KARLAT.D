// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : KARLAT.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~KARLAT~

IF ~True()
~ THEN BEGIN 0 // from:
  SAY #17905 /* ~Talk all you want, but they have hired me to perform a job and I shall do it.~ */
  IF ~~ THEN REPLY #17906 /* ~A planar sphere appeared in the slums of Athkatla weeks ago. My ancestor, the necromancer Lavok, built that sphere as some sort of planar-traveling device.~ */ GOTO 1
  IF ~~ THEN REPLY #17907 /* ~I have no desire to meet my ancestor, and even less desire to help the Cowled Wizards, who seem certain that my body is the only key to the sphere... alive or no.~ */ GOTO 2
  IF ~~ THEN REPLY #17908 /* ~They tried to force my cooperation when I refused to aid them, and I had hidden myself away as a result. I thought I had been successful as well, until you came.~ */ GOTO 3
END

IF ~~ THEN BEGIN 1 // from: 0.0
  SAY #17909 /* ~Then they have not been entirely truthful to me. How do you propose we solve this?~ */
  IF ~~ THEN DO ~Enemy()
~ EXIT
END

IF ~~ THEN BEGIN 2 // from: 0.1
  SAY #17910 /* ~Who are you that I should believe you? How do I know that you are not lying to me?~ */
  IF ~~ THEN DO ~Enemy()
~ EXIT
END

IF ~~ THEN BEGIN 3 // from: 0.2
  SAY #17911 /* ~Why would you fear this Lavok? This ancestor of yours is certainly dead.~ */
  IF ~~ THEN DO ~Enemy()
~ EXIT
END
