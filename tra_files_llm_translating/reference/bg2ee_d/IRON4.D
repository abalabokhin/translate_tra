// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : IRON4.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~IRON4~

IF ~NumTimesTalkedTo(0)
~ THEN BEGIN 0 // from:
  SAY #3895 /* ~Fireball-Lightning Bolt~ */
  IF ~~ THEN DO ~Enemy()
~ EXIT
END

IF ~StateCheck(Myself,STATE_CHARMED)
~ THEN BEGIN 1 // from:
  SAY #6266 /* ~If what you say is true, then we have done a terrible thing. Illusion or not, innocents have died and we are responsible. What do we do now?~ */
  IF ~~ THEN JOURNAL #7034 /* ~Mazzy has challenged Gorf the Squisher

I have convinced Bunkin, Gorf's "girlfriend," to put Festule's potion into his drink, leading her to think that it will make him nicer. This should make him less of a threat to Mazzy.~ */ EXIT
END

IF ~~ THEN BEGIN 2 // from:
  SAY #9217 /* ~Bite yer tongue! This is my best and most potent recipe, I'll have you know. Aunt Kadie herself helped me mix this batch up, and I'll not have you disparaging her good name.~ */
  IF ~~ THEN EXIT
END
