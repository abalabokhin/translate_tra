// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : ILYICH.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~ILYICH~

IF ~NumTimesTalkedTo(0)
~ THEN BEGIN 0 // from:
  SAY #18384 /* ~Be alert, laddies! We've got company. Ho, prisoners! Ye've come to th' wrong place, I tell ye true! Ilyich and 'is boys'll stop you!~ [DWARF03] */
  IF ~~ THEN REPLY #18438 /* ~Would that I knew where this place was. I've no quarrel with you, duergar. ~ */ DO ~SetGlobal("duergarleader","LOCALS",9)
~ GOTO 1
  IF ~Global("Acorns","AR0602",1)
!PartyHasItem("misc4n")~ THEN REPLY #18440 /* ~Give me the acorns that belong to the dryads and you shall not be harmed.~ */ DO ~SetGlobal("duergarleader","LOCALS",9)
~ GOTO 2
  IF ~~ THEN REPLY #18445 /* ~All that stand in my way shall fall!~ */ DO ~SetGlobal("duergarleader","LOCALS",9)
~ GOTO 3
END

IF ~~ THEN BEGIN 1 // from: 0.0
  SAY #18447 /* ~Suffice to say, this place is your doom. By the time the master returns, you shall be dead and we shall be rewarded. At 'em, lads! No mercy!~ */
  IF ~~ THEN DO ~Shout(99)
Enemy()
~ EXIT
END

IF ~~ THEN BEGIN 2 // from: 0.1
  SAY #18449 /* ~I won't be givin' 'em to you. Come and get 'em... if you can!~ */
  IF ~~ THEN DO ~Shout(99)
Enemy()
~ EXIT
END

IF ~~ THEN BEGIN 3 // from: 0.2
  SAY #18450 /* ~At 'em, lads! No mercy!~ */
  IF ~~ THEN DO ~Shout(99)
Enemy()
~ EXIT
END
