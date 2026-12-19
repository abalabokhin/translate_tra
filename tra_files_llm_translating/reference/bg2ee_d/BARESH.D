// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : BARESH.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~BARESH~

IF ~NumTimesTalkedTo(0)~ THEN BEGIN 0 // from:
  SAY #23413 /* ~Who is the Great Feeder? What are you talking about?~ */
  IF ~~ THEN REPLY #23414 /* ~I... I am the mayor of thisss town. Theshal isss my name. We havesss built it, and we triesss to be good... triesss to be ssscivilized...~ */ GOTO 1
  IF ~~ THEN REPLY #23415 /* ~You... try to be civilized? But you feed on corpses!~ */ GOTO 2
  IF ~~ THEN REPLY #23416 /* ~I... see. Well, could you tell me where the passage to the beholder's lair above is, then?~ */ GOTO 3
END

IF ~~ THEN BEGIN 1 // from: 0.0 3.2 4.2
  SAY #23417 /* ~Civilized? A bunch of ghouls? I think I'm going to kill you all now and end your little delusion!~ */
  IF ~~ THEN REPLY #23418 /* ~We isss fed from the hole... they throwsss the meat to usss. We mussst eat! But we triesss not to eatsss the living! I triesss to teach the ghoulsss to be good, to have town likesss the living!~ */ GOTO 2
  IF ~~ THEN REPLY #23419 /* ~You consider this to be a civilized town? Who are you?~ */ GOTO 4
END

IF ~~ THEN BEGIN 2 // from: 0.1 1.0
  SAY #23420 /* ~I regret that our pairing could not have been more fruitful, but I must express great distaste for the way this group is led. I take my leave, and I doubt we shall meet again.~ [YOSHIM64] */
  IF ~~ THEN REPLY #23421 /* ~And death will come on wings of song,
a song of long and winding guile,
and in the end your end I wend,
and in the end, a harp will smile!~ */ GOTO 4
  IF ~~ THEN REPLY #23422 /* ~I do not wish to end our pairing before our tasks are done, but perhaps a rest is in order. Are you sure you want to go separate paths?~ [YOSHIM65] */ GOTO 5
  IF ~PartyHasItem("book87")~ THEN REPLY #23423 /* ~And now you too will fall to the Harpers! You are as irredeemable as this Zhentish desecrator! May your bones lay restless as his constructs did!~ */ GOTO 6
END

IF ~~ THEN BEGIN 3 // from: 0.2
  SAY #23425 /* ~The... the Great Feeder isss beyond the bridge, he isss... we goesss there to ssserve him and cleansss him...~ */
  IF ~~ THEN REPLY #23426 /* ~...the... sssmell... it isss too much! I cannot ssstand it any moresss! HsssSSS!~ */ GOTO 5
  IF ~~ THEN REPLY #23427 /* ~HsssSSS! Feed! We mussst FEED!~ */ GOTO 7
  IF ~~ THEN REPLY #23428 /* ~I... I don't think this group is doing as much good as it could, and I doubt I would rejoin if asked. I... I don't think I'll be seeing you again.~ [NALIA98] */ GOTO 1
END

IF ~~ THEN BEGIN 4 // from: 1.1 2.0 7.1
  SAY #23429 /* ~It's a cold an' dreary day when the Thumb can't extend a bit o' hospitality to his guests! Come, enter and be welcome at the Sea's Bounty. An' don't be mindin' the hook here... it be a little present from me seafarin' days.~ [THUMB01] */
  IF ~~ THEN REPLY #23430 /* ~Shall we continue on? Or has this ended our travels?~ [NALIA99] */ GOTO 5
  IF ~~ THEN REPLY #23431 /* ~I take it your name is Thumb?~ */ GOTO 7
  IF ~~ THEN REPLY #23432 /* ~Our time together has been vile! When next we meet, it will not be under the guise of friendship!~ [ANOMENC6] */ GOTO 1
END

IF ~~ THEN BEGIN 5 // from: 2.1 3.0 4.0 6.0 7.0
  SAY #23433 /* ~What manner of place is this?~ */
  IF ~~ THEN DO ~SetGlobal("Baresh","GLOBAL",1)
MoveToObject("DOOR1004")
OpenDoor("DOOR1004")
DestroySelf()
~ EXIT
END

IF ~~ THEN BEGIN 6 // from: 2.2
  SAY #23434 /* ~I will go as you bid, but we have done well together and I should like to rejoin when you have changed your mind. I will await you at the Copper Coronet.~ */
  IF ~~ THEN REPLY #23435 /* ~I'd like a drink.~ */ GOTO 5
  IF ~~ THEN REPLY #23436 /* ~I've got to be going now.~ */ GOTO 7
END

IF ~~ THEN BEGIN 7 // from: 3.1 4.1 6.1
  SAY #23437 /* ~Shall we reform as a group? I would enjoy your company on the road once more.~ [ANOMENC4] */
  IF ~~ THEN REPLY #23438 /* ~Let me guess... you were a pirate captain once?~ */ GOTO 5
  IF ~~ THEN REPLY #23439 /* ~Yes, Anomen, you complement the group nicely.~ */ GOTO 4
END
