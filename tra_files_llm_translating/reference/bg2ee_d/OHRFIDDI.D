// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : OHRFIDDI.DLG
// source   : data/Rasaad.bif
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~OHRFIDDI~

IF ~~ THEN BEGIN 0 // from:
  SAY #82810 /* ~Leave us to eat in peace, Taddaus. The work'll get done, and it'll get done faster if you fed us somethin' better than this slop.~ [OH82810] */
  IF ~~ THEN EXTERN ~OHRTADDA~ 1
END

IF ~  Global("OHR_Taddaus_Done","OH4210",2)
~ THEN BEGIN 1 // from:
  SAY #82819 /* ~I don't know who you are, stranger, but if I weren't a married man, I'd ask for your hand.~ [OH82819] */
  IF ~~ THEN REPLY #82820 /* ~The name's <CHARNAME>. Follow me. We've a clanhold to cleanse.~ */ DO ~SetGlobal("OHR_Taddaus_Done","OH4210",3)
~ GOTO 2
  IF ~  Global("OHR_KNOW_KITCHEN","GLOBAL",1)
~ THEN REPLY #82821 /* ~This is no time for romance. There's a secret passage out of the clanhold back in the kitchen. You can use it to get free.~ */ DO ~SetGlobal("OHR_Taddaus_Done","OH4210",3)
~ GOTO 7
  IF ~~ THEN REPLY #82822 /* ~I'd chat if I could, but this isn't the time.~ */ DO ~SetGlobal("OHR_Taddaus_Done","OH4210",3)
~ GOTO 3
END

IF ~~ THEN BEGIN 2 // from: 1.0
  SAY #82823 /* ~Then give me a weapon and call me the maid.~ [OH82823] */
  IF ~~ THEN DO ~ClearAllActions()
StartCutSceneMode()
StartCutScene("OHRCUT05")
~ EXIT
END

IF ~~ THEN BEGIN 3 // from: 1.2
  SAY #82825 /* ~Wait! Where are you goin'?~ [OH82825] */
  IF ~~ THEN REPLY #82826 /* ~You tell me. Where are the Sharrans?~ */ GOTO 6
  IF ~~ THEN REPLY #82827 /* ~To finish what I've started. Stay here and stay quiet until you hear the screaming start.~ */ GOTO 5
  IF ~~ THEN REPLY #82828 /* ~To rid Deepstone of Shar's vermin.~ */ GOTO 4
END

IF ~~ THEN BEGIN 4 // from: 3.2
  SAY #82829 /* ~You'll not do it alone, <PRO_RACE>.~ [OH82829] */
  IF ~~ THEN DO ~ClearAllActions()
StartCutSceneMode()
StartCutScene("OHRCUT05")
~ EXIT
END

IF ~~ THEN BEGIN 5 // from: 3.1
  SAY #82830 /* ~Make sure it starts quickly.~ [OH82830] */
  IF ~~ THEN DO ~SetGlobal("OHR_Fiddich_Waits","LOCALS",1)
~ EXIT
END

IF ~~ THEN BEGIN 6 // from: 3.0
  SAY #82831 /* ~Here, I'll draw ye a map.~ [OH82831] */
  IF ~~ THEN DO ~ClearAllActions()
AddJournalEntry(93962,INFO)
StartCutSceneMode()
StartCutScene("OHRCUT50")
~ EXIT
END

IF ~~ THEN BEGIN 7 // from: 1.1
  SAY #82832 /* ~Aye, I'll do that. Ye have my thanks, <PRO_SIRMAAM>.~ [OH82832] */
  IF ~~ THEN DO ~ActionOverride("OHRFDW1",EscapeArea())
ActionOverride("OHRFDW2",EscapeArea())
ActionOverride("OHRFDW3",EscapeArea())
EscapeArea()
~ EXIT
END

IF ~~ THEN BEGIN 8 // from:
  SAY #82833 /* ~This here's the kitchen. You'll likely find two dwarves in there, Killis and Fillis. As fighters, they make fine cooks.~ */
  IF ~~ THEN GOTO 9
END

IF ~~ THEN BEGIN 9 // from: 8.0
  SAY #82834 /* ~Next door's another dining room—the nice one. That's where the Sharrans eat when they're not down in the mines. Be careful there, you never know how many of 'em you'll find at any given time.~ */
  IF ~~ THEN GOTO 10
END

IF ~~ THEN BEGIN 10 // from: 9.0
  SAY #82835 /* ~Main entrance is here. The bulk of the Sharrans in the clanhold are inside the main entryway, which is good news for you. If you can get the door closed, it locks from the inside. The Sharrans might be able to break through, but it'll take them a while.~ */
  IF ~~ THEN GOTO 11
END

IF ~~ THEN BEGIN 11 // from: 10.0
  SAY #82836 /* ~Barracks. Used to be where me and mine spent the night. The Sharrans keep most of us in cages in the mines. Don't know how many of the dogs you'll find there, but they're not likely to be ready for a fight. You could try blocking the door. It doesn't lock and it's not as sturdy as the hall entrance, but it might keep them off your back a spell.~ */
  IF ~~ THEN GOTO 12
END

IF ~~ THEN BEGIN 12 // from: 11.0
  SAY #82837 /* ~The entrance to the mine room is locked from the inside. Getting in there'll be tricky.~ */
  IF ~~ THEN GOTO 13
END

IF ~~ THEN BEGIN 13 // from: 12.0
  SAY #82838 /* ~The furnace room. Normally this is where we repair broken tools and the like. Now it's where the Sharrans break us. They've got a torturer called Murundhi, Inquisitor Murundhi. He and I've had a few go-rounds. He's as bad a piece of work as you'll find outside of Alorgoth himself.~ */
  IF ~~ THEN GOTO 14
END

IF ~~ THEN BEGIN 14 // from: 13.0
  SAY #82839 /* ~Alorgoth has taken the chambers of Lord Deepstone for himself. His personal maid's in there round the clock. Little slip of a thing, shouldn't be no trouble. What will be trouble is the pair he's got guarding the chambers, Sephos and Jassar. I don't know what he's keepin' in there, but with those two watching over it, you can bet it's somethin' he doesn't want anyone else getting at.~ */
  IF ~~ THEN REPLY #84977 /* ~Thank you for your assistance, Fiddich. This will be invaluable. Wait here until I give the signal.~ */ GOTO 15
  IF ~~ THEN REPLY #84978 /* ~You have my thanks. Go to the kitchen now—quietly. You'll find a secret passage out of the clanhold there.~ */ GOTO 16
  IF ~~ THEN REPLY #84979 /* ~Stay here and don't attract attention to yourself. I'm going to deal with as many Sharrans as I can before the alarm is raised.~ */ GOTO 18
END

IF ~~ THEN BEGIN 15 // from: 14.0
  SAY #84980 /* ~And what'll the signal be?~ [OH84980] */
  IF ~~ THEN REPLY #84981 /* ~You'll know it when you hear it.~ */ EXIT
END

IF ~~ THEN BEGIN 16 // from: 14.1
  SAY #84982 /* ~You'd have me turn and run? Y'think I'm a coward, is that it?~ [OH84982] */
  IF ~~ THEN REPLY #84983 /* ~I think you've been worked near to death and need a chance to recover. Your people await you outside. Join them.~ */ GOTO 17
  IF ~~ THEN REPLY #84984 /* ~You're no coward, Fiddich. But right now your people need you more than I do.~ */ GOTO 18
  IF ~~ THEN REPLY #84985 /* ~I think I'll be more effective on my own. Now do as I bid.~ */ GOTO 17
END

IF ~~ THEN BEGIN 17 // from: 16.0 16.2
  SAY #84986 /* ~Ye're right. I'm in no shape for fighting, not right now.~ [OH84986] */
  IF ~~ THEN DO ~EscapeArea()
~ EXIT
END

IF ~~ THEN BEGIN 18 // from: 14.2 16.1
  SAY #84987 /* ~Aye, all right. You've got my thanks. Deepstone's in your debt.~ [OH84987] */
  IF ~~ THEN EXIT
END
