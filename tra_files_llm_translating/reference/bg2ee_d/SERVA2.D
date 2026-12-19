// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : SERVA2.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~SERVA2~

IF ~NumTimesTalkedTo(0)
~ THEN BEGIN 0 // from:
  SAY #7420 /* ~And if I say that the great stag casts aside its wondrous mantle as the long winter approaches, should it be my concern if you draw any comparisons to your...~ */
  IF ~ReactionGT(LastTalkedToBy,HOSTILE_UPPER)
~ THEN REPLY #7431 /* ~The Sleeper +2~ */ GOTO 1
  IF ~ReactionLT(LastTalkedToBy,NEUTRAL_LOWER)
~ THEN REPLY #7432 /* ~How about forget it? No questions and don't let the door hit you in the ass on the way out.~ */ GOTO 2
  IF ~ReactionLT(LastTalkedToBy,FRIENDLY_LOWER)
~ THEN REPLY #7433 /* ~All right then, what are these questions that can't wait until later?~ */ GOTO 3
  IF ~ReactionGT(LastTalkedToBy,NEUTRAL_UPPER)
~ THEN REPLY #7434 /* ~I know, I know. Fine. None of you are afraid to die... you just don't want to be there when it happens. I'll make this quick then.~ */ GOTO 4
  IF ~ReactionLT(LastTalkedToBy,FRIENDLY_LOWER)
~ THEN REPLY #7435 /* ~We are interested in the whereabouts of Edwin, a long-winded bag of gas. Homeland magics indicate this area to be a likely place for the vulture to roost.~ */ GOTO 5
  IF ~ReactionGT(LastTalkedToBy,NEUTRAL_UPPER)
~ THEN REPLY #7436 /* ~(I wonder what his nature would say about the cleansing power of fire. I wonder.)~ */ GOTO 6
  IF ~ReactionGT(LastTalkedToBy,HOSTILE_UPPER)
~ THEN REPLY #7437 /* ~Wyvern's Tail +2~ */ GOTO 7
  IF ~ReactionLT(LastTalkedToBy,NEUTRAL_LOWER)
~ THEN REPLY #7438 /* ~Why exactly are you seeking Edwin?~ */ GOTO 8
END

IF ~~ THEN BEGIN 1 // from: 0.0
  SAY #7421 /* ~Aye, north of the battlefield as he had said. You make the correct choice, <CHARNAME>.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 2 // from: 0.1
  SAY #7422 /* ~Skullcrusher +3~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 3 // from: 0.2
  SAY #7423 /* ~Do what you will, though I warn you, I shall not stand for this foolishness forever.~ */
  IF ~~ THEN DO ~EscapeArea()
~ EXIT
END

IF ~~ THEN BEGIN 4 // from: 0.3
  SAY #7424 /* ~Yes, yes, yes, now will you please cease your prattle?!~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 5 // from: 0.4
  SAY #7425 /* ~Hold up, wayfarers. I've a few queries for this lowly group of middling pilgrims.~ */
  IF ~~ THEN DO ~EscapeArea()
~ EXIT
END

IF ~~ THEN BEGIN 6 // from: 0.5
  SAY #7426 /* ~Morning Star +2~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 7 // from: 0.6
  SAY #7427 /* ~Poor Edwin. When nature casts aside an appendage, she is confident it will return in the proper season. My heart weeps for your insecurities. Weep, weep.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 8 // from: 0.7
  SAY #7428 /* ~Sorry, we have no time to speak with you at the moment.~ */
  IF ~~ THEN REPLY #7439 /* ~Sorry, I have no idea who this Edwin is, or where he might be.~ */ GOTO 9
  IF ~~ THEN REPLY #7440 /* ~See that woman over there? That's your man, though he is now a she through the effects of a curse. ~ */ GOTO 9
  IF ~~ THEN REPLY #7441 /* ~Longbow +2~ */ GOTO 9
  IF ~~ THEN REPLY #7442 /* ~There is a king's ransom for the kind soul who would be so obliging as to turn the impotent imposter over to the proper judicial authority.~ */ GOTO 10
  IF ~~ THEN REPLY #7443 /* ~As it happens, his prowess as a spellcaster consists of parlor tricks and balls under coconut shells. Did I mention the fantastic reward as well?~ */ GOTO 9
END

IF ~~ THEN BEGIN 9 // from: 8.0 8.1 8.2 8.4
  SAY #7429 /* ~What is it that you wish to know?~ */
  IF ~~ THEN DO ~EscapeArea()
~ EXIT
END

IF ~~ THEN BEGIN 10 // from: 8.3
  SAY #7430 /* ~I've traveled an arduous distance. A Red Wizard of Thay needn't explain himself. If my inquiries are ignored, I will interrogate you in a painful fashion.~ */
  IF ~~ THEN EXIT
END

IF ~StateCheck(Myself,STATE_CHARMED)
~ THEN BEGIN 11 // from:
  SAY #7444 /* ~Elven Court Bow +3~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 12 // from:
  SAY #9087 /* ~Jan, I find you to be quite the enigma. This adventure has yielded us a crop of useful magical items, and yet you turn your considerable powers to the never-ending quest to create the perfect turnip peeler.~ [MAZZY57] */
  IF ~~ THEN EXIT
END
