// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : RNGWLF03.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~RNGWLF03~

IF ~Global("SpawnAnathHuman","GLOBAL",0)~ THEN BEGIN 0 // from:
  SAY #41466 /* ~You will not steal my vengeance!~ */
  IF ~~ THEN DO ~SetGlobal("SpawnAnathHuman","GLOBAL",1)
MoveToPointNoInterrupt([613.646])
EscapeArea()~ EXIT
END

IF ~Global("SpawnAnathHuman","GLOBAL",1)~ THEN BEGIN 1 // from:
  SAY #41467 /* ~<CHARNAME>, it's a trap! Use the mirror... to the left of the crystal there... to gather what light is left and avenge my pack!~ */
  IF ~~ THEN DO ~Kill(MYSELF)~ UNSOLVED_JOURNAL #9704 /* ~Investigate the deaths in the Umar Hills

Anath's dying words said to use a glass to gather "what light is left" to avenge her pack. A hint, perhaps, to use something remaining from the old temple of Amaunator?~ */ EXIT
END
