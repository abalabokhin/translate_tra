// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : PROST5.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~PROST5~

IF ~ReactionLT(LastTalkedToBy,FRIENDLY_LOWER)
~ THEN BEGIN 0 // from:
  SAY #8279 /* ~Fire Shield Blue~ */
  IF ~~ THEN EXIT
END

IF ~ReactionGT(LastTalkedToBy,NEUTRAL_UPPER)
Gender(LastTalkedToBy,MALE)
~ THEN BEGIN 1 // from:
  SAY #8280 /* ~Protection From Normal Weapons~ */
  IF ~~ THEN EXIT
END

IF ~ReactionGT(LastTalkedToBy,NEUTRAL_UPPER)
Gender(LastTalkedToBy,FEMALE)
~ THEN BEGIN 2 // from:
  SAY #8281 /* ~We have church orders to search these depths for the fate of their missing followers.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 3 // from:
  SAY #8282 /* ~Protection From Magical Weapons~ */
  IF ~~ THEN EXIT
END

IF ~StateCheck(Myself,STATE_CHARMED)
~ THEN BEGIN 4 // from:
  SAY #8283 /* ~~ */
  IF ~~ THEN JOURNAL #8302 /* ~Allies recruited for the struggle against Bodhi

I asked the temple of Helm to help fight Bodhi, but they said they couldn't. They suggested that I ask the Most Noble Order of the Radiant Heart if I haven't already.~ */ EXIT
END

IF ~~ THEN BEGIN 5 // from:
  SAY #9101 /* ~SHUT UP!~ */
  IF ~~ THEN EXIT
END
