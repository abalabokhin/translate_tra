// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : PBHUNT01.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~PBHUNT01~

IF ~NumTimesTalkedTo(0)
~ THEN BEGIN 0 // from:
  SAY #36852 /* ~Listen, you little maggot! I want to know how you got your collar off, right now... or you'll find there are far worse things than being a slave!~ */
  IF ~~ THEN EXTERN ~PTAGGET~ 0
END

IF ~~ THEN BEGIN 1 // from:
  SAY #36857 /* ~Well, if that's the way you—~ */
  IF ~~ THEN EXTERN ~PBHUNT02~ 0
END

IF ~~ THEN BEGIN 2 // from:
  SAY #36859 /* ~What? Others? Ah... the primes. How foolish of you to have followed your actor friends here. Von'ith, close the portal, please.~ */
  IF ~~ THEN DO ~StartDialogueNoSet([PC])
~ EXIT
END

IF ~NumTimesTalkedTo(1)
~ THEN BEGIN 3 // from:
  SAY #36864 /* ~Heh. Do you have any idea at all where you are, primes?~ */
  IF ~~ THEN REPLY #36865 /* ~It doesn't matter... I'm here to rescue my friends.~ */ GOTO 4
  IF ~~ THEN REPLY #36866 /* ~I assume I'm on another plane, naturally.~ */ GOTO 7
  IF ~~ THEN REPLY #36867 /* ~I'll remember to ask you when you're bleeding and at the point of my sword, fool!~ */ GOTO 8
  IF ~~ THEN REPLY #36868 /* ~Not really... just came through for a bit of sightseeing, really.~ */ GOTO 9
END

IF ~~ THEN BEGIN 4 // from: 3.0
  SAY #36869 /* ~How touching, truly. Your actor friends are already imprisoned and at the whim of the cambion until they're transported to the duke. You are far too late to help them.~ */
  IF ~~ THEN GOTO 5
END

IF ~~ THEN BEGIN 5 // from: 4.0 7.0 9.0
  SAY #36870 /* ~This place is one of the finest prisons in the planes. There is no way out of here... except at the whim of the cambion. What fools you must be to come here of your own volition.~ */
  IF ~~ THEN GOTO 6
END

IF ~~ THEN BEGIN 6 // from: 5.0 8.0
  SAY #36874 /* ~No matter. I expect you'll bring a grand price from the cambion as new thralls. Hunters... take <PRO_HIMHER>!~ */
  IF ~~ THEN DO ~Shout(89)
Enemy()
ActionOverride("ptagget",MoveToPointNoInterrupt([1810.1791]))~ EXIT
END

IF ~~ THEN BEGIN 7 // from: 3.1
  SAY #36875 /* ~Oh, you are a sharp one, prime. I'm afraid it's much, much worse than that.~ */
  IF ~~ THEN GOTO 5
END

IF ~~ THEN BEGIN 8 // from: 3.2
  SAY #36877 /* ~Hah! Witless and full of bravado as well. You've experience in your bearing, of that I have no doubt... but if you think your arrival will help your friends, you are quite wrong.~ */
  IF ~~ THEN GOTO 6
END

IF ~~ THEN BEGIN 9 // from: 3.3
  SAY #36878 /* ~Then you are more witless than I mistook you for. This is a poor choice for a sightseeing trip, prime... as it will likely be your last.~ */
  IF ~~ THEN GOTO 5
END
