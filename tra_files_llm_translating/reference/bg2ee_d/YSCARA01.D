// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : YSCARA01.DLG
// source   : data/25Dialog.bif
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~YSCARA01~

IF ~!Allegiance(Myself,ENEMY)
!CombatCounter(0)~ THEN BEGIN 0 // from:
  SAY #73949 /* ~We're doomed! Please help us!~ */
  IF ~~ THEN EXIT
END

IF ~!Allegiance(Myself,ENEMY)
CombatCounter(0)~ THEN BEGIN 1 // from:
  SAY #73950 /* ~Th-thank you for your aid... but there are more soldiers about for certain! I must flee!~ */
  IF ~~ THEN EXIT
END

IF ~Allegiance(Myself,ENEMY)~ THEN BEGIN 2 // from:
  SAY #73951 /* ~Why are you doing this?!~ */
  IF ~~ THEN EXIT
END
