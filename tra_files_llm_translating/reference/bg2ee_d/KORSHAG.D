// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : KORSHAG.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~KORSHAG~

IF ~~ THEN BEGIN 0 // from:
  SAY #2571 /* ~Speak of the undersized broadarse and what should waddle in? I was just remarkin' ta Crazyface and Scrooloose that shame it all no dwarf tossin' till next moonsday. Shame it is.~ */
  IF ~~ THEN EXTERN ~KORGANJ~ 9
END

IF ~~ THEN BEGIN 1 // from:
  SAY #2572 /* ~Yer likes frighten me not, midget. Bugger off. I've some high life to live with me and the boys!~ */
  IF ~~ THEN EXTERN ~KORGANJ~ 10
END

IF ~~ THEN BEGIN 2 // from: 4.0
  SAY #2573 /* ~No reason. None. Seems he were slighted or some other, and up and kills Stitch, Hogbelly, and Cutter. Allow? Rich coming outta you, runt.~ */
  IF ~~ THEN EXTERN ~KORGANJ~ 11
END

IF ~~ THEN BEGIN 3 // from:
  SAY #2574 /* ~This time, speck, ye're knee-deep in it.~ */
  IF ~~ THEN EXTERN ~KORGANJ~ 12
END

IF ~~ THEN BEGIN 4 // from:
  SAY #2438 /* ~Allow? Perhaps yer new gang of bowelhives would like t' know that rockrunt here took it upon himself, whiles we were out and about, ta up and dirtnap three of the crew. ~ */
  IF ~~ THEN GOTO 2
END

IF ~Global("KorganTomb","GLOBAL",1)
!See("Korgan")~ THEN BEGIN 5 // from:
  SAY #30552 /* ~Who be you? We've been served and serviced fine and fine already. No splitting the tip or you get all the less.~ */
  IF ~~ THEN REPLY #30563 /* ~Nothing. Sorry for bothering you.~ */ GOTO 6
  IF ~~ THEN REPLY #30564 /* ~What are you doing on the roof of the Copper Coronet?~ */ GOTO 7
  IF ~Global("TalkedAboutShagbag","GLOBAL",1)~ THEN REPLY #30565 /* ~We have a mutual friend, you and I. Does the name Pimlico mean anything?~ */ GOTO 8
  IF ~Global("TalkedAboutShagbag","GLOBAL",1)~ THEN REPLY #30584 /* ~You didn't used to travel with a dwarf named Korgan, did you?~ */ GOTO 9
END

IF ~~ THEN BEGIN 6 // from: 5.0 7.0
  SAY #30585 /* ~Right you should be. Get on and off. We've gold to be spending.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 7 // from: 5.1
  SAY #30586 /* ~Drinking hard and laying easy. A fine place it is to watch the sun through a bag o' coins. We'll take to foot in but a day, so's you should sod off until then. This seat's taken for a fortnight.~ */
  IF ~~ THEN REPLY #30587 /* ~Then I'll leave you be. Sorry for bothering you.~ */ GOTO 6
  IF ~Global("TalkedAboutShagbag","GLOBAL",1)~ THEN REPLY #30588 /* ~We may know some of the same people. Does Pimlico ring a bell?~ */ GOTO 8
  IF ~Global("TalkedAboutShagbag","GLOBAL",1)~ THEN REPLY #30589 /* ~I don't suppose you remember a dwarf named Korgan, do you?~ */ GOTO 9
END

IF ~~ THEN BEGIN 8 // from: 5.2 7.1
  SAY #30590 /* ~Don't speak ill or well of the dead 'round here, fool. What do you know of that name? Hmm? Seen something you shouldn't have?~ */
  IF ~~ THEN REPLY #30591 /* ~Didn't mean to disturb you. I'll go.~ */ GOTO 10
  IF ~~ THEN REPLY #30592 /* ~I've seen what I needed to. You have stolen and murdered. I want a share.~ */ GOTO 12
  IF ~~ THEN REPLY #30593 /* ~The eyes of justice are unblinking. You are murderers and will pay for it.~ */ GOTO 13
END

IF ~~ THEN BEGIN 9 // from: 5.3 7.2
  SAY #30594 /* ~You know that shrimpkin? Come to take some pokes at the better men in the little bugger's name? What do you want, exactly?~ */
  IF ~~ THEN REPLY #30595 /* ~Nothing. I'll just be on my way.~ */ GOTO 10
  IF ~~ THEN REPLY #30596 /* ~A piece of what was stolen from him. I want a share.~ */ GOTO 12
  IF ~~ THEN REPLY #30597 /* ~To right the wrong you have done!~ */ GOTO 13
END

IF ~~ THEN BEGIN 10 // from: 8.0 9.0
  SAY #30598 /* ~I don't think I'll be letting you leave so easy. You've a pretty picture of what we've been up to if you know that name. I think it's time for you to depart the coil, as it were.~ */
  IF ~~ THEN EXTERN ~KORCRAZY~ 0
END

IF ~~ THEN BEGIN 11 // from:
  SAY #30600 /* ~Yes, you idiot. Killin'.~ */
  IF ~~ THEN DO ~ActionOverride("korcrazy",Enemy())
ActionOverride("korscroo",Enemy())
ActionOverride("korgoo01",Enemy())
ActionOverride("korgoo02",Enemy())
Enemy()
~ EXIT
END

IF ~~ THEN BEGIN 12 // from: 8.1 9.1
  SAY #30601 /* ~No, no, I dinnae think such a thing will happen. You'll be a days dead before you get a coin for your threat. I ain't one to bargain.~ */
  IF ~~ THEN EXTERN ~KORCRAZY~ 0
END

IF ~~ THEN BEGIN 13 // from: 8.2 9.2
  SAY #30602 /* ~Then set your fury on the ground, and we'll see if it stands up. I doubt it muchly.~ */
  IF ~~ THEN EXTERN ~KORCRAZY~ 0
END
