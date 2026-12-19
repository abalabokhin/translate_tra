// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : CHELAN.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~CHELAN~

IF ~True()
~ THEN BEGIN 0 // from:
  SAY #18052 /* ~What you suggest sounds interesting. But will the Cowled Wizards not oppose us?~ */
  IF ~~ THEN REPLY #18053 /* ~And what is to stop me from using your body to enter the sphere myself?~ */ GOTO 1
  IF ~~ THEN REPLY #18054 /* ~I refuse. I think I prefer the goodwill of the Cowled Wizards and their reward.~ */ GOTO 2
  IF ~~ THEN REPLY #18055 /* ~I refuse. But I shall leave you to proceed as you will. Good luck to you.~ */ GOTO 3
END

IF ~~ THEN BEGIN 1 // from: 0.0
  SAY #18056 /* ~Very well, join and we shall see what is inside this planar sphere ourselves.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 2 // from: 0.1
  SAY #18057 /* ~Aye, I did, but 'tis not murder. They attacked me first. I refused to cooperate with their "request" and fled as soon as I was able to withdraw.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 3 // from: 0.2
  SAY #18058 /* ~How is it that you can enter this sphere? This whole story sounds like fantasy.~ */
  IF ~~ THEN EXIT
END
