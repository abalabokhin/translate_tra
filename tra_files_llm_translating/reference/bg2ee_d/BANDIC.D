// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : BANDIC.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~BANDIC~

IF ~NumDeadGT("Bandcap",4)~ THEN BEGIN 0 // from: 4.0
  SAY #6447 /* ~Cernd's child

I refused to help Cernd fight Deril. It did not go well. ~ */
  IF ~ReactionGT(LastTalkedToBy,HOSTILE_UPPER)
~ THEN REPLY #6448 /* ~Fortune smiles upon us. With this selfless act, we could restore some small part of our stolen honor. Helm has not forgotten us!~ [ANOMENA8] */ DO ~AddexperienceParty(300)
~ GOTO 1
  IF ~ReactionLT(LastTalkedToBy,NEUTRAL_LOWER)
~ THEN REPLY #6449 /* ~The door is sealed, and nothing short of the power of a god can open it now. The temple of Rillifane may hold the key.~ */ GOTO 2
  IF ~CheckStatGT(LastTalkedToBy,9,STR)
~ THEN REPLY #6450 /* ~Gee, it turns out it wasn't locked after all.~ */ GOTO 3
  IF ~CheckStatLT(LastTalkedToBy,10,STR)
~ THEN REPLY #6451 /* ~~ */ GOTO 4
  IF ~~ THEN REPLY #6452 /* ~Methinks it would be wise to rescue this child of Garren's. We must not let an opportunity to restore some measure of our honor pass. ~ [ANOMENA9] */ GOTO 4
END

IF ~~ THEN BEGIN 1 // from: 0.0
  SAY #6455 /* ~I concur. We shall rescue Garren's child.~ */
  IF ~~ THEN DO ~RevealAreaOnMap("AR1900")
SetGlobal("TazokSays","GLOBAL",1)
~ GOTO 7
END

IF ~~ THEN BEGIN 2 // from: 0.1
  SAY #6456 /* ~You are a fool to attack me, and for that you shall die.~ */
  IF ~~ THEN DO ~Enemy()~ EXIT
END

IF ~~ THEN BEGIN 3 // from: 0.2
  SAY #6457 /* ~The character is equipped with items in invalid Quick Slots. These items will be dropped.~ */
  IF ~~ THEN DO ~RevealAreaOnMap("AR1900")
~ GOTO 8
END

IF ~~ THEN BEGIN 4 // from: 0.3 0.4
  SAY #6458 /* ~Is that the only reason that you wish to rescue Garren's child, Anomen? To restore your precious honor?~ */
  IF ~~ THEN GOTO 0
END

IF ~StateCheck(Myself,STATE_CHARMED)
~ THEN BEGIN 5 // from:
  SAY #6459 /* ~Only <CHARNAME> may use the Tear of Bhaal.~ */
  IF ~~ THEN DO ~RevealAreaOnMap("AR1900")
~ JOURNAL #6467 /* ~The prophecy of Sekolah

Taken down into a city far below the ocean surface by the sahuagin, I was greeted by High Priestess Senityili of the shark god Sekolah and told that I was intended for some higher purpose that Sekolah had foretold in a prophecy. I do not know what is in store for me, but I am now being taken to the sahuagin king.~ */ GOTO 9
END

IF ~~ THEN BEGIN 6 // from:
  SAY #6460 /* ~No, it is not. The child was kidnapped most evilly. We should begin our journey and find the heart of this evil and save the child.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 7 // from: 1.0
  SAY #6461 /* ~I am afraid any sort of appeal before the council is absolutely impossible at the moment. The council is not in session at this time of year.~ */
  IF ~~ THEN DO ~EscapeArea()
~ EXIT
END

IF ~~ THEN BEGIN 8 // from: 3.0
  SAY #6462 /* ~I will not be dragged into an affair that is not of my making.~ */
  IF ~~ THEN DO ~EscapeArea()
~ EXIT
END

IF ~~ THEN BEGIN 9 // from: 5.0
  SAY #6463 /* ~Excellent! We should begin our journey and find the heart of this evil.~ */
  IF ~~ THEN DO ~EscapeArea()
~ EXIT
END
