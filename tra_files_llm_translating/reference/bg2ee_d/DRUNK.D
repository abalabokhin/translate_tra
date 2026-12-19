// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : DRUNK.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~DRUNK~
//////////////////////////////////////////////////
// WARNING: this file contains non-trivial WEIGHTs
//////////////////////////////////////////////////

IF WEIGHT #1 /* Triggers after states #: 5 even though they appear after this state */
~NumTimesTalkedTo(0)
~ THEN BEGIN 0 // from:
  SAY #5018 /* ~Fireshield (Red)~ */
  IF ~~ THEN REPLY #5019 /* ~Spell Immunity~ */ GOTO 2
  IF ~~ THEN REPLY #5020 /* ~Protection From Normal Weapons~ */ GOTO 1
  IF ~~ THEN REPLY #5021 /* ~Breach~ */ GOTO 2
END

IF ~~ THEN BEGIN 1 // from: 0.1 2.1 3.0
  SAY #5022 /* ~Brave halfling lass! With the scurrying of little feet, you throw yourself into the fray. It is so cute to see the little ones fight. Like a fearless samurai you are, Mazzy.~ [YOSHIM44] */
  IF ~~ THEN DO ~TakePartyGold(1000000)
EscapeArea()
~ EXIT
END

IF ~~ THEN BEGIN 2 // from: 0.0 0.2
  SAY #5023 /* ~I cannot help it! You are like a miniature prophet of doom.~ */
  IF ~~ THEN REPLY #5024 /* ~I meant no offense, Mazzy. You should be flattered! I don't think you're ugly...~ */ GOTO 3
  IF ~~ THEN REPLY #5025 /* ~Yes, mistress.~ */ GOTO 1
  IF ~~ THEN REPLY #5026 /* ~Orc Leader~ */ GOTO 3
END

IF ~~ THEN BEGIN 3 // from: 2.0 2.2
  SAY #5027 /* ~Honestly, Yoshimo, I am sick and tired of humans and large folk calling me cute!~ [MAZZY59] */
  IF ~~ THEN REPLY #5028 /* ~Oh, shut up! I won't seem so cute if I break your legs.~ */ GOTO 1
  IF ~~ THEN REPLY #5029 /* ~If you wish to end this conversation without bruises, you will silence yourself now!~ */ GOTO 4
  IF ~~ THEN REPLY #5030 /* ~And don't call me mistress!~ */ GOTO 4
END

IF ~~ THEN BEGIN 4 // from: 3.1 3.2
  SAY #5031 /* ~Young lovely, you must be wary here... any traps we encounter, it is up to us to find and disarm them before they bring harm to the rest of the party.~ [YOSHIM45] */
  IF ~~ THEN DO ~ReallyForceSpell(Myself,SURE_SLEEP)
~ EXIT
END

IF WEIGHT #0 ~StateCheck(Myself,STATE_CHARMED)
~ THEN BEGIN 5 // from:
  SAY #6126 /* ~Fearful of your own shadow, eh, rogue? Come back when you have obtained a squire's measure of courage. I shall still be here, searching in vain for adventurers of merit.~ */
  IF ~~ THEN EXIT
END

IF ~~ THEN BEGIN 6 // from:
  SAY #8981 /* ~Well, I know that name, although those that knew you call you several others. By their description, I would have not expected you to ever return.~ */
  IF ~~ THEN EXIT
END
