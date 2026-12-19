// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : PANGWA.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~PANGWA~

IF ~True()
~ THEN BEGIN 0 // from:
  SAY #20052 /* ~Ah, a sad state to lack interest in something so wonderful. I think that Kylie can see within you, however, an eye for more adventurous things, yes?~ */
  IF ~~ THEN REPLY #20053 /* ~You wear the scars of battle with pride, Anomen, like one who truly believes his cause.~ [JAHEIR54] */ GOTO 1
  IF ~~ THEN REPLY #20054 /* ~My Uncle Furnbottom once had an eye for adventure. Finest-looking gnome you ever saw in his shiny golden armor as he raised his sword on high!~ */ GOTO 2
END

IF ~~ THEN BEGIN 1 // from: 0.0
  SAY #20055 /* ~I see respect in the blurry eyes of the drunkards. I accept.~ */
  IF ~~ THEN DO ~Enemy()
~ JOURNAL #10004 /* ~Running the Five Flagons playhouse

Meck has come to fetch me already, saying that there is something going on at the playhouse which requires my attention.~ */ EXIT
END

IF ~~ THEN BEGIN 2 // from: 0.1
  SAY #20056 /* ~A wonderful memory... until he attracted a griffon with all that shiny armor. The griffon would have enjoyed a plate of turnips more than stringy old Uncle Furnbottom.~ */
  IF ~~ THEN REPLY #20057 /* ~I must. It is what pushes me forward. Doubt is the enemy.~ [ANOMEN62] */ GOTO 3
  IF ~~ THEN REPLY #20058 /* ~You do not know what happened! I must leave now before my anger rises any more.~ */ GOTO 4
END

IF ~~ THEN BEGIN 3 // from: 2.0
  SAY #20075 /* ~Tortured One~ */
  IF ~~ THEN DO ~EscapeArea()
~ JOURNAL #10005 /* ~Running the Five Flagons playhouse

The play was an absolute success! I did well enough, considering I had little notice to play the lead, and the rest of the troupe lived up to their promise and made the whole thing a smash! Curse be damned, the play will continue on to make this playhouse well-established in Athkatla. There is a bright future ahead for it!~ */ EXIT
END

IF ~~ THEN BEGIN 4 // from: 2.1
  SAY #20085 /* ~Aye, you can mock me whilst we are in the very heart of your domain, druid, but do not push me very far. Even here, I am more than capable of ending your life.~ [EDWIN72] */
  IF ~~ THEN DO ~EscapeArea()
~ JOURNAL #10005 /* ~Running the Five Flagons playhouse

The play was an absolute success! I did well enough, considering I had little notice to play the lead, and the rest of the troupe lived up to their promise and made the whole thing a smash! Curse be damned, the play will continue on to make this playhouse well-established in Athkatla. There is a bright future ahead for it!~ */ EXIT
END
