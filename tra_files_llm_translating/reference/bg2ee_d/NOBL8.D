// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : NOBL8.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~NOBL8~
//////////////////////////////////////////////////
// WARNING: this file contains non-trivial WEIGHTs
//////////////////////////////////////////////////

IF WEIGHT #0 ~NumTimesTalkedTo(0)
~ THEN BEGIN 0 // from:
  SAY #7984 /* ~Gloves of Missile Snaring~ */
  IF ~ReactionGT(LastTalkedToBy(),HOSTILE_UPPER)
~ THEN REPLY #7990 /* ~Necklace of Form Stability~ */ GOTO 1
  IF ~ReactionLT(LastTalkedToBy(),NEUTRAL_LOWER)
~ THEN REPLY #7991 /* ~This deed gives the holder ownership of the playhouse found beneath the Five Flagons.~ */ GOTO 2
  IF ~~ THEN REPLY #7992 /* ~Amulet of Spell Warding~ */ GOTO 3
  IF ~~ THEN REPLY #7993 /* ~Being a servant of nature, you will recognize the danger. The balance of this area is in disarray, and once it falls, there will be hardship for all.~ */ GOTO 4
END

IF ~~ THEN BEGIN 1 // from: 0.0
  SAY #7985 /* ~Gloves of Pickpocketing~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 2 // from: 0.1
  SAY #7986 /* ~Gloves of Healing~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 3 // from: 0.2
  SAY #7987 /* ~Amulet of 5% Magic Resistance~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 4 // from: 0.3
  SAY #7988 /* ~Kaligun's Amulet of Magic Resistance~ */
  IF ~~ THEN EXIT
END

IF WEIGHT #2 /* Triggers after states #: 6 even though they appear after this state */
~True()
~ THEN BEGIN 5 // from:
  SAY #7989 /* ~Periapt of Life Protection~ */
  IF ~~ THEN EXIT
END

IF WEIGHT #1 ~StateCheck(Myself,STATE_CHARMED)
~ THEN BEGIN 6 // from:
  SAY #7994 /* ~Meet with Tolgerias the Cowled Wizard

A man by the name of Madeen has told me of a Cowled Wizard who wishes to hire someone to perform a service for him. The wizard's name is Tolgerias, and he can be found in the main government building in the Government District.~ */
  IF ~~ THEN DO ~GiveItem("RING17",LastTalkedToBy())
~ EXIT
END
