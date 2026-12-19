// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : R101.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~R101~

IF ~~ THEN BEGIN 0 // from:
  SAY #1227 /* ~Oh, quit your crying. There does not appear to be any harm done.~ */
  IF ~~ THEN REPLY #1228 /* ~No, I... I'm fine. I just felt a little strange for a moment. That... that fat excuse for a slaver, he's cursed me! Damn him!~ */ EXIT
  IF ~~ THEN REPLY #1229 /* ~What can be done? We could track him down and demand he remove it.~ */ EXIT
  IF ~~ THEN REPLY #1230 /* ~Well, I am sorry to hear that. I guess you'll be leaving the group then. ~ */ EXIT
END

IF ~~ THEN BEGIN 1 // from:
  SAY #1231 /* ~This is a simple matter. We merely walk to a temple and have it removed. ~ */
  IF ~~ THEN REPLY #1233 /* ~What can be done? We could track him down and demand he remove it.~ */ EXIT
  IF ~~ THEN REPLY #1234 /* ~Well, I am sorry to hear that. I guess you'll be leaving the group then. ~ */ EXIT
  IF ~~ THEN REPLY #1235 /* ~This is a simple matter. We merely walk to a temple and have it removed. ~ */ EXIT
END

IF ~~ THEN BEGIN 2 // from:
  SAY #1232 /* ~Try not to shout, please? My head is unsettled at the moment. There... it clears somewhat, but undoubtedly there will be more. That fat old slaver cursed me!~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 3 // from:
  SAY #1656 /* ~I'm... I'm fine, Bernard. I just need...~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 4 // from:
  SAY #1657 /* ~The hell you are! These louts you traveling with running you ragged? I'll have them fishing for shark in the bay with no net if they...~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 5 // from:
  SAY #1658 /* ~Bernard, I'm FINE. I just need... need some information. I need to find Belgrade.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 6 // from:
  SAY #1659 /* ~Oh, I'm sorry, Jaheira, but he's not around anymore. I ain't had the pleasure of his company in nigh unto...~ */
  IF ~~ THEN EXIT
END
