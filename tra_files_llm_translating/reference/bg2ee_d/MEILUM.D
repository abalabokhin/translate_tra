// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : MEILUM.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~MEILUM~

IF ~True()
~ THEN BEGIN 0 // from:
  SAY #18463 /* ~ 'Tis a role I am glad to play!~ [HAERDA32] */
  IF ~~ THEN REPLY #18467 /* ~Only if you're sure...~ [HAERDA35] */ GOTO 2
  IF ~~ THEN REPLY #18468 /* ~Wouldn't you rather a tune? A sonnet? Some grand melody? ...Fine, have it your way, my raven.~ [HAERDA36] */ GOTO 3
  IF ~~ THEN REPLY #18471 /* ~No damage? Interesting...~ [HAERDA39] */ GOTO 1
END

IF ~~ THEN BEGIN 1 // from: 0.2 2.1
  SAY #18473 /* ~What was once yours is now mine alone.~ [HAERDA41] */
  IF ~~ THEN REPLY #18476 /* ~~ */ GOTO 4
  IF ~~ THEN REPLY #18477 /* ~Discretion! Not valor! Discretion! Discretion!~ [JANJAN02] */ GOTO 5
END

IF ~~ THEN BEGIN 2 // from: 0.0
  SAY #18478 /* ~I haven't been this pleased with a group of folks since the Cormyrians sent the price of turnips through the roof during the Onion Famine.~ [JANJAN03] */
  IF ~~ THEN REPLY #18479 /* ~Hmph. Being around this group too long is sort of like having the... Calimshite itch, isn't it? Except for the uncomfortable burning sensation. And the rash! But still...~ [JANJAN04] */ GOTO 3
  IF ~~ THEN REPLY #18480 /* ~I don't think I like your attitude much. You have all the makings of a nasty griffon... which reminds me, you need a bath.~ [JANJAN05] */ GOTO 1
END

IF ~~ THEN BEGIN 3 // from: 0.1 2.0
  SAY #18481 /* ~That's it! Time to move on, places to go and all that. The way you're going, you're just going to end up like Golodon the Unmanned! And I didn't want to see that the first time.~ [JANJAN06] */
  IF ~~ THEN REPLY #18482 /* ~Well now, this is a fine turn of events. I haven't led a party since... well, since Uncle Scratchy turned sick with the pox and put me in charge. He just didn't trust the dwarf, you see. Hmm... hopefully, this time works out better than the last...~ [JANJAN07] */ GOTO 4
  IF ~~ THEN REPLY #18483 /* ~*yawn* It's long past time for turnip tea. A little rest will shake the stew from our eyes and ache from our legs. ~ [JANJAN08] */ GOTO 6
END

IF ~~ THEN BEGIN 4 // from: 1.0 3.0
  SAY #18484 /* ~Ho hum, ho hum! Oh, look, did the grass just grow another half-inch? Wonders!~ [JANJAN09] */
  IF ~~ THEN DO ~Enemy()
~ EXIT
END

IF ~~ THEN BEGIN 5 // from: 1.1
  SAY #18485 /* ~Beware, your knees are mine!~ [JANJAN10] */
  IF ~~ THEN DO ~EscapeArea()
~ EXIT
END

IF ~~ THEN BEGIN 6 // from: 3.1
  SAY #18486 /* ~Prepare to meet your DOOOOM! Heh...~ [JANJAN11] */
  IF ~~ THEN DO ~EscapeArea()
~ EXIT
END
