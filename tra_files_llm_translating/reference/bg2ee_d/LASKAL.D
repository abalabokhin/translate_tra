// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : LASKAL.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~LASKAL~

IF ~InParty("FALDORN")
~ THEN BEGIN 0 // from:
  SAY #18772 /* ~This... this is unexpected. I had thought we were closer than simple group comrades. Not that I doubt you, but should I leave the group, I doubt things will be the same between us.~ [JAHEIRF1] */
  IF ~~ THEN DO ~EscapeArea()
~ EXIT
END

IF ~True()
~ THEN BEGIN 1 // from:
  SAY #18774 /* ~Perhaps you would let me look around the house, then. Maybe he left something behind showing a clue as to his whereabouts.~ */
  IF ~~ THEN REPLY #18777 /* ~Perhaps you would let me look around the house, then. Maybe he left something behind showing a clue as to his whereabouts.~ */ GOTO 2
  IF ~~ THEN REPLY #18779 /* ~Of course, Jaheira, please stay. I do not wish you to leave; it was just a word misspoken.~ */ GOTO 3
END

IF ~~ THEN BEGIN 2 // from: 1.0
  SAY #18781 /* ~You are mistaken. This is the best move for the group as a whole, and I will not be swayed.~ */
  IF ~~ THEN DO ~Enemy()
~ EXIT
END

IF ~~ THEN BEGIN 3 // from: 1.1
  SAY #18783 /* ~I am glad of this. I have... I have high hopes for what we will accomplish in the future. ~ */
  IF ~~ THEN REPLY #18788 /* ~I see. If this is the way it shall be... I will probably be in Athkatla, near the Harper Hold. You may seek me there, though it matters little.~ */ GOTO 4
  IF ~~ THEN REPLY #18790 /* ~I see. Well, in that case, I shall be leaving.~ */ GOTO 5
END

IF ~~ THEN BEGIN 4 // from: 3.0
  SAY #18791 /* ~The ordeal with the Cowled Wizards was just awful. They came here two weeks ago, demanding to see Master Corthala. I was just shaking in my shoes. ~ */
  IF ~~ THEN DO ~Enemy()
~ EXIT
END

IF ~~ THEN BEGIN 5 // from: 3.1
  SAY #18793 /* ~This is not wise. We should be making all haste to the Harper Hold in Athkatla. I... I do not look forward to the trip, so I will not force you to go, but it would be best if you complied.~ [JAHEIRF2] */
  IF ~~ THEN DO ~GiveItem("POTN11",LastTalkedToBy)
EscapeArea()
~ EXIT
END
