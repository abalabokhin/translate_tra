// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : BRAT1.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~BRAT1~
//////////////////////////////////////////////////
// WARNING: this file contains non-trivial WEIGHTs
//////////////////////////////////////////////////

IF WEIGHT #0 ~See("Minsc")
InParty("Minsc")
!StateCheck("Minsc",STATE_SLEEPING)
RandomNum(5,1)
Global("brat1minsc","AR0700",0)
~ THEN BEGIN 0 // from:
  SAY #14212 /* ~Oooh, the big man's got a rat in his pocket! How cuuute!~ */
  IF ~~ THEN DO ~SetGlobal("brat1minsc","AR0700",1)~ EXTERN ~MINSCJ~ 29
END

IF ~~ THEN BEGIN 1 // from:
  SAY #14217 /* ~Really? Woooow.~ */
  IF ~~ THEN EXIT
END

IF WEIGHT #1 ~See("Jaheira")
InParty("Jaheira")
!StateCheck("Jaheira",STATE_SLEEPING)
RandomNum(5,1)
Global("brat1jaheira","AR0700",0)
~ THEN BEGIN 2 // from:
  SAY #14219 /* ~Gosh, you are awful pretty, elf lady.~ */
  IF ~~ THEN DO ~SetGlobal("brat1jaheira","AR0700",1)~ EXTERN ~JAHEIRAJ~ 95
END

IF WEIGHT #2 ~See("HaerDalis")
InParty("HaerDalis")
!StateCheck("HaerDalis",STATE_SLEEPING)
RandomNum(5,1)
Global("brat1haerdalis","AR0700",0)
~ THEN BEGIN 3 // from:
  SAY #14223 /* ~That man looks kinda funny. He smells funny, too.~ */
  IF ~~ THEN DO ~SetGlobal("brat1haerdalis","AR0700",1)~ EXTERN ~HAERDAJ~ 26
END

IF WEIGHT #3 ~See("Jan")
InParty("Jan")
!StateCheck("Jan",STATE_SLEEPING)
RandomNum(5,1)
Global("brat1jan","AR0700",0)
~ THEN BEGIN 4 // from:
  SAY #14235 /* ~You're a gnome, aren't you? My momma says that gnomes are good for nothing other than decorating the grounds.~ */
  IF ~~ THEN DO ~SetGlobal("brat1jan","AR0700",1)~ EXTERN ~JANJ~ 45
END

IF ~~ THEN BEGIN 5 // from:
  SAY #14238 /* ~Huh?~ */
  IF ~~ THEN EXIT
END

IF WEIGHT #4 ~RandomNum(6,3)
!Dead("KalahIllusion")
~ THEN BEGIN 6 // from:
  SAY #14242 /* ~I wish I could go to the circus, but Momma says that I'm not allowed 'cause it's dangerous.~ */
  IF ~~ THEN EXIT
END

IF WEIGHT #5 ~RandomNum(6,4)
!Dead("KalahIllusion")~ THEN BEGIN 7 // from:
  SAY #14243 /* ~The circus is closed for a while, I hear. I'm bored.~ */
  IF ~~ THEN EXIT
END

IF WEIGHT #8 /* Triggers after states #: 12 11 even though they appear after this state */
~RandomNum(3,1)
~ THEN BEGIN 8 // from:
  SAY #14244 /* ~Brother Keelan is missing, Momma says, so I don't have to go to temple today.~ */
  IF ~~ THEN EXIT
END

IF WEIGHT #9 /* Triggers after states #: 12 11 even though they appear after this state */
~RandomNum(3,2)
~ THEN BEGIN 9 // from:
  SAY #14341 /* ~There was a bunch of flashes when that wizard fought those men in black. He beat them all! Did you see it?!~ */
  IF ~~ THEN EXIT
END

IF WEIGHT #10 /* Triggers after states #: 12 11 even though they appear after this state */
~RandomNum(3,3)
~ THEN BEGIN 10 // from:
  SAY #14342 /* ~My father says the clerics of Talos are killing everyone and should die horrible deaths at the end of a rope. I don't think he likes them very much.~ */
  IF ~~ THEN EXIT
END

IF WEIGHT #6 ~RandomNum(6,2)
Dead("KalahIllusion")~ THEN BEGIN 11 // from:
  SAY #19628 /* ~I can go to the circus now, my momma says! Yay!~ */
  IF ~~ THEN EXIT
END

IF WEIGHT #7 ~RandomNum(6,1)
Dead("KalahIllusion")~ THEN BEGIN 12 // from:
  SAY #19629 /* ~Hey! Aren't you th' one that's fixed the circus? Wow...~ */
  IF ~~ THEN EXIT
END
