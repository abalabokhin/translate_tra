// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : LLINDE.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~LLINDE~

IF ~false()~ THEN BEGIN 0 // from:
  SAY #14999 /* ~Something has apparently happened at that circus that came to the city. I hope they take it all away. I despise such garish colors!~ */
  IF ~~ THEN DO ~~ EXIT
END

IF ~false()~ THEN BEGIN 1 // from:
  SAY #15002 /* ~You seem like lower-class adventurers bandying about the countryside... Seek out the Copper Coronet in the slums. That's the perfect place for you.~ */
  IF ~~ THEN DO ~~ EXIT
END

IF ~false()~ THEN BEGIN 2 // from:
  SAY #15003 /* ~I don't know why they allow those Cowled Wizards to remain in the city. It seems to me they should be arrested along with anyone else who uses magic!~ */
  IF ~~ THEN DO ~~ JOURNAL #15731 /* ~Helping Tiris in Trademeet

I spoke to Tiris and found out something startling... Rejiek, the murderer from the Bridge District in Athkatla whom I drove off, is now in Trademeet and apparently working with a strange, skinless creature. Tiris and his girlfriend, Raissa, were kidnapped and brought to the woods by the southwest gate, where Tiris was just barely able to escape. He begs that I find Raissa, and suggests that I look in the woods for any clues. ~ */ EXIT
END

IF ~false()~ THEN BEGIN 3 // from:
  SAY #15004 /* ~Such wonderful weather, hasn't it been? I rather think I may go on a fox hunt soon. Nothing more delightful than a fox hunt!~ */
  IF ~~ THEN DO ~~ EXIT
END

IF ~false()~ THEN BEGIN 4 // from:
  SAY #15005 /* ~Well, what cheek! Mother always said the lower class should keep to themselves!~ */
  IF ~~ THEN DO ~~ EXIT
END

IF ~false()~ THEN BEGIN 5 // from:
  SAY #15006 /* ~Excuse me while your commoner scent causes me to sicken.~ */
  IF ~~ THEN DO ~~ EXIT
END

IF ~false()~ THEN BEGIN 6 // from:
  SAY #15007 /* ~Corneil~ */
  IF ~~ THEN DO ~~ EXIT
END

IF ~false()~ THEN BEGIN 7 // from:
  SAY #15008 /* ~Why, hello there. My, that's quite the rugged friend you have there. I could always use a new, um, gardener, mmmm?~ */
  IF ~~ THEN DO ~~ EXIT
END

IF ~false()~ THEN BEGIN 8 // from:
  SAY #15009 /* ~~ */
  IF ~~ THEN DO ~~ EXIT
END
