// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : OHRCLOAK.DLG
// source   : data/Rasaad.bif
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~OHRCLOAK~

IF ~  NumberOfTimesTalkedTo(0)
~ THEN BEGIN 0 // from:
  SAY #77768 /* ~Ho there, strangers. I seek a man named Rasaad yn Bashir; do you know of him?~ [OH77768] */
  IF ~~ THEN REPLY #77769 /* ~I do know him. ~ */ EXTERN ~RASAADJ~ 339
  IF ~~ THEN REPLY #77770 /* ~Never heard of the man.~ */ DO ~AddJournalEntry(85015,INFO)
SetGlobalTimer("OHR_TIMER_CFIGURE","GLOBAL",ONE_DAY)
EscapeArea()
~ EXIT
  IF ~~ THEN REPLY #77771 /* ~What is your business with him?~ */ GOTO 1
END

IF ~~ THEN BEGIN 1 // from: 0.2
  SAY #77772 /* ~Nothing malicious, I assure you—I seek him merely to invite him to a meeting of like minds.~ [OH77772] */
  IF ~~ THEN EXTERN ~RASAADJ~ 340
END

IF ~~ THEN BEGIN 2 // from:
  SAY #77774 /* ~A friend.~ [OH77774] */
  IF ~~ THEN REPLY #77775 /* ~A friend of who?~ */ GOTO 4
  IF ~~ THEN REPLY #77776 /* ~She says she's a friend, so that's good. I'm sure she's totally trustworthy.~ */ GOTO 3
  IF ~~ THEN REPLY #77777 /* ~No friend of ours. Farewell.~ */ DO ~AddJournalEntry(85015,INFO)
SetGlobalTimer("OHR_TIMER_CFIGURE","GLOBAL",ONE_DAY)
EscapeArea()
~ EXIT
END

IF ~~ THEN BEGIN 3 // from: 2.1
  SAY #77778 /* ~Be silent. My business is with Rasaad, not you.~ [OH77778] */
  IF ~~ THEN GOTO 6
END

IF ~~ THEN BEGIN 4 // from: 2.0
  SAY #77779 /* ~Of all who seek the truth in both light and shadow. I have come to invite you to a meeting of others who share our beliefs.~ [OH77779] */
  IF ~  IfValidForPartyDialogue("VICONIA")
~ THEN REPLY #77780 /* ~The Dark Moon heretics.~ */ EXTERN ~VICONIJ~ 208
  IF ~  !IfValidForPartyDialogue("VICONIA")
~ THEN REPLY #77780 /* ~The Dark Moon heretics.~ */ EXTERN ~RASAADJ~ 341
  IF ~~ THEN REPLY #77781 /* ~We'll go, but only if it takes place at twilight or dawn.~ */ EXTERN ~RASAADJ~ 340
  IF ~~ THEN REPLY #77782 /* ~And I'd like to invite you to choke on your own blood.~ */ GOTO 5
END

IF ~~ THEN BEGIN 5 // from: 4.3 6.2 7.2
  SAY #77783 /* ~I came in the spirit of peace, but if a battle's what you want, I'm happy to oblige.~ [OH77783] */
  IF ~~ THEN DO ~AddJournalEntry(85014,INFO)
Enemy()
~ EXIT
END

IF ~~ THEN BEGIN 6 // from: 3.0
  SAY #77784 /* ~I have come to invite you to a meeting of those who seek truth in both light and shadow.~ [OH77784] */
  IF ~~ THEN REPLY #77785 /* ~The Dark Moon heretics.~ */ EXTERN ~RASAADJ~ 341
  IF ~~ THEN REPLY #77786 /* ~A bunch of artists are having a meeting?~ */ EXTERN ~RASAADJ~ 340
  IF ~~ THEN REPLY #77787 /* ~You can seek the truth in six feet of dirt, dog!~ */ GOTO 5
END

IF ~~ THEN BEGIN 7 // from:
  SAY #77810 /* ~Come to the abandoned Borrokin amphitheater far to the east of the city. I shall mark it upon your map.~ [OH77810] */
  IF ~~ THEN REPLY #77811 /* ~We'll find it.~ */ GOTO 8
  IF ~~ THEN REPLY #77812 /* ~See you there. Probably. It'll be hard for us to tell if you're there, on account of never having seen your face and all.~ */ GOTO 8
  IF ~~ THEN REPLY #77813 /* ~We can find it. I'd say we'd see you there, but I'd be lying, because in about fifteen seconds, you'll be dead.~ */ GOTO 5
END

IF ~~ THEN BEGIN 8 // from: 7.0 7.1
  SAY #77814 /* ~Until tonight then. Farewell.~ [OH77814] */
  IF ~~ THEN DO ~AddJournalEntry(85016,QUEST)
SetGlobal("OHR_PLOT","GLOBAL",2)
RevealAreaOnMap("OH4000")
EscapeArea()
~ EXTERN ~RASAADJ~ 351
END

IF ~~ THEN BEGIN 9 // from:
  SAY #77815 /* ~What? But—how can you say this now? You were witnessed striking down your own students!~ [OH77815] */
  IF ~~ THEN EXTERN ~RASAADJ~ 350
END

IF ~~ THEN BEGIN 10 // from:
  SAY #77817 /* ~Then in the name of the Twofold Goddess, die!~ [OH77817] */
  IF ~~ THEN DO ~AddJournalEntry(85014,INFO)
Enemy()
~ EXIT
END
