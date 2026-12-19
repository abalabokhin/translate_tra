// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : OHHAYESH.DLG
// source   : data/Hexxat.bif
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~OHHAYESH~

IF ~  NumberOfTimesTalkedTo(0)
~ THEN BEGIN 0 // from:
  SAY #83945 /* ~Who has come to the Tomb of the Unproved?~ [OH83945] */
  IF ~~ THEN EXTERN ~OHHMIRRI~ 0
END

IF ~~ THEN BEGIN 1 // from:
  SAY #83977 /* ~Our punishment is just.~ [OH83977] */
  IF ~~ THEN EXTERN ~OHHMIRRI~ 4
END

IF ~~ THEN BEGIN 2 // from:
  SAY #84011 /* ~We stand guard over the bones of the prophet and those he never had a chance to save.~ [OH84011] */
  IF ~~ THEN REPLY #84012 /* ~You stand guard, huh? So you're probably going to try and stop us from getting the Shroud of the Unproved, then...~ */ GOTO 6
  IF ~~ THEN REPLY #84013 /* ~That's a little extreme, don't you think? Only one of you helped murder Badiat. Why cast all four of you down?~ */ EXTERN ~OHHMIRRI~ 8
  IF ~~ THEN REPLY #84014 /* ~Rejoice, spirits. The days of your servitude are at an end.~ */ EXTERN ~OHHMIRRI~ 2
END

IF ~~ THEN BEGIN 3 // from:
  SAY #84016 /* ~It was the treachery of one that killed the prophet, but the failure belongs to us all. We should have saved him.~ [OH84016] */
  IF ~~ THEN EXTERN ~OHHMIRRI~ 9
END

IF ~~ THEN BEGIN 4 // from:
  SAY #84022 /* ~Save your sorrow for the Prophet Unproved and Badiat.~ [OH84022] */
  IF ~~ THEN EXTERN ~OHHMIRRI~ 10
END

IF ~~ THEN BEGIN 5 // from:
  SAY #84033 /* ~The caliph was a passionate man. Those passions were tempered by justice and wisdom.~ [OH84033] */
  IF ~~ THEN EXTERN ~OHHMIRRI~ 13
END

IF ~~ THEN BEGIN 6 // from: 2.0
  SAY #84038 /* ~You would steal from the Unproved?~ [OH84038] */
  IF ~~ THEN REPLY #84039 /* ~Is that going to be a problem?~ */ EXTERN ~OHHHAFSA~ 6
  IF ~~ THEN REPLY #84040 /* ~Stealing's such an ugly word. I prefer to think of it as permanently borrowing.~ */ EXTERN ~OHHMIRRI~ 16
  IF ~~ THEN REPLY #84041 /* ~We would take a piece of cloth from the bones of a child that never so much as drew a breath. I see no harm in it.~ */ EXTERN ~OHHMIRRI~ 14
END

IF ~~ THEN BEGIN 7 // from:
  SAY #84051 /* ~That depends entirely upon you.~ [OH84051] */
  IF ~~ THEN EXTERN ~OHHMIRRI~ 16
END

IF ~~ THEN BEGIN 8 // from:
  SAY #84056 /* ~You'll find her in the Chamber of the Unproved.~ [OH84056] */
  IF ~~ THEN REPLY #84057 /* ~I thank you for your guidance. It is much appreciated.~ */ DO ~AddJournalEntry(85176,INFO)
~ EXIT
  IF ~~ THEN REPLY #84058 /* ~I look forward to making her acquaintance.~ */ DO ~AddJournalEntry(85176,INFO)
~ EXIT
  IF ~~ THEN REPLY #84059 /* ~Where is that?~ */ EXTERN ~OHHMIRRI~ 16
END

IF ~~ THEN BEGIN 9 // from:
  SAY #83996 /* ~It is true. We sought to protect the prophet. We might just as well have dropped him in a nest of vipers.~ [OH83996] */
  IF ~~ THEN GOTO 10
END

IF ~~ THEN BEGIN 10 // from: 9.0
  SAY #83997 /* ~Centuries ago, we four predicted the coming of a great prophet who would lead our people to fortune and prosperity.~ [OH83997] */
  IF ~~ THEN EXTERN ~OHHHAFSA~ 7
END

IF ~~ THEN BEGIN 11 // from:
  SAY #84004 /* ~Badiat earned her place in the caliph's household.~ [OH84004] */
  IF ~~ THEN EXTERN ~OHHMIRRI~ 20
END

IF ~~ THEN BEGIN 12 // from:
  SAY #84006 /* ~Raffiyah arranged to poison Badiat—with help from one of us.~ [OH84006] */
  IF ~~ THEN EXTERN ~OHHHAFSA~ 10
END
