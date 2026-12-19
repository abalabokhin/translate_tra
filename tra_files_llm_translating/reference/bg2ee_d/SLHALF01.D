// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : SLHALF01.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~SLHALF01~

IF ~See("Mazzy")
InParty("Mazzy")
!StateCheck("Mazzy",STATE_SLEEPING)
RandomNum(2,2)
Global("slhalf01mazzy","AR0400",0)
~ THEN BEGIN 0 // from:
  SAY #19994 /* ~By Brandobaris, you're wearing a mighty bit o' metal there for a kin!~ */
  IF ~~ THEN DO ~SetGlobal("slhalf01mazzy","AR0400",1)~ EXTERN ~MAZZYJ~ 70
END

IF ~See("Jan")
InParty("Jan")
!StateCheck("Jan",STATE_SLEEPING)
RandomNum(2,1)
Global("slhalf01jan","AR0400",0)
~ THEN BEGIN 1 // from:
  SAY #19996 /* ~Well, if it ain't Jan Jansen! How does ye fare?~ */
  IF ~~ THEN DO ~SetGlobal("slhalf01jan","AR0400",1)~ EXTERN ~JANJ~ 48
END

IF ~RandomNum(3,1)~ THEN BEGIN 2 // from:
  SAY #19999 /* ~The crime's so bad around 'ere, sometimes I swears I'll wake up to find me feet hairs missin'!~ */
  IF ~~ THEN EXIT
END

IF ~RandomNum(3,2)~ THEN BEGIN 3 // from:
  SAY #20000 /* ~Oh, there is thieves fightin' thieves here in the slums. 'Tis bad business, it is.~ */
  IF ~~ THEN EXIT
END

IF ~RandomNum(3,3)~ THEN BEGIN 4 // from:
  SAY #20004 /* ~Run around, run around, run around. *sigh* What I wouldn't give to just put me feet up in front o' the hearth.~ */
  IF ~~ THEN EXIT
END
