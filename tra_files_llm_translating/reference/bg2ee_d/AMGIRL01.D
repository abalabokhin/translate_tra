// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : AMGIRL01.DLG
// source   : data/25Dialog.bif
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~AMGIRL01~

IF ~RandomNum(3,1)~ THEN BEGIN 0 // from:
  SAY #67204 /* ~Wizards have pointy hats. When I grow up, I want to be a wizard.~ */
  IF ~~ THEN EXIT
END

IF ~RandomNum(3,2)~ THEN BEGIN 1 // from:
  SAY #67205 /* ~Papa says Balthazar is nel... negel... neligegenting his duty to protect us.~ */
  IF ~~ THEN EXIT
END

IF ~RandomNum(3,3)~ THEN BEGIN 2 // from:
  SAY #67207 /* ~Papa says I can't go to the secret caves anymore. But I just want to see the pretty stuff they sell there.~ */
  IF ~~ THEN EXIT
END
