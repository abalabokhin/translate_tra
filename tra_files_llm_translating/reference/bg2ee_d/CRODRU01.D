// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : CRODRU01.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~CRODRU01~

IF ~NumTimesTalkedTo(0)
~ THEN BEGIN 0 // from:
  SAY #45326 /* ~Thish is one sorry excush for a bar, I tell you. Cut a man off after five or six, just because he's out o' coin.~ */
  IF ~~ THEN GOTO 1
END

IF ~NumTimesTalkedTo(1)
~ THEN BEGIN 1 // from: 0.0
  SAY #45327 /* ~What? What ish you staring at? Never seen a man... uh... before?~ */
  IF ~~ THEN REPLY #45328 /* ~Sorry to bother you. I'll leave you be.~ */ GOTO 2
  IF ~OR(2)
Global("BonnieClyde","GLOBAL",0)
Global("BonnieClyde","GLOBAL",1)
~ THEN REPLY #45330 /* ~You look like a man of the world; what's going on around here?~ */ GOTO 3
  IF ~Global("BonnieClyde","GLOBAL",2)
~ THEN REPLY #45331 /* ~Anything exciting happening around here?~ */ GOTO 7
  IF ~OR(2)
Global("BonnieClyde","GLOBAL",3)
Dead("crothf01")
~ THEN REPLY #45332 /* ~You look like a man of the world; what's going on around here?~ */ GOTO 11
  IF ~~ THEN REPLY #45401 /* ~What do you do? Do you have a trade?~ */ GOTO 14
END

IF ~~ THEN BEGIN 2 // from: 1.0
  SAY #45333 /* ~You just go do that. Gots me an appointment to... uh... somethin'.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 3 // from: 1.1
  SAY #45334 /* ~Goin' on? Nothin' at all. This here is the outskirts of Athkatla, so nothin' real important goes on.~ */
  IF ~~ THEN GOTO 4
END

IF ~~ THEN BEGIN 4 // from: 3.0
  SAY #45335 /* ~Well, not unless you count Tiiro and Aulava. Fighting lots lately. Local celebrities, really.~ */
  IF ~~ THEN GOTO 5
END

IF ~~ THEN BEGIN 5 // from: 4.0
  SAY #45336 /* ~Yes, <SIRMAAM>, ain't a soul in this place that ain't watchin' them. Best you leave them alone though. Let nature do its work on 'em.~ */
  IF ~~ THEN GOTO 6
END

IF ~~ THEN BEGIN 6 // from: 5.0
  SAY #45337 /* ~Yep, used to be nice kids. Don't know what went *burp* wrong. 'Scuse me.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 7 // from: 1.2
  SAY #45338 /* ~I 'spose you'd call it excitin'. That Tiiro and Aulava is back together. Couple of outlaws they are, eggin' each other on.~ */
  IF ~~ THEN GOTO 8
END

IF ~~ THEN BEGIN 8 // from: 7.0
  SAY #45339 /* ~They were fightin', and we hoped they would split and go the straight an'... uh... narrow. No luck though.~ */
  IF ~~ THEN GOTO 9
END

IF ~~ THEN BEGIN 9 // from: 8.0
  SAY #45340 /* ~Been on a spree o' crimes. They dedicated most o' what they've done to the person that got them back together. ~ */
  IF ~~ THEN GOTO 10
END

IF ~~ THEN BEGIN 10 // from: 9.0
  SAY #45341 /* ~I'd like to give a kick to that person, I tell you. That... uh... ah, lost my thought. Better relax for a bit, I think...~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 11 // from: 1.3
  SAY #45342 /* ~Pretty quiet since them two Tiiro and Aulava was killed. You heard o' them? Right famous bandits, and they lived near here!~ */
  IF ~~ THEN GOTO 12
END

IF ~~ THEN BEGIN 12 // from: 11.0
  SAY #45343 /* ~Someone took some justice out of their hides. Strange though; some people miss 'em. Celebrities they were.~ */
  IF ~~ THEN GOTO 13
END

IF ~~ THEN BEGIN 13 // from: 12.0
  SAY #45344 /* ~I don't care though. Safe streets is better. Safe streets fer sleepin... ah... I'm gettin' tired... leave me be.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 14 // from: 1.4
  SAY #45402 /* ~Used to farm. Did some trading. Not no more though. Barn burned down. Classic, eh? Now I *imbibe*. Sounds classy, eh? *burp*~ */
  IF ~~ THEN EXIT
END
