// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : GIRBA3.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~GIRBA3~
//////////////////////////////////////////////////
// WARNING: this file contains non-trivial WEIGHTs
//////////////////////////////////////////////////

IF WEIGHT #0 ~NumTimesTalkedTo(0)
~ THEN BEGIN 0 // from:
  SAY #8840 /* ~I have been a lost soul. When your race is used as a bogeyman, it is an uphill battle to even find a bag of dirt on a stable floor for the night.~ */
  IF ~~ THEN EXIT
END

IF WEIGHT #1 ~NumTimesTalkedTo(1)
~ THEN BEGIN 1 // from:
  SAY #8841 /* ~Color change~ */
  IF ~~ THEN EXIT
END

IF WEIGHT #4 /* Triggers after states #: 4 3 even though they appear after this state */
~True()
~ THEN BEGIN 2 // from:
  SAY #8842 /* ~I made the attempt to purchase land on the outskirts of Beregost. I dropped your good name whenever necessary to remain on steady footing locally.~ */
  IF ~~ THEN EXIT
END

IF WEIGHT #2 ~~ THEN BEGIN 3 // from:
  SAY #9025 /* ~You don't know him none. Deril is one big... er... he don't enjoy no one's company. You get lost.~ */
  IF ~~ THEN EXIT
END

IF WEIGHT #3 ~StateCheck(Myself,STATE_CHARMED)
~ THEN BEGIN 4 // from:
  SAY #9026 /* ~Well, you sure sound like his other guests. He doesn't like to be disturbed, but I will tell him you are here. Maybe you are just late for the party, or whatever. ~ */
  IF ~~ THEN EXIT
END
