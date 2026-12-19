// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : BORDA.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~BORDA~

IF ~True()
~ THEN BEGIN 0 // from:
  SAY #18292 /* ~If I must. But you put me in a difficult position, asking for a commitment to a task I know nothing about.~ */
  IF ~~ THEN REPLY #18298 /* ~Yes, it is a lot for even I to ask, eh? You are more than capable of performing this task, and it will conflict with none of your current loyalties.~ */ GOTO 1
  IF ~~ THEN REPLY #18299 /* ~And you would garner the goodwill of the Cowled Wizards... not to mention a substantial reward. But if you are determined to refuse, I certainly cannot stop you.~ */ GOTO 2
  IF ~~ THEN REPLY #18302 /* ~All right, then. I agree to perform this task. Tell me what you would have me do.~ */ GOTO 3
  IF ~~ THEN REPLY #18303 /* ~The reward... Adventurers have much use for items the Cowled Wizards hold. It is sad that magic is so despised in Athkatla, for it has many uses.~ */ GOTO 4
  IF ~~ THEN REPLY #18304 /* ~We will offer you an item of substantial magical power as well as a good deal of gold coin. But again, I must have your word on the matter before I continue.~ */ GOTO 5
END

IF ~~ THEN BEGIN 1 // from: 0.0
  SAY #18306 /* ~It was my calling to unravel the worlds within a single seed or read the chronicle of a season in the veins of a leaf. She called, and I answered.~ */
  IF ~~ THEN DO ~EscapeArea()
~ EXIT
END

IF ~~ THEN BEGIN 2 // from: 0.1
  SAY #18308 /* ~I do not know how I can give my word on a matter I know nothing of.~ */
  IF ~~ THEN DO ~GiveItem("POTN25",LastTalkedToBy)
TakePartyGold(25)
EscapeArea()
~ EXIT
END

IF ~~ THEN BEGIN 3 // from: 0.2
  SAY #18310 /* ~Forget it, then. I'll be on my way.~ */
  IF ~~ THEN DO ~GiveItem("SCRL16",LastTalkedToBy)
TakePartyGold(25)
EscapeArea()
~ EXIT
END

IF ~~ THEN BEGIN 4 // from: 0.3
  SAY #18311 /* ~If that is how it must be, then I agree. You have my word.~ */
  IF ~~ THEN DO ~GiveItem("SCRL10",LastTalkedToBy)
TakePartyGold(100)
EscapeArea()
~ EXIT
END

IF ~~ THEN BEGIN 5 // from: 0.4
  SAY #18313 /* ~One particular man here in Athkatla has murdered two of our number in cold blood. He is currently in hiding, and we need you to track the fellow down.~ */
  IF ~~ THEN DO ~Enemy()
~ EXIT
END
