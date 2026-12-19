// creator  : /tmp/.mount_NearInKhGgkf/usr/bin/NearInfinity.jar (v2.4-20260322)
// game     : /home/paladin/Games/Baldur's Gate II - Enhanced Edition_clean
// resource : HLSION.DLG
// source   : data/DIALOG.BIF
// dialog   : lang/en_US/dialog.tlk
// dialogF  : (none)

BEGIN ~HLSION~

IF ~Global("TalkedToHlsion","GLOBAL",0)
~ THEN BEGIN 0 // from:
  SAY #56246 /* ~Look who's come barging in! I should check the wards on the door, Ketta. I do believe that they've weakened enough to allow the riffraff in.~ */
  IF ~~ THEN DO ~SetGlobal("TalkedToHlsion","GLOBAL",1)
~ EXTERN ~HLKETTA~ 0
END

IF ~~ THEN BEGIN 1 // from:
  SAY #56253 /* ~Quite. Now, as for you. This is private property, friend. You are not welcome here.~ */
  IF ~~ THEN REPLY #56257 /* ~I apologize for intruding. I will leave.~ */ GOTO 2
  IF ~Global("HeardOfSlaveLords","GLOBAL",1)~ THEN REPLY #56258 /* ~I have heard of you slave lords, and I intend to rid the earth of your evil.~ */ GOTO 3
  IF ~~ THEN REPLY #56261 /* ~No one orders me about, "friend"!~ */ GOTO 4
  IF ~~ THEN REPLY #56265 /* ~What is this place?~ */ GOTO 5
END

IF ~~ THEN BEGIN 2 // from: 1.0 4.0 5.1
  SAY #56292 /* ~Apology accepted, but I warn you, return at your own peril. I shall not brook such intrusion twice.~ */
  IF ~~ THEN DO ~StartCutSceneMode()
ActionOverride("hlketta",MoveToObjectNoInterrupt("HLSION"))
ActionOverride("hlketta",Wait(1))
ActionOverride("hlketta",EndCutSceneMode())
ActionOverride("hlketta",DestroySelf())
SetGlobal("TalkedToHlsion","GLOBAL",2)
SetGlobal("TalkedToHlketta","GLOBAL",2)
ForceSpell(Myself,DRYAD_TELEPORT)
~ EXIT
END

IF ~~ THEN BEGIN 3 // from: 1.1 4.1 5.0
  SAY #56293 /* ~Ho ho! How bold! Ketta, shall we?~ */
  IF ~~ THEN DO ~StartCutSceneMode()
ActionOverride("hlketta",MoveToObjectNoInterrupt("HLSION"))
ActionOverride("hlketta",Wait(1))
ActionOverride("hlketta",EndCutSceneMode())
ActionOverride("hlketta",DestroySelf())
SetGlobal("TalkedToHlsion","GLOBAL",2)
SetGlobal("TalkedToHlketta","GLOBAL",2)
ForceSpell(Myself,DRYAD_TELEPORT)
~ EXIT
END

IF ~~ THEN BEGIN 4 // from: 1.2
  SAY #56294 /* ~And no one invited you in, "friend"! Now, do you intend to leave, or do I have to be nasty?~ */
  IF ~~ THEN REPLY #56295 /* ~I apologize. I will leave.~ */ GOTO 2
  IF ~~ THEN REPLY #56296 /* ~A challenge! Let's have at it, then!~ */ GOTO 3
END

IF ~~ THEN BEGIN 5 // from: 1.3
  SAY #56297 /* ~What is it? Private property! That's what it is! Now, are you going to leave, or do I have to teach you a lesson?~ */
  IF ~~ THEN REPLY #56299 /* ~Why don't we try the lesson?~ */ GOTO 3
  IF ~~ THEN REPLY #56300 /* ~I apologize for the intrusion. I will leave.~ */ GOTO 2
END

IF ~Global("TalkedToHlsion","GLOBAL",2)
~ THEN BEGIN 6 // from:
  SAY #56302 /* ~Ketta, my dear, well done! But I think it would be prudent to retreat to the stairs.~ */
  IF ~~ THEN DO ~SetGlobal("TalkedToHlsion","GLOBAL",3)
~ EXIT
END
