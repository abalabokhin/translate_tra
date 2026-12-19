// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : ENNA.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~ENNA~

IF ~false()~ THEN BEGIN 0 // from:
  SAY #14220 /* ~But neither is it to be taken for granted as something that is there with no effort. A garden is lovely, but it taints the perception of the onlooker.~ */
  IF ~~ THEN REPLY #14360 /* ~Now out ye go. Out, out now.~ */ GOTO 7
  IF ~~ THEN REPLY #14361 /* ~Can you tell me anything about the stores nearby?~ */ DO ~~ EXIT
END

IF ~false()~ THEN BEGIN 1 // from:
  SAY #14223 /* ~That man looks kinda funny. He smells funny, too.~ */
  IF ~~ THEN REPLY #14224 /* ~Fire Seed~ */ DO ~~ GOTO 2
  IF ~~ THEN REPLY #14225 /* ~Created by the Fire Seeds spell. When thrown at opponents, they explode into small fireballs that do 2d8 points of damage to everyone within a 7-ft. radius.

STATISTICS:

Damage: 2d8 (Save vs. Spell for half)

Weight: 0~ */ DO ~~ GOTO 3
  IF ~~ THEN REPLY #14226 /* ~Young one, I could tell you many a tale that you would find much more humorous than I. Perhaps another time.~ */ DO ~~ GOTO 4
END

IF ~~ THEN BEGIN 2 // from: 1.0
  SAY #14227 /* ~Eeek! The hairy lady's scaring me!~ */
  IF ~~ THEN DO ~~ EXIT
END

IF ~~ THEN BEGIN 3 // from: 1.1
  SAY #14228 /* ~Might I have a word with you? Away from the ears of others.~ [CERND84] */
  IF ~~ THEN DO ~~ EXIT
END

IF ~~ THEN BEGIN 4 // from: 1.2
  SAY #14229 /* ~One not as patient as I might see that you grow no taller either.~ */
  IF ~~ THEN DO ~~ EXIT
END

IF ~false()~ THEN BEGIN 5 // from:
  SAY #14230 /* ~You are too far away to catch a glimpse of the tube's contents.~ */
  IF ~~ THEN DO ~~ EXIT
END

IF ~false()~ THEN BEGIN 6 // from:
  SAY #14231 /* ~Ye sure are an ugly dwarf. Ye stink, too. Don' dwarves take their baths?~ */
  IF ~~ THEN DO ~~ EXIT
END

IF ~~ THEN BEGIN 7 // from: 0.0
  SAY #14376 /* ~I was just about to help myself to your belongings, madame. Please step aside.~ */
  IF ~~ THEN DO ~~ EXIT
END
