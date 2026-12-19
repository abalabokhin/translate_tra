// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : PLSHKN02.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~PLSHKN02~

IF ~Dead("plshfg01")
Dead("plshfg02")
Dead("plshom01")
CombatCounter(0)~ THEN BEGIN 0 // from:
  SAY #36854 /* ~Thank you for arriving when you did, though I'm sure the glory of the True God would have seen me through.~ */
  IF ~!Dead("elotte")
!Dead("plshkn01")~ THEN GOTO 1
  IF ~Dead("elotte")
!Dead("plshkn01")~ THEN GOTO 2
  IF ~!Dead("elotte")
Dead("plshkn01")~ THEN GOTO 3
  IF ~Dead("elotte")
Dead("plshkn01")~ THEN GOTO 4
END

IF ~~ THEN BEGIN 1 // from: 0.0
  SAY #36897 /* ~Today, we have fought well and lived to tell, yes <PRO_SIRMAAM>. Now old Grady will pull some wisdom out of his tail end, and young Elotte will be wide-eyed for days.~ */
  IF ~~ THEN GOTO 5
END

IF ~~ THEN BEGIN 2 // from: 0.1
  SAY #36898 /* ~Poor Elotte. Grady will be heartbroken. She tried hard, I'll give her that. Very sad. The next crusade I'm on I'll undertake in her name.~ */
  IF ~~ THEN GOTO 5
END

IF ~~ THEN BEGIN 3 // from: 0.2
  SAY #36899 /* ~Damn shame about Grady. Elotte will mourn him greatly. I hope it doesn't jade her. Rage must go to fighting villainy, rather than stewing in one's gullet.~ */
  IF ~~ THEN GOTO 5
END

IF ~~ THEN BEGIN 4 // from: 0.3
  SAY #36900 /* ~I'm alone here, aren't I? I'll dread this walk home, I assure you of that. Elotte and Grady... I shall have their names mounted upon a placard when next I battle.~ */
  IF ~~ THEN GOTO 5
END

IF ~~ THEN BEGIN 5 // from: 1.0 2.0 3.0 4.0
  SAY #36901 /* ~And you? What of you? Only the Order knew of our predicament. Did they send you? Are you mercenary, or are you new to the fold?~ */
  IF ~~ THEN REPLY #36902 /* ~I am <CHARNAME>, and I am new to the Order. I tried to help as best I could.~ */ GOTO 7
  IF ~~ THEN REPLY #36903 /* ~I have no more time for this chatter. I have done what I must, and now I will go.~ */ GOTO 8
  IF ~~ THEN REPLY #36904 /* ~Perhaps. They may need replacements for cocky upstarts such as yourself.~ */ GOTO 6
END

IF ~~ THEN BEGIN 6 // from: 5.2
  SAY #36905 /* ~ 'Tis a case of the pot calling the kettle black, I would think. Suit yourself. I must pick up the pieces and go on, to honor the fallen. ~ */
  IF ~~ THEN DO ~ActionOverride("elotte",EscapeArea())
ActionOverride("plshkn01",EscapeArea())
EscapeArea()
~ EXIT
END

IF ~~ THEN BEGIN 7 // from: 5.0
  SAY #36906 /* ~Of course you did. I always dread the walk home. The glory of the fight is more fulfilling than picking up the pieces afterwards. Farewell. ~ */
  IF ~~ THEN DO ~ActionOverride("elotte",EscapeArea())
ActionOverride("plshkn01",EscapeArea())
EscapeArea()
~ EXIT
END

IF ~~ THEN BEGIN 8 // from: 5.1
  SAY #36907 /* ~I see. Can't say I blame you. Cleaning up the mess, both physically and spiritually, is quite a task indeed. Me, I try and be civil while doing it. Farewell.~ */
  IF ~~ THEN DO ~ActionOverride("elotte",EscapeArea())
ActionOverride("plshkn01",EscapeArea())
EscapeArea()
~ EXIT
END
