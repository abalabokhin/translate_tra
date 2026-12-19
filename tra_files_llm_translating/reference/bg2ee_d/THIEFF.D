// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : THIEFF.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~THIEFF~

IF ~RandomNum(3,1)
~ THEN BEGIN 0 // from:
  SAY #14196 /* ~Bah, simply seeding the land with fish or manure will revitalize any farm. It is sustainable.~ */
  IF ~~ THEN DO ~~ EXIT
END

IF ~RandomNum(3,2)
~ THEN BEGIN 1 // from:
  SAY #14392 /* ~The weather has been so hot lately, I just can't do anything with my hair.~ */
  IF ~~ THEN DO ~~ EXIT
END

IF ~false()~ THEN BEGIN 2 // from:
  SAY #14393 /* ~I don't know why they even let those Cowled Wizards stay in Athkatla. They frighten me so!~ */
  IF ~~ THEN DO ~~ EXIT
END

IF ~false()~ THEN BEGIN 3 // from:
  SAY #14394 /* ~My husband's shop has been robbed four times now. I'm so worried that it's going to close down!~ */
  IF ~~ THEN DO ~~ EXIT
END

IF ~RandomNum(3,3)
~ THEN BEGIN 4 // from:
  SAY #14631 /* ~Different, yes, but not undesirable. There are those that fear change and change alone, whether they comprehend what might result or not. ~ */
  IF ~~ THEN DO ~~ EXIT
END
