// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : OHNREDW.DLG
// source   : data/Neera.bif
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~OHNREDW~

IF ~  NumberOfTimesTalkedTo(0)
Global("OHN_TELANA_PLOT","GLOBAL",4)
~ THEN BEGIN 0 // from:
  SAY #88171 /* ~There he is—with the troublesome half-elf, as promised. Get them!~ */
  IF ~  PartyHasItem("OHNAMUL1")
~ THEN REPLY #88172 /* ~Daxus! Listen to me! Take this talisman—grip it tightly, and it'll teleport you to the camp. Get out of here!~ */ EXTERN ~OHNDAXUS~ 16
  IF ~~ THEN REPLY #88173 /* ~Daxus! Stay out of the way—we'll take care of the Thayans, then get you to safety.~ */ EXTERN ~OHNDAXUS~ 17
END

IF ~~ THEN BEGIN 1 // from:
  SAY #88178 /* ~The blue elf escaped. Hurry! Get the others!~ */
  IF ~~ THEN DO ~AddJournalEntry(94502,QUEST)
AddXPObject(Player1,4000)
AddXPObject(Player2,4000)
AddXPObject(Player3,4000)
AddXPObject(Player4,4000)
AddXPObject(Player5,4000)
AddXPObject(Player6,4000)
Enemy()
~ EXIT
END

IF ~~ THEN BEGIN 2 // from:
  SAY #88179 /* ~What are you waiting for? Attack!~ */
  IF ~~ THEN DO ~Enemy()
~ EXIT
END
