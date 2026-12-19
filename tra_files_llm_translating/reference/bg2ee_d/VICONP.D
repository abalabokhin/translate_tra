// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : VICONP.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~VICONP~

IF ~False()~ THEN BEGIN 0 // from:
  SAY #15863 /* ~From the iron ingots, the coals, and the anvil, Arnolinus might be saying this here be an armory. But Arnolinus could be wrong, since he nae be as smart as ye.~ */
  IF ~~ THEN DO ~~ EXIT
END

IF ~False()~ THEN BEGIN 1 // from:
  SAY #15864 /* ~What kind of name is Arnolinus?~ */
  IF ~~ THEN DO ~~ EXIT
END

IF ~True()
~ THEN BEGIN 2 // from:
  SAY #15865 /* ~Ar, why ye nae be saying so when ye first coming?! Everyone always being wasting Arnolinus's time!~ */
  IF ~~ THEN REPLY #15866 /* ~Arnolinus be a fine dwarven name. If ye being taking issue with that, mayhap ye nae be buying me armor. Arnolinus nae being needing to sell it to ye.~ */ DO ~~ GOTO 4
  IF ~~ THEN REPLY #15867 /* ~Very cute. Show me what armor you have available, then.~ */ DO ~~ GOTO 3
END

IF ~~ THEN BEGIN 3 // from: 2.1
  SAY #15868 /* ~Well, that's true. I can't say I've ever seen a more ignorant dwarf. You may as well show me what you have in stock.~ */
  IF ~~ THEN DO ~JoinParty()
~ EXIT
END

IF ~~ THEN BEGIN 4 // from: 2.0
  SAY #15869 /* ~I see. Well, I'm not interested in anything.~ */
  IF ~~ THEN DO ~~ EXIT
END

IF ~StateCheck(Myself,STATE_CHARMED)
~ THEN BEGIN 5 // from:
  SAY #16644 /* ~And what if I want to speak to you? Am I not supposed to get whatever I wish here?~ */
  IF ~~ THEN DO ~~ EXIT
END
